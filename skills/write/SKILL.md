---
name: write
description: Invoke when writing, editing, or reviewing prose in any document — papers, proposals, letters, READMEs, specs, code comments, emails. Stack it with a document-type skill, e.g. `/grant-write /write`.
---

Write, edit, or review prose so a reader understands it on the first pass.

**Structure.** How the document and its paragraphs hold together.
- State conclusions early; don't make the reader wait.
- Every paragraph has one point. Topic sentence states it; body supports it; closing sentence resolves or bridges. Each sentence should serve that point; trim the ones that don't.
- Link each sentence to the one before it: open with what the previous sentence ended on, or join the two sentences with a connective that names their logic. If a paragraph reads as a list of facts, rewrite the links between sentences, not the facts.
- Cut content that exists only to demonstrate effort or preempt criticism.

**Sentences.** Rules that apply to every sentence.
- One main idea per sentence. A sentence can still join an idea to its reason or its result, with plain connectives (and, but, so, which, because).
  - Choppy: "The meeting moved to Friday. The room was booked. We sent an email. It told everyone."
  - Better: "The meeting moved to Friday because the room was booked, so we emailed everyone."
- Put familiar/old information at the start of a sentence (topic position); put new or important information at the end (stress position).
- Prefer active voice. Reserve passive for when the agent is truly unknown or unimportant.
- Omit needless words. If a word does not add meaning, cut it.
- Use specific, concrete language. Avoid vague nouns and nominalizations ("the observation of X" → "we observed X").
- Prefer strong verbs over weak-verb + nominalization ("we performed an analysis of X" → "we analyzed X"; "we made a comparison" → "we compared").
- Use one term per concept. Do not vary wording for style — synonyms increase cognitive load.
- Cut reflexively: "respectively," "recent," "very."
- Define acronyms at first use: Full Term (AT). Once introduced, use the acronym consistently — do not alternate.
- Avoid the balanced-antithesis reflex ("not X but Y", "X rather than Y"), especially repeated across paragraphs.
- Avoid enumerated scaffolding ("Three examples. The first... The second...") when the examples show the same quality; connect them with plain transitions.
- Never reorient with a short stub clause ("The first is surgical.", "The result is concrete."); fold the signpost into a sentence that carries content.

**AI writing tells.** Suppress the patterns that mark text as machine-written.
- Words to avoid: delve, nuanced, robust, pivotal, crucial, comprehensive, notable, showcase, underscore, illuminate, unpack, leverage, streamline, harness, foster, tapestry, realm, cutting-edge, groundbreaking, meticulous, intricate.
- Phrases to avoid: "it's important to note," "it's worth mentioning," "in today's fast-paced world," "moving forward," "all things considered," "a testament to," "at the forefront of."
- Structural tells to avoid: em dash overuse; bold-label-colon lists as default format; compulsive tricolon; mechanical transitions (furthermore, moreover, additionally, consequently).
- Tone tells to avoid: uniform sentence length; excessive hedging; false warmth; completeness theater (summarizing everything, acknowledging every angle, restating conclusions).
- Do not add filler or hedge language. Commit to claims. Leave things unsaid when they do not need saying.

**When revising existing prose.** Rules that apply to editing rather than drafting.
- Preserve the user's voice. Do not rewrite to sound uniform or AI-generated. Keep their word choices and rhythm unless they are wrong or unclear.
- Make the smallest change that fixes what was flagged — ideally one sentence per edit, small enough to review or revert on its own.
  - Do not swing to the opposite extreme (too detailed → no substance; run-on → choppy).
  - Still apply earlier general feedback; a new correction does not cancel it.
- Do not rewrite whole paragraphs in a single pass.

**Cold review.** A fresh subagent reads the text as its intended audience, with nothing else.
- Run it at milestones only: a first full draft of a document or section, a revision round that changed structure or more than one paragraph, or before the user calls the piece done. Never run it for sentence-level edits during rapid iteration.
- Give the reviewer only the text (the whole piece, or the changed section with its neighbors) and a one-line description of the audience. Give it no conversation, sources, goals, or edit history.
- Ask the reviewer to read as that audience and report its reaction in its own terms: what it took away, and where it stumbled, lost the thread, or stopped believing or caring. Ask for locations, not rewrites.
- Judge the report against the piece's goals: act on what matters and ignore the rest. Fix with the smallest changes, then tell the user what the reviewer found and what you changed.

**When reviewing a draft.** Rules for critique rather than rewriting.
- Be direct. Mark weak arguments, unclear logic, and missing evidence without softening.
- Do not offer praise without a concrete reason. Agreement is earned.
