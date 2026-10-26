#!/usr/bin/env bash
set -euo pipefail

SETTINGS="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")/ralph-loop-settings.json"

LOOP_PROMPT='Do one ticket, then stop.

Find the ticket:
1. Find the approved specs. An approved spec is a file specs/<slug>.md with the line "## Status" followed by the line "Approved".
2. Find the tickets of each approved spec. These are the files in tickets/<slug>/ with the line "Spec: <slug>".
3. Keep only the tickets with the line "Status: Todo".
4. Read the "Blocked by:" line of each ticket. Keep the ticket only if each blocker has "Status: Done".
   - "none" means no blockers.
   - "NN" is ticket NN of the same spec.
   - "<slug>/NN" is ticket NN of spec <slug>.
5. If no ticket is left, stop. Do not change files.
6. Select the spec slug that is first in alphabetical order. In that spec, select the ticket with the lowest number.

Do the ticket:
7. Invoke /tdd on the ticket.
8. Run all tests and checks in the foreground. Wait for them to finish.
9. Commit the changes. The ticket is not complete until you commit.
10. Stop only after the commit, when the ticket has "Status: Done" or "Status: Blocked".

Rules for this run:
- Do not write for or while loops in Bash. Bash refuses every command that contains a loop. Pipes, ;, && and $(...) are permitted.
- To read a line from many files, run one grep over all of them. Example: grep -H "^Status:" tickets/*/*.md
- If Bash refuses a command, write it again without the refused part, or split it into separate commands. A refusal blocks only that command. Do not stop the run because of a refusal.
- Nobody can answer questions during this run. The loop does not start you again. Background processes stop when you stop.'

usage() {
    cat >&2 <<'EOF'
usage: ralph-loop [--branch <name>]
  --branch <name>  create <name> off HEAD, switch to it, then run
EOF
    exit 2
}

# Argument parsing
BRANCH=""
while [ $# -gt 0 ]; do
    case "$1" in
        --branch)
            [ $# -ge 2 ] || usage
            BRANCH="$2"
            shift 2
            ;;
        *) usage ;;
    esac
done

preflight() {
    if [ -z "${VIRTUAL_ENV:-}" ] && [ -z "${CONDA_PREFIX:-}" ]; then
        echo "ralph-loop: no python env active. Activate a venv/uv/conda env first." >&2
        exit 1
    fi
    if [ -n "$(git status --porcelain --untracked-files=no)" ]; then
        echo "ralph-loop: tracked files have uncommitted changes. Commit or stash before running." >&2
        exit 1
    fi
    if [ -n "$BRANCH" ]; then
        if git show-ref --verify --quiet "refs/heads/$BRANCH"; then
            echo "ralph-loop: branch '$BRANCH' already exists." >&2
            exit 1
        fi
        git checkout -b "$BRANCH"
    fi
}

invoke_claude() {
    local prompt="$1"
    claude -p \
        --settings "$SETTINGS" \
        --permission-mode dontAsk \
        "$prompt"
}

preflight

LOG_DIR=".claude"
LOG_FILE="$LOG_DIR/ralph-loop.log"
MAX_ITERS="${RALPH_MAX_ITERS:-50}"

mkdir -p "$LOG_DIR"

# Return 0 if any approved spec still has a Todo ticket whose Spec: matches.
# Spec format: a `## Status` header line followed by `Approved` on its own line.
approved_slugs() {
    local f
    for f in specs/*.md; do
        [ -e "$f" ] || continue
        if grep -A1 '^## Status$' "$f" | grep -q '^Approved$'; then
            basename "$f" .md
        fi
    done
}

# Print the path of every ticket whose Spec: matches an approved spec.
approved_tickets() {
    local slug t
    while IFS= read -r slug; do
        [ -z "$slug" ] && continue
        for t in tickets/*/*.md; do
            [ -e "$t" ] || continue
            grep -q "^Spec: $slug\$" "$t" || continue
            echo "$t"
        done
    done < <(approved_slugs)
}

# Ticket paths this run is driving: every ticket whose spec was Approved when
# the run started, frozen for the run's duration. Freezing matters because the
# agent flips a spec's `## Status` to Implemented once its last ticket is Done;
# recomputing the set from Approved specs each iteration would then drop that
# spec's tickets mid-iteration, hiding the completing Todo->Done transition and
# tripping the no_progress guard. Specs already Implemented before the run
# starts never enter this set, so the summary shows only this run's work.
declare -A SEEN_TICKETS
init_seen_tickets() {
    local t
    while IFS= read -r t; do
        SEEN_TICKETS["$t"]=1
    done < <(approved_tickets)
}

todos_remain() {
    local t
    for t in "${!SEEN_TICKETS[@]}"; do
        grep -q "^Status: Todo\$" "$t" && return 0
    done
    return 1
}

# Status value of a single ticket file (empty if the line is absent).
ticket_status() {
    grep -m1 '^Status:' "$1" 2>/dev/null | sed 's/^Status:[[:space:]]*//'
}

# Snapshot approved-spec ticket statuses into the associative array named $1.
snapshot_status() {
    local -n _snap="$1"
    _snap=()
    local t
    for t in "${!SEEN_TICKETS[@]}"; do
        _snap["$t"]=$(ticket_status "$t")
    done
}

# Print, to stderr, how each approved-spec ticket moved between loop start
# (START_STATUS) and now. Installed as the EXIT trap so it fires on every exit.
print_summary() {
    local -A end_status
    snapshot_status end_status
    echo "=== ralph-loop summary (exit: ${EXIT_REASON:-unknown}) ===" >&2
    {
        local t old new label mark
        for t in "${!end_status[@]}"; do
            old="${START_STATUS[$t]:-}"
            new="${end_status[$t]}"
            label=$(ticket_label "$t")
            if [ "$old" != "$new" ]; then
                mark=""
                [ "$new" = "Blocked" ] && mark=" *"
                printf '  %-28s %s -> %s%s\n' "$label" "$old" "$new" "$mark"
            else
                printf '  %-28s %s (unchanged)\n' "$label" "$new"
            fi
        done
    } | sort >&2
}

# Extract <spec-slug>/<NN> from a ticket file path and its Spec: line.
ticket_label() {
    local f="$1"
    [ -z "$f" ] && { echo "unknown"; return; }
    local slug
    slug=$(grep -m1 '^Spec: ' "$f" | sed 's/^Spec: //')
    local nn
    nn=$(basename "$f" | sed -E 's/^([0-9]+)-.*/\1/')
    echo "${slug:-unknown}/${nn:-??}"
}

log_line() {
    local label="$1" reason="$2"
    printf '%s ticket=%s exit=%s\n' "$(date -Iseconds)" "$label" "$reason" >> "$LOG_FILE"
}

# Baseline for the exit summary, and the trap that prints it on every exit path
# (clean finish, error, uncommitted, no_progress, blocked, cap).
declare -A START_STATUS before_status after_status
init_seen_tickets
snapshot_status START_STATUS
EXIT_REASON="finished"
trap print_summary EXIT

# Print the detected ticket set up front so the user sees the starting state
# before any agent runs.
print_initial_status() {
    echo "=== ralph-loop start: detected tickets ===" >&2
    {
        local t
        for t in "${!START_STATUS[@]}"; do
            printf '  %-28s %s\n' "$(ticket_label "$t")" "${START_STATUS[$t]}"
        done
    } | sort >&2
}
print_initial_status

iter=0
while todos_remain; do
    iter=$((iter + 1))
    if [ "$iter" -gt "$MAX_ITERS" ]; then
        log_line "unknown" "cap_hit"
        EXIT_REASON="cap_hit"
        echo "ralph-loop: iteration cap ($MAX_ITERS) hit." >&2
        exit 1
    fi

    snapshot_status before_status
    head_before=$(git rev-parse HEAD)
    echo "ralph-loop: launching agent (iter $iter/$MAX_ITERS)" >&2
    stderr_file=$(mktemp)
    set +e
    invoke_claude "$LOOP_PROMPT" 2> "$stderr_file"
    rc=$?
    set -e
    head_after=$(git rev-parse HEAD)
    snapshot_status after_status

    # Identify the ticket whose status changed this iteration. If more than one
    # changed, the last wins for the log label (cosmetic — any change counts).
    changed=""
    status_changed=0
    for t in "${!after_status[@]}"; do
        if [ "${after_status[$t]}" != "${before_status[$t]:-}" ]; then
            changed="$t"
            status_changed=1
        fi
    done
    label=$(ticket_label "$changed")

    if [ "$rc" -ne 0 ]; then
        tail=$(tr '\n' ' ' < "$stderr_file" | cut -c1-200)
        log_line "$label" "error:$tail"
        rm -f "$stderr_file"
        EXIT_REASON="error"
        echo "ralph-loop: claude exited $rc." >&2
        exit 1
    fi
    rm -f "$stderr_file"

    # Commit gate: a ticket was resolved but HEAD did not move -> uncommitted work.
    if [ "$status_changed" -eq 1 ] && [ "$head_after" = "$head_before" ]; then
        log_line "$label" "uncommitted"
        EXIT_REASON="uncommitted"
        echo "ralph-loop: ticket resolved but HEAD unchanged — work not committed." >&2
        exit 1
    fi

    # No ticket resolved: agent did nothing, or committed without resolving.
    if [ "$status_changed" -eq 0 ]; then
        log_line "${label:-unknown}" "no_progress"
        EXIT_REASON="no_progress"
        echo "ralph-loop: no ticket status changed after iteration." >&2
        exit 1
    fi

    if [ "${after_status[$changed]}" = "Blocked" ]; then
        reason=$(awk '/^## Block reason/{flag=1; next} /^## /{flag=0} flag' "$changed" | tr '\n' ' ' | cut -c1-200)
        log_line "$label" "blocked:$reason"
        EXIT_REASON="blocked"
        echo "ralph-loop: ticket blocked." >&2
        exit 1
    fi

    log_line "$label" "done"
done

if [ "$iter" -eq 0 ]; then
    EXIT_REASON="no_eligible_tickets"
    echo "ralph-loop: no eligible tickets found — nothing to do." >&2
    echo "  Expected work? Check that a spec's '## Status' line reads exactly 'Approved'," >&2
    echo "  and that tickets have 'Spec:' matching the spec filename and 'Status: Todo'." >&2
else
    echo "ralph-loop: finished — completed $iter ticket(s); no Todo tickets remain." >&2
fi
exit 0
