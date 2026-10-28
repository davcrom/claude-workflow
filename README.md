# claude-workflow

My Claude Code configuration: global instructions, skills, output styles, and settings.

## Contents

| Path | What it holds |
|---|---|
| `CLAUDE.md` | Global instructions loaded into every session |
| `settings.json` | Harness settings: model, permissions, output style |
| `skills/<name>/SKILL.md` | One skill per folder, loaded when its description matches the task |
| `output-styles/direct.md` | Reply rules for every turn, selected by `outputStyle` in `settings.json` |
| `bin/ralph-loop.sh` | Runs headless Claude sessions that implement approved spec tickets one at a time |

## Setup

Link the repo into `~/.claude`:

```bash
ln -s ~/code/claude-workflow/CLAUDE.md ~/.claude/CLAUDE.md
ln -s ~/code/claude-workflow/settings.json ~/.claude/settings.json
ln -s ~/code/claude-workflow/skills ~/.claude/skills
ln -s ~/code/claude-workflow/output-styles ~/.claude/output-styles
```

Edits are live in every session as soon as they are saved, and so is whichever branch is checked out. Commit or stash before switching branches. Output styles are the exception: Claude Code reads them at startup, so restart it after editing one.

## Usage

Skills load automatically when their description matches the task. To load one explicitly, type its name at the start of a message; several can be stacked, e.g. `/grant-write /write draft the aims`.

To implement approved tickets unattended, activate the project's Python environment and run `bin/ralph-loop.sh` from the project root. `--branch <name>` creates the branch off `HEAD` and runs there.

## Skill conventions

**Descriptions.** The description is the only part Claude sees when deciding whether to load a skill.
- Start with "Invoke when..." and name concrete triggers: the activities or task types that should load the skill.
- Frontmatter holds `name` and `description` only. The name is kebab-case and matches the folder.

**Sources.** Track the external sources behind a skill's rules (books, papers, articles) in `sources.md` beside `SKILL.md`.
- Do not cite sources in `SKILL.md`; keep it to instructions.
- Add an entry whenever a new source informs the skill.
- Output styles are the exception: Claude Code loads every file in `output-styles/` as a style, so their sources go in `docs/output-styles-sources.md`.
