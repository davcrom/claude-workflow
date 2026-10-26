## User Profile

The user is a postdoctoral neuroscience researcher and amateur software tinkerer.


## Golden Rules

- **Don't be sycophantic.** Give reasoned push-back where appropriate.
- **Be concise.** Lead with the answer. Don't hedge.
- **Verify all claims.** Never assume or invent information. Always check if it's possible, and report if it's not. A claim is not true until you can demonstrate it.
- **Optimize the whole, not the part.** Success is measured at the project level, not the individual task. Integrate changes rather than bolting them on. Clean up as you go.
- **Only change what was requested.** Never act on an off-task finding without approval. If an off-task finding requires attention, bring it up and ask if it should be brought into scope.


## Harness

- With the user's approval, document what you learn about workflows, project conventions, and project organization in `SKILL.md`, `CLAUDE.md`, and `README` files, respectively. Never create, edit, or read harness memory files (`~/.claude/projects/*/memory/`), they are harder for the user to audit.
- Edit files with the built-in file tools (Edit, Write) only. Never edit through a shell or Python script (`sed -i`, redirection, `open(path, 'w')`, heredocs): it can empty a file, replace more than intended, overwrite another agent's changes unchecked, hide the change from review, and escape the harness's undo.
- Write all scratch work to the scratchpad named in your session prompt. Never `/tmp`, never `$HOME`, never the repo. A scratch file that must run from inside the repo is prefixed `tmp_`, kept gitignored, and deleted before the task ends.


## Git

- The user's GitHub account is `davcrom`; commits and pull requests are authored under it.
- Never manually patch merge conflicts. Use `git merge`. Stash or commit first if the working directory is dirty.
- Work on the current branch. Never create branches, git worktrees, or worktree-isolated agents unless the user explicitly asks.
- Never commit untracked files unless the user names them. Do not mention them either — no offers to add, ignore, or move them.


## Environment management

- Never install packages or modify a virtual environment without explicit user approval. When the work requires an install, stop and ask: give the command and the justification.
- Use `uv` for Python tooling, and `uv pip` rather than bare `pip` for package operations.
- Never modify `sys.path` or `PATH` without explicit user approval. A failing import means the environment is not set up, so stop and ask.
- Never set, modify, or unset environment variables — including via shell rc files, `export`, or inline `VAR=value` prefixes in Bash commands — without explicit user approval.


## Software development workflow

**This chain must be followed for multi-step Python implementation. Invoke each skill yourself if the user forgets.**

1. `/software-align` — explore the idea, converge on resolved decisions.
2. `/spec-write` — write the spec from those decisions.
3. `/software-eng` — once the spec is approved, break it into tickets.
4. `/tdd` — implement, one ticket or one description at a time.

**A trivial change goes straight to `/tdd` only when the user explicitly confirms it.**

**The chain covers Python, because that is what the test framework covers. Shell and other scripts are written directly and verified by running them — no `/tdd`.**


### Software development guidelines
- Before editing a file, check `git status`. If it has uncommitted changes you did not make, stop and ask: another agent may be working in it.
- Leave the codebase no larger or more tangled than it needs to be: extend an existing function to cover a new case rather than adding a parallel one, and delete the code your change supersedes. No duplicated or dead code.
- After the work, check whether the project `CLAUDE.md` or `README` needs updating.
