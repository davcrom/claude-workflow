---
name: tdd
description: Invoke when writing or modifying Python code — no exceptions. Shell and other scripts are written directly, without this skill.
---

Implement one change at a time. The scope is what the caller names: a ticket
file from `/software-eng`, a free-text description, or both.

**Before writing code.**
- Read what the caller named. For a ticket: the ticket file, the code under
  "Touches" and "Removes", and the spec section it points to. Otherwise: the
  code the work will touch.
- Sample actual data values before hardcoding thresholds, bins, mappings, or
  category sets.
- Reuse existing patterns and utilities, starting with any the ticket names
  under "Approach". Do not reinvent.
- If the work cannot be built as described — the spec is wrong, a dependency
  is missing, scope is unclear — stop and report. With a ticket, mark it
  Blocked (see Status) and return to `/software-eng` or `/spec-write`; without
  one, return to `/software-align` or `/spec-write`. Do not improvise a fix in
  code.
- Stay within scope. Flag an out-of-scope finding only if it is critical: it
  breaks something in use, or makes the requested work wrong. Drop everything
  else silently. Never act on one without approval.

**RED-GREEN-REFACTOR-COMMIT.**
Every change, no exceptions. One behavior at a time: one test, the code to
pass it, then the next. Never write the tests up front: tests written in bulk
check imagined behavior, not real behavior.
1. RED: stub the function, then write a test with concrete inputs and
   assertions on observable behavior through the public interface, so it
   survives refactoring. Run it. It must fail from missing logic, not a
   missing symbol.
   - Never test an absence — that a function, variable, parameter, or output
     key is gone. The deletion proves it; the check is that the tests covering
     the touched code still pass. A required rejection is behavior, not
     absence, and gets a test.
2. GREEN: write the minimum code to pass, following the Coding principles.
   Run it.
3. REFACTOR: with tests passing, answer each question as "yes — fixed,"
   "yes — out of scope, flagged if critical," or "no." No new features.
   - Does the code follow the repo's existing organizational patterns?
   - Could a built-in method or existing utility replace code you wrote?
   - Is there duplicated logic to replace with a reusable function or method?
   - Is any intermediate variable used once without clarifying anything?
   - Does any name fail to describe what the thing is or does?
   - Could a comprehension or vectorized operation replace a loop?
   - Does any function do more than one thing and want splitting?
   - Is there anything a cold reader couldn't understand from the code alone?
   - Does any test exist only to assert removed behavior is absent? Delete it.
   - Does every non-trivial function carry the docstring the Coding
     principles require?
4. COMMIT: one logical change per commit. Stage only the files this change
   touched, by explicit path — never `git add -A` or `git add .`, and never
   spec or ticket files even when this change modified them. The work is not
   complete until committed.

**Coding principles.**
- **Pythonic**: list comprehensions, context managers, generators, built-in
  functions. Follow PEP 8.
- **KISS**: minimum code that solves the problem.
- **YAGNI**: no features, abstractions, guards, null checks, or fallbacks until
  actually needed. Solve today's problem, not tomorrow's hypothetical.
- **DRY**: extract logic that appears twice; leave it inline if once.
- **SOLID**: one responsibility per function; open for extension, closed for
  modification; depend on abstractions, not concretions.
- **Vectorize**: array operations over Python loops.
- **Fail loud**: catch specific exceptions; never bare `except`; never `assert`
  for runtime validation.
- **Separation of concerns**: data, logic, and I/O in distinct layers.
- **Explicit defaults**: meaningful defaults in the function signature, not
  buried in the body.
- **Imports at the top**: no function-level imports, except optional
  dependencies that should not be required at module load.
- **Type hints** on all function signatures.
- **Docstrings**: NumPy-style on every non-trivial function; skip one-line
  helpers whose name says it all. Document what the signature does not show —
  units, shape, side effects, why — not a restatement of the types.
- Functions: ≤40 lines, ≤5 parameters, one clear purpose.

**For data science.**
- Set and document random seeds for all stochastic operations.
- Pin dependencies and document the environment.
- Make pipelines idempotent: re-running produces the same result.
- Separate data loading, preprocessing, modeling, and evaluation.

**Before claiming the work complete.**
- Run code snippets to verify actual behavior.
- Inspect output data structures: shapes, types, null counts, value ranges.
- Confirm the ticket's Acceptance check passes end to end; without a ticket,
  confirm the change behaves as the caller described.
- Run only the acceptance check and the tests covering the code you touched.
  The whole suite is a pre-push step, not a per-change gate.
- Delete the code the ticket lists under "Removes" and confirm the tests
  covering the touched code still pass. The ticket is not done until that code
  is gone. Do not originate deletions: superseded code the ticket did not list
  is an out-of-scope finding.
- Update the statuses (see Status).

**Status.**
Only when a ticket was named. A tool greps these as whole lines, so write them
exactly: the status word alone, no trailing date or punctuation.
- On starting: `Status: In progress`.
- On blocking: `Status: Blocked`, plus a `## Block reason` section quoting the
  concrete obstacle in one short paragraph.
- On finishing: `Status: Done`. Then read the spec slug from the ticket's
  `Spec:` field. When every ticket with that `Spec:` has `Status: Done`, set
  the spec's status to:
  ```
  ## Status
  Implemented
  <date>
  ```

**If asked to skip tests.** Confirm with the user before proceeding.
