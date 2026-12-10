---
name: software-eng
description: Invoke after a spec is approved, to review it and break it into implementation tickets.
---

Review an approved spec and break it into tickets that an implementer builds and commits one at a time. Do not write or change code. Do not commit the spec or the tickets.

**1. Review the spec.**
- The spec must exist with Status Approved. If not, stop and tell the user.
- Check each name, path, signature, and type in the spec against the code.
- If a fact in the spec is wrong or missing, stop. Correct it with `/spec-write`, and get the user's approval again.
- If a design decision is missing or ambiguous, stop and invoke `/software-align`.

**2. Read the code.**
- Read the code the spec touches. Find where the new code goes.
- If the spec puts new code where it does not fit the existing structure, stop and invoke `/software-align`.
- Work only on code the spec touches, duplicates, or replaces.

**3. Plan the change.**
Reuse existing functions:
- Before planning a new function, compare it with the existing ones. Strip the caller-specific parts (literal values, hard-coded names, data labels) and compare what remains: the algorithm and the shape of its data.
- If an existing function does the same thing once those parts become parameters (a value, a name, or a function), plan to generalize it: route both callers through it, passing the specific parts as arguments. Never plan a parallel function.
- If the two can share code only through a branch on a mode or type (`if analysis == "x"`), they do different things. Keep them separate. Never write a mode branch.

Remove dead code:
- In the code the spec touches, find what the change makes dead: functions a generalized function replaces, parameters and branches the new design does not use, and modules the spec replaces.
- Search for each item's callers to confirm nothing else uses it.
- List each dead item under Removes in the ticket that adds its replacement. No separate deletion tickets.

Verify external data:
- If a ticket depends on an external data format (an API response, a file format, a library's return value), get a real sample. If you cannot, ask the user.
- Record the verified facts in the ticket, with the date: exact field names, types, one example value, and each surprise (e.g. a number sent as a string).
- Do not write mock data or fixtures in test modules. The implementer builds them from the ticket.

**4. Prepare the repository.**
Make each structural change the tickets need that is not a code edit: create, move, rename, or delete folders and files. Do not write or change code.

**5. Write the tickets.**
Put each behavior of the spec in a ticket, and nothing that is not in the spec. Each ticket must:
- Deliver one testable behavior through every layer it needs. No ticket for a single layer (e.g. all the I/O) or for a whole subsystem.
- Hold all the context the implementer needs: inputs, outputs, and the files, functions, and existing patterns to use.
- Be one commit with one logical change.
- List the tickets that must be done first.
- Have at least one automated acceptance check that runs in the implementer's environment, with no display and no network. A manual check (GUI, browser, live network) is never the only check; label each one "not a gate".
- Keep logic separate from UI and I/O: put the logic in a dependency-free function that the test calls directly, and leave the UI or network part to the manual check. No integration or GUI tests.

Write each ticket to `tickets/<spec-slug>/<NN>-<short-slug>.md`, numbered from `01` per spec in dependency order. Use this structure exactly:

# Ticket: <title>

Spec: <spec-slug>
Status: Todo | In progress | Blocked | Done
Blocked by: <ticket numbers, or "none">  (same spec: `<NN>`; other spec: `<spec-slug>/<NN>`)

## Goal
The one testable behavior this ticket delivers.

## Touches
The files, functions, and modules this ticket creates or changes.

## Removes
The code this ticket deletes because the change replaces it, and confirmation that no caller remains. "None" if nothing.

## Approach
The existing patterns, utilities, and conventions to use, and how the change fits the code.

## Acceptance
The check that proves the ticket works, with inputs and expected outputs.

**6. Finish.**
- Write the spec's `## Implementation plan` once: one line per ticket, in dependency order, as `tickets/<spec-slug>/<NN>-<slug>.md`. Never update it when a ticket's status changes; the ticket files hold the status.
- Tell the user the structural changes you made, and the tickets and their order. Then stop.
