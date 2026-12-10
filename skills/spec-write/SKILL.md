---
name: spec-write
description: Invoke when writing or updating a spec — a standalone design artifact in specs/ that defines inputs, outputs, and behavior before implementation.
---

Write a spec for one task in `specs/<short-task-slug>.md`: everything the implementer must build, and nothing else. Use only verified facts and the template below. Do not write code.

A task can be a feature, an analysis plan, an experiment design, or a data pipeline.

**1. Start.**
- If `/software-align` made a draft spec, rewrite it in place. Do not create a second file or keep the decision list.
- Move each draft decision into the template: what to build goes in the body; each binding constraint goes in Decisions.
- Order the content so the spec reads top to bottom.

**2. Verify.**
- Verify each input, output, type, signature, schema, path, name, and dependency now. Do not leave a check to the implementation.
- Put each fact you cannot verify in Open questions, not in the body.
- If a design decision is missing or ambiguous, stop and invoke `/software-align` to get it from the user. Do not decide it yourself.

**3. Write.**
- Every line tells the implementer what to build or not build. Delete every other line, even if true.
- No user quotes, conversation history, how a decision was made, rejected options, or reasoning that does not constrain the implementation.
- Background and motivation go only in the one-paragraph Problem.
- No notes to the reader or summaries of changes.
- To add to an existing spec, put the content in the section where it belongs, rewriting that section if needed. Never add an appendix or new section.

**4. Keep the spec current.**
- While Status is Draft or Approved, record each changed design decision in the spec before continuing, and before the code that implements it.
- An Implemented spec is closed. Do not edit it.
- Only the user sets Status to Approved. Open questions must be empty first.

**Template.** Use this structure exactly.

# Spec: <task name>

## Status
Draft | Approved | Implemented
<date>

## Problem
What must exist, and why. One paragraph.

## Inputs
For each input: name, type, source, and constraints. Verified inputs only.

## Outputs
For each output: name, type, destination, and constraints.

## Behavior
What the code does, step by step, with edge cases and error handling. Name each file the change touches. No reasons.

## Out of scope
What the change does not do.

## Implementation plan
*`/software-eng` writes this section when it makes the tickets. Nobody updates it after that.*

## Decisions
One line per constraint the implementer could otherwise get wrong. The body says what to build. Give a reason only where the reason is the constraint: no general principles as reasons, and never who made the decision. May be empty.

## Open questions
Each unverified fact. Must be empty before Status is Approved.
