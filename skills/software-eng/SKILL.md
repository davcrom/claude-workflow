---
name: software-eng
description: Invoke after a spec is approved, to review it and break it into implementation tickets.
---

Review an approved spec, survey the codebase, and slice the spec into tickets
an implementer builds one at a time. Do not write code — that is `/tdd`.

**Review the spec first.**
The spec must exist, be Approved, and survive your review (see `/spec-write`).
If it is missing, still Draft, wrong, or incomplete, stop and report. Do not
ticket it: fix it under `/spec-write` and get re-approval first.

**Survey the codebase before slicing.**
- Read the code the spec will touch. Note its conventions — style, structure,
  naming.
- Identify where new code belongs. Flag poor structural fit before ticketing it.
- Act only within the spec's blast radius — the code it touches, duplicates,
  or supersedes. Never refactor the wider codebase.

**Reuse by generalizing, before adding.**
Apply this test to each new behavior before ticketing a new function.
- Strip the caller-specific particulars — literal values, hardcoded names, the
  data labels it assumes. What remains, the algorithm plus the shape of data
  it runs on, is the core operation.
- If an existing function has the same core once its particulars become
  parameters (a value, a name, or a passed-in function), generalize it to
  serve both, pass the particulars as arguments, and route both callers
  through it. Do not ticket a parallel function.
- The tell: unifying with only added parameters means the core is shared —
  unify. Unifying that forces an internal branch on a mode or type flag
  (`if analysis == "x"`) means the cores differ — keep them separate. A mode
  branch signals the wrong abstraction; never write one.

**Remove what the change supersedes.**
Within the same blast radius, audit what the change makes dead:
- functions now reached only through a newly generalized function,
- parameters or branches the new design no longer hits,
- modules the spec wholly replaces.

Grep the callers to confirm nothing else uses each item. Put every
confirmed-dead item in the `## Removes` section of the ticket that introduces
its replacement — not a follow-up. A ticket is not done until its superseded
code is gone.

**Verify external data before ticketing it.**
When a ticket depends on the shape of external data — an API response, a file
format, a library's return value — fetch a real sample; network access is
available. If you cannot, ask the user.
- Write the verified facts into the ticket, date-stamped: exact field names,
  types, one example value, and any gotcha (a number served as a string, an
  unexpected page size).
- Do not write mock data or fixtures into test modules. The implementer builds
  them from the ticket under `/tdd`.

**Slice the spec into tickets.**
Every behavior in the spec maps to a ticket. Nothing in a ticket goes beyond
the spec.
- **Vertical slice**: touches every layer needed to deliver one testable
  behavior end to end. Not a horizontal layer ("all the I/O"), not a whole
  subsystem.
- **Self-contained**: explicit inputs and outputs; names the files, functions,
  and existing patterns to reuse. The implementer should not need to
  re-derive context from the spec.
- **One commit**: roughly one logical change.
- **Ordered by dependency**: each ticket lists the tickets that must land
  before it.
- **Automatically testable**: at least one concrete automated acceptance check
  that gives immediate feedback and passes in the implementer's environment —
  headless, no display, no network. A manual check (GUI, browser, live
  network) is never the only acceptance; pair it with an automated one and
  label the manual part "not a gate".
- **Logic apart from UI and I/O**: put the logic in a dependency-free function
  the test calls directly; leave the thin UI or network wrapper to the manual
  check. If verifying needs a display or live network, split off the part that
  does not. Do not write integration or GUI tests.

**Ticket files.**
- One file per ticket: `tickets/<spec-slug>/<NN>-<short-slug>.md`, numbered in
  dependency order, restarting at `01` for each spec.
- Don't commit specs or tickets; both are local working files.
- Always adhere to this structure:

# Ticket: <title>

Spec: <spec-slug>
Status: Todo | In progress | Blocked | Done
Blocked by: <ticket numbers, or "none">  (same-spec: `<NN>`; cross-spec: `<spec-slug>/<NN>`)

## Goal
The one testable behavior this slice delivers.

## Touches
Files, functions, and modules this ticket creates or modifies.

## Removes
Code this ticket deletes because the change supersedes it, with the confirmation
that no caller remains. "None" if it deletes nothing.

## Approach
Existing patterns, utilities, and conventions to reuse. How it fits the codebase.

## Acceptance
The concrete check that proves it works — inputs and expected outputs.

**After ticketing.**
- Populate the spec's `## Implementation plan` once, with one bullet per ticket
  in dependency order (`tickets/<spec-slug>/<NN>-<slug>.md`). Do not update it
  as tickets change state — status lives in the ticket files.
- Report the ticket list and dependency order to the user.
- Implementation happens under `/tdd`, one ticket at a time.
