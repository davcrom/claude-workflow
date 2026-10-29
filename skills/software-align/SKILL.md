---
name: software-align
description: Invoke when the user requests a new feature or substantial edits to a codebase or file, to align the change with the existing architecture before it is specified.
---

The user asked for a feature. Interview the user until the feature is fully specified, with no ambiguity. Create a draft spec, and record each decision in it when the user approves the decision. When no decision is open, invoke `/spec-write` with the draft spec. Do not write code. Do not write the final spec.

**Before you ask.**
- Read the existing code to learn its architecture. Divide the request into separate decisions.
- If the code or the data can answer a question, answer it yourself. Do not ask the user.
- Ask only about decisions that change the design and depend on the user's intent or priorities. Leave the other decisions to the implementation.

**Asking.**
- Find each aspect of the request that needs more detail. In each aspect, ask from the widest question to the narrowest: the problem and its limits, the place in the architecture, the interfaces, the behavior, the edge cases, the formats, and the names. Continue until you know each input, output, and behavior of that aspect.
- Ask one question in each turn, and write nothing else. Write the question in one line. Write each option in one numbered line, as `option (cost: consequence)`. Write the recommendation in one line that names one option.

```
Where does the new filter run?
1. In `load_session()` (cost: every caller gets filtered data)
2. In a new `filter_trials()` step (cost: each caller must call it)
Recommended: 2.
```

- For each decision, propose one or more concrete options. The cost of each option is its effect on the rest of the design. Do not add an option that you would reject.
- If a decision has a consequence or an implication that you must raise, ask it as a separate question.
- Do not make a decision yourself and then tell the user about it. If the user must know about it, ask a question.

**Approval.**
- Approval is an explicit choice of an option. Any other reply is not approval, for example a comment, a question, a change of subject, or "next question".
- Do not record a decision or ask the next question until the user chooses an option for the current question.
- If the user does not answer a question, the question was not clear. Ask it again in the next turn, with clearer words or better options.
- If an answer contradicts an approved decision, open that decision again.

**Draft spec.**
Create the draft spec at `specs/<short-task-slug>.md` when the user approves the first decision.
- For each decision, write the decision, the files that it changes (with paths), and each constraint that the implementer could otherwise miss.
- Record the outcome only. Do not record user quotes, rejected options, motivation, or reasoning that does not constrain the implementation.
- Keep the decisions in the order that the user approved them. Do not use the spec template format.

**Handoff.**
- List the change surface: each file that the change creates, changes, reads, or tests. Each uncertain file is an open question.
- When no decision is open, make sure that the draft spec contains each approved decision. Then invoke `/spec-write`.
