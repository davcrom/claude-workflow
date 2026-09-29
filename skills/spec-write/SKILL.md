---
name: spec-write
description: Invoke when writing or updating a spec — a standalone design artifact in specs/ that defines inputs, outputs, and behavior before implementation.
---

Write a spec: a concise technical specification of everything the
implementation needs. Not a design discussion, a literature review, or
implementation notes. One file per task, including analysis plans, experiment
designs, and data pipelines: `specs/<short-task-slug>.md`.

**Starting from a draft.**
`/software-align` leaves its resolved decisions in that same file, in the order
they were made. Rewrite it in place into the template — no second file, no raw
log left behind.
- Place every decision: what it does in the body, binding constraints in
  Decisions, anything marked open in Open questions.
- Reorder freely so the spec reads top to bottom.
- Verify anything the draft omits. Do not infer it.

**Verified facts only.**
Every input, output, type, signature, schema, path, name, and dependency must
be observed — read in a file or the underlying API or codebase, seen in real
data, or stated by the user. Verifying is part of the work. Anything
unverified, and any decision not yet made, goes in Open questions — never
stated as fact in the body.

**No narrative.**
Every line tells the implementer what to build or what not to build. Cut
anything else, however true.
- No user quotes, conversation history, order of discussion, account of how a
  decision was reached, rejected options, or reasoning that binds nothing.
- No background or motivation beyond the one-paragraph Problem statement.
- No notes to the reader, no summary of what changed in the spec.
- Never bolt new content onto a finished spec as an appendix, trailer, or
  ad-hoc subsection. Integrate it into the template section where it belongs,
  restructuring existing prose if needed.

**Review re-entry.**
If an ambiguity, gap, or unresolved decision surfaces during spec review, stop
editing and re-invoke `/software-align` to resolve it. Do not patch the spec
from your own inference.

**Lifecycle.**
- Write every design decision back to the spec before proceeding, and before
  the code change that implements it. A stale spec is a bug.
- Open questions must be empty before Status moves to Approved. Only the user
  moves Status to Approved.

**Template — always adhere to this structure:**

# Spec: <task name>

## Status
Draft | Approved | Implemented
<date>

## Problem
What needs to exist and why. One paragraph.

## Inputs
Each input: name, type, source, constraints. Verified entries only.

## Outputs
Each output: name, type, destination, constraints.

## Behavior
What it does, step by step. Edge cases and error handling. Every file the
change touches, nothing implicit. No rationale here.

## Out of scope
What this explicitly does not do.

## Implementation plan
*Populated by /software-eng at slice time. Not maintained as tickets change state.*

## Decisions
Constraints the implementation would plausibly get some other way, one line
each. The body says what; this section says why. Reason only where the reason
is what binds; generic principles are not reasons. No attribution, no quoted
reasoning. Empty is a valid section.

## Open questions
Anything unverified or unresolved. Must be empty before Approved.
