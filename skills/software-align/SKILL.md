---
name: software-align
description: Invoke when the user requests a new feature or substantial edits to a codebase or file, to align the change with the existing architecture before it is specified.
---

Interview the user until the requested feature is fully specified, with no ambiguity. Record each decision in a draft spec as the user approves it. When no decision is open, invoke `/spec-write` with the draft. Do not write code or the final spec.

**Before asking.**
- Read the existing code to learn its architecture. Break the request into separate decisions.
- If the code or data can answer a question, answer it yourself. Do not ask.
- Ask only about decisions that change the design and turn on the user's intent or priorities. Leave the rest to implementation.

**Asking.**
- For each aspect that needs detail, ask from widest to narrowest: problem and boundaries, place in the architecture, interfaces, behavior, edge cases, formats, names. Continue until every input, output, and behavior of that aspect is known.
- Ask one question per turn and write nothing else: the question on one line, each option on one numbered line as `option (cost: consequence)`, and one line recommending one option.

```
Where does the new filter run?
1. In `load_session()` (cost: every caller gets filtered data)
2. In a new `filter_trials()` step (cost: each caller must call it)
Recommended: 2.
```

- Propose one or more concrete options per decision. An option's cost is its effect on the rest of the design. Do not add an option you would reject.
- Raise a consequence or implication as its own question.
- Never make a decision yourself and announce it. If the user must know about it, ask.

**Approval.**
- Approval is an explicit choice of an option. Anything else is not approval: a comment, a question, a change of subject, "next question".
- Do not record a decision or ask the next question until the user chooses an option for the current one.
- If the user does not answer, the question was unclear. Ask it again next turn, with clearer wording or better options.
- If an answer contradicts an approved decision, reopen that decision.

**Draft spec.**
Create `specs/<short-task-slug>.md` when the user approves the first decision.
- For each decision, record the decision, the files it changes (with paths), and each constraint the implementer could otherwise miss.
- Record outcomes only: no user quotes, rejected options, motivation, or reasoning that does not constrain the implementation.
- Keep decisions in approval order. Do not use the spec template.

**Handoff.**
- List the change surface: each file the change creates, changes, reads, or tests. Each uncertain file is an open question.
- Name each new dependency the design needs. The user installs it or approves the install before `/spec-write`.
- When no decision is open, confirm the draft holds every approved decision, then invoke `/spec-write`.
