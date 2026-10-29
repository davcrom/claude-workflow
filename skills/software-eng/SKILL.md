---
name: software-eng
description: Invoke after a spec is approved, to review it and break it into implementation tickets.
---

Review an approved spec and divide it into tickets. An implementer builds and commits one ticket at a time. Do not write or change code. Do not commit the spec or the tickets.

**1. Review the spec.**
- The spec must exist and have Status Approved. If it does not, stop and tell the user.
- Compare the spec with the code. Make sure that each name, path, signature, and type in the spec is correct.
- If a fact in the spec is wrong or missing, stop. Correct it with `/spec-write`, and get the user's approval again.
- If a design decision is missing or ambiguous, stop. Invoke `/software-align`.

**2. Read the code.**
- Read the code that the spec touches. Find where the new code goes.
- If the spec puts new code where it does not fit the existing structure, stop. Invoke `/software-align`.
- Work only on the code that the spec touches, repeats, or replaces.

**3. Plan the change.**
Reuse existing functions:
- Before you plan a new function, compare it with the existing functions. Remove the parts that are specific to the caller: literal values, hard-coded names, and data labels. Compare what remains: the algorithm and the shape of its data.
- If an existing function does the same thing when these parts become parameters (a value, a name, or a function), plan to generalize it. Send both callers through it, and give the specific parts as arguments. Do not plan a parallel function.
- If the two functions can share code only with a branch on a mode or a type (`if analysis == "x"`), they do different things. Keep them separate. Never write a mode branch.

Remove dead code:
- In the code that the spec touches, find the code that the change makes dead: functions that a generalized function replaces, parameters and branches that the new design does not use, and modules that the spec replaces.
- Search for the callers of each item, to make sure that nothing else uses it.
- Put each dead item in the Removes section of the ticket that adds its replacement. Do not make a separate ticket for it.

Verify external data:
- If a ticket depends on the format of external data (an API response, a file format, or the return value of a library), get a real sample. If you cannot get one, ask the user.
- Write the verified facts in the ticket, with the date: the exact field names, the types, one example value, and each surprise (for example, a number sent as a string).
- Do not write mock data or fixtures in test modules. The implementer makes them from the ticket.

**4. Write the tickets.**
Put each behavior of the spec in a ticket. Do not put anything in a ticket that is not in the spec. Each ticket must:
- Deliver one behavior that a test can check, through each layer that the behavior needs. Do not make a ticket for one layer (for example, all of the I/O) or for a full subsystem.
- Contain all the context that the implementer needs: the inputs, the outputs, and the files, functions, and existing patterns to use.
- Be one commit, with one logical change.
- List the tickets that must be done before it.
- Have at least one automated acceptance check that runs in the implementer's environment, without a display and without a network. A manual check (GUI, browser, or live network) is never the only check. Label each manual check "not a gate".
- Keep the logic separate from the UI and the I/O. Put the logic in a function without dependencies, which the test calls directly. Leave the UI or network part to the manual check. Do not write integration tests or GUI tests.

Write each ticket in `tickets/<spec-slug>/<NN>-<short-slug>.md`. Number the tickets in dependency order, from `01` for each spec. Use this structure exactly:

# Ticket: <title>

Spec: <spec-slug>
Status: Todo | In progress | Blocked | Done
Blocked by: <ticket numbers, or "none">  (same spec: `<NN>`; other spec: `<spec-slug>/<NN>`)

## Goal
The one behavior that this ticket delivers, which a test can check.

## Touches
The files, functions, and modules that this ticket creates or changes.

## Removes
The code that this ticket deletes because the change replaces it, and the confirmation that no caller remains. "None" if the ticket deletes nothing.

## Approach
The existing patterns, utilities, and conventions to use, and how the change fits the code.

## Acceptance
The check that proves that the ticket works, with inputs and expected outputs.

**5. Finish.**
- Write the `## Implementation plan` section of the spec one time: one line for each ticket, in dependency order, as `tickets/<spec-slug>/<NN>-<slug>.md`. Do not update it when the status of a ticket changes. The ticket files hold the status.
- Tell the user the list of tickets and their order. Then stop.
