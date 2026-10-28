# Sources

Sources behind the rules in `output-styles/direct.md`.

**ASD-STE100 Simplified Technical English** — https://www.asd-ste100.org

Aerospace controlled-language standard. The sentence rules come from it: one
idea per sentence, 20 words for instructions and 25 for descriptions, active
voice, condition before action, numbered imperative steps, one word for one
meaning, and noun clusters of no more than three words. Its approved-word
dictionary is not used, because a prompt cannot apply it.

**Prompting in Simplified Technical English** —
https://themenonlab.blog/blog/asd-ste100-simplified-technical-english-prompting

Describes ASD-STE100 as an output constraint for LLMs. Reported gains come from
tool authors and have no independent evaluation.

**caveman** — https://github.com/JuliusBrussee/caveman

Origin of the previous terseness hook. Kept: answer first, no filler, exact
copies of code and error text, no dropped negations. Dropped: fragments and
missing articles, because they remove who did what and make a reply ambiguous.

**Concise output style** (built into Claude Code, read from the v2.1.311
binary) — https://code.claude.com/docs/en/output-styles

Source of the result-first, no-narration, no-hedging, and full-detail-on-request
rules. A custom style replaces a built-in one, so `direct.md` restates them.
Claude Code also adds a per-turn reminder for every active style ("<Name> output
style is active. Remember to follow the specific guidelines for this style."),
so the style does not need a hook to keep the rules near the end of the prompt.

**Show and Tell: Prompt Strategies for Style Control in Multi-Turn LLM Code
Generation** — https://arxiv.org/html/2511.13972

Instructions cut verbosity by 56%, examples by 20%, both by 70%. A model can
also copy the length, topic, and tone of an example. Thus `direct.md` gives a
short example only for a rule that the model can read in more than one way, and
puts the example in the rule.
