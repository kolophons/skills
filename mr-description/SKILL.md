---
name: mr-description
description: Write, review, or shorten MR and PR descriptions, or prepare one change for review with focused decision notes.
---

# MR descriptions

MR descriptions are change documentation. Explain what behavior changes, why,
how the change is applied, and how to verify the result. Write for reviewers and
the people who will apply or operate the change without the conversation context.

Use the target repository's MR/PR template and project guidance. Let the change
determine the structure and depth; a small fix may need only a paragraph and its
validation. Use headings, tables or diagrams when they make the explanation easier
to follow. Prefer connected prose to densely compressed facts.

For changes with deployment or operational effects, explain the application path,
consequential planned effects, and verification or rollback guidance the operator
needs. Distinguish planned behavior, completed checks, applied changes and observed
results. Keep remaining live checks explicit.

Summarize meaningful validation and link supporting CI or other shared evidence.
Omit local ticket IDs and investigation logs. Honor
whether the user requested a draft or an authorized live update.

## Preparing one change for review

Read the diff against the actual target branch. For a stacked MR, describe
what this MR adds to its parent, not the whole stack.

Look for a choice a reviewer might reasonably challenge that the diff alone
doesn't explain. Say what was chosen, why, and what the reviewer can judge.
Mention an alternative only if it was actually considered. For example:
“Retry reads but not writes: a timed-out write may already have succeeded.
Can callers tolerate an unknown outcome, or do we need idempotency keys?”

Keep rationale future readers will need in the description. If the user asks
for inline notes, anchor a line-specific question to the current diff without
repeating the description. A straightforward change may need no decision note.

## Focused review

Before publishing, make one editorial pass:

- Check that a reader can understand the resulting behavior and apply and verify
  the change. Include preserved behavior when it explains a non-obvious boundary.
- Ground claims in named checks, results and coverage; label material validation
  gaps precisely. Condense test inventories into the confidence they provide.
- Keep planned effects specific. Roll up repetition while retaining consequential
  exceptions; do not reduce resource changes to vague summaries.
- Remove assumed requirements, blockers and operator decisions. Include warnings
  or instructions only when this audience needs them for this MR.
- Cut work history, filler sections and duplicated diff details. Retain a detail
  when omitting it would change the reader's understanding, confidence or next action.
