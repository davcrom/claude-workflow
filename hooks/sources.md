# Sources

Sources behind the rules in `chat-terse.md`.

**Show and Tell: Prompt Strategies for Style Control in Multi-Turn LLM Code
Generation** — https://arxiv.org/html/2511.13972

Measured three ways of controlling verbosity against a control condition:
instructions alone cut it by 56%, examples alone by 20%, the two combined by
70%. Instructions are the stronger single lever, but examples add to them rather
than duplicating them. This is why the file pairs its imperatives with a worked
example instead of relying on either one.

**Prompt engineering best practices** (Anthropic) —
https://claude.com/blog/best-practices-for-prompt-engineering

Models condition most strongly on the last tokens of the prompt. The hook fires
on every turn and lands at the end of the prompt, so it is the right home for
anything that has to survive a long session — the example in particular, since
calibration is what fades first.
