---
name: spec-write
description: Invoke when writing or updating a spec — a standalone design artifact in specs/ that defines inputs, outputs, and behavior before implementation.
---

Write a spec for one task in `specs/<short-task-slug>.md`. The spec tells the implementer everything to build, and nothing else. Use only verified facts. Use the template below. Do not write code.

A task can be a feature, an analysis plan, an experiment design, or a data pipeline.

**1. Start.**
- If `/software-align` made a draft spec, rewrite that file in place. Do not make a second file. Do not keep the list of decisions.
- Put each decision from the draft in the template. What to build goes in the body. Each binding constraint goes in Decisions.
- Change the order of the content so that the spec reads from top to bottom.

**2. Verify.**
- Verify each input, output, type, signature, schema, path, name, and dependency. A fact is verified only if you read it in a file, the code, or an API, saw it in real data, or the user stated it.
- If you cannot verify a fact, write it in Open questions. Do not write it in the body.
- If a design decision is missing or ambiguous, stop. Invoke `/software-align` to get the decision from the user. Do not make the decision yourself.

**3. Write.**
- Each line tells the implementer what to build or what not to build. Delete each other line, even if it is true.
- Do not write user quotes, the history of the conversation, how a decision was made, rejected options, or reasoning that does not constrain the implementation.
- Write background and motivation only in the one paragraph of Problem.
- Do not write notes to the reader or a summary of changes.
- To add content to an existing spec, put it in the section where it belongs, and rewrite that section if necessary. Do not add an appendix or a new section.

**4. Keep the spec current.**
- While Status is Draft or Approved, write each changed design decision in the spec before you continue, and before the code that implements it.
- When Status is Implemented, the spec is closed. Do not edit it.
- Only the user sets Status to Approved. Open questions must be empty before that.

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
What the code does, step by step, with edge cases and error handling. Name each file that the change touches. No reasons.

## Out of scope
What the change does not do.

## Implementation plan
*`/software-eng` writes this section when it makes the tickets. Nobody updates it after that.*

## Decisions
One line for each constraint that the implementer could otherwise get wrong. The body says what to build. This section gives a reason only where the reason is the constraint. Do not give general principles as reasons. Do not say who made the decision. This section can be empty.

## Open questions
Each fact that is not verified. This section must be empty before Status is Approved.
