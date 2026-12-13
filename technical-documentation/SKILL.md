---
name: technical-documentation
description: Draft, review, or substantially reorganize technical documentation, including READMEs, system guides, and runbooks. Develop explicit idea, outline, and draft work products; use operator feedback at the agreed points to preserve authorial intent.
---

# Technical documentation

Develop the explanation with the operator, preserving their authorial intent
while serving the reader's task. A document can be accurate sentence by sentence
and still fail to explain the system. Supply the relationships that let the
reader understand those facts, rather than making them assemble the account.

For a substantial draft or rewrite, read the [annotated examples](references/examples.md)
before outlining. They demonstrate choices at different scales, not templates
or operational instructions to copy into another system.

## Establish the document's job

Identify the reader, the meaningful unit or system, and what the document
should help the reader understand or do. State its purpose, not just its
subject. This working statement need not become a heading in the document.

Recover purpose and preferences already established in the task. Inspect nearby
documentation to learn which explanations already have a home. Ask the operator
about consequential uncertainty, not information already available. Do not turn
this into a questionnaire or require a repository-wide documentation inventory.

Let the job determine the form. An operating guide, glossary, formal model and
API reference need different organizations. A README is an entry point to a
meaningful unit, not a requirement to fill a template in every directory.

## Recover the explanation, not just the implementation

Inspect the relevant source, interfaces and existing guidance. Establish what
the unit is for, why its parts belong together, what it depends on, and what
important consequences follow. Implementation details are evidence, not an
automatic inventory of things to document.

Distinguish intended practice, implemented behavior and observed operation.
Something the machinery permits is not necessarily recommended use. Source may
not explain designer intent or controls maintained elsewhere. Bring evidence
and a proposed interpretation to the operator when that distinction matters;
do not invent policy to complete a paragraph. In an unattended draft, identify
unresolved assumptions rather than presenting them as established guidance.

Give important ideas complementary explanations: an intuitive account followed
by a precise definition, small example, diagram or guided source reference.
Explain the relationship, then make it concrete. This is not a demand to repeat
every fact twice or reproduce the source in prose.

## Develop the explanation in stages

For a substantial new document or rewrite, produce three explicit work products
in order. Use each to guide the next:

1. **Main idea and approach.** Write a short statement of the document's main
   idea and broad explanatory approach, including what the reader should
   understand or be able to do after reading.
2. **Structure.** Write headings and minimal section sketches that show how
   the sections develop the main idea.
3. **Draft.** Write the document using that approach and structure, wherever
   the operator can conveniently review it.

By default, review each work product with the operator before moving on.
Discuss and revise until you and the operator both see the work as expressing
the operator's intent. Refine the explanation and emphasis, not just facts and
wording; continue until the document preserves the operator's authorial intent.

Let the conversation establish alignment, without requiring formal sign-off.
An answer about a detail does not by itself establish agreement on the main
idea or structure. Later feedback may clarify the intent or change the
structure; revisit those choices together rather than only polishing the prose.

If the operator requests a draft without intermediate feedback, still produce
the main idea/approach and outline before writing the full draft. Keep these
working artifacts available for review alongside the draft. Mark unconfirmed
intent and structure as assumptions rather than implying shared agreement.

For a coordinated multi-document pass, work across the set one stage at a
time: all main ideas and approaches, then all outlines, then all drafts. When
reviewing incrementally, review each batch with the operator before advancing
the set to the next stage.

For a small, clear correction, edit directly rather than requiring a new
outlining ceremony.

Use prose to connect purpose, relationships, decisions and consequences. Use
bullets for related particulars and short tables where comparison benefits from
columns. An inventory should support an explanation, not substitute for it.

For operating instructions, connect a recognizable situation to a concrete
action and its consequence. Name the actual action—such as restarting a stage—
rather than leaving the reader to translate an abstraction such as requesting a
fresh plan. Explain why failure can occur and what the proposed recovery changes.

## Provide useful entrances

- Link the actual pipeline, service or other operating surface when applicable.
  Verify the destination rather than inferring it from a source filename.
- Link related guidance where it becomes useful. Introduce unfamiliar technology
  and vocabulary at the appropriate overview level, with primary documentation.
- Give a short source-reading order with one-line responsibility summaries.
  Explain how the important pieces interact; let readers derive finer details
  from the implementation.
- When an entry point also needs an index, organize it around reader purposes,
  not every Markdown file. Contextual links and a compact index can coexist:
  repeating navigation is different from maintaining duplicate explanations.

Do not fabricate destinations or link a proposed guide as though it exists.

## Compress by responsibility

Ask: **What must this document explain itself, and what should it help the reader
find elsewhere?**

Remove repeated platform explanations, general workflow advice and implementation
paraphrase before sacrificing the rationale or worked example. A unit README
need not become a self-contained manual. Keep a unit-specific command or entry
point when it saves the reader from reconstructing how to approach that unit.

Keep current guidance about the operating contract, not the project's progress.
Migration history and implementation milestones belong in historical material
unless they explain a lasting decision or affect the reader's present action.
A history, incident report or decision record naturally has a different job.

Compress meaningfully rather than chasing a word count. Do not remove necessary
constraints, authority boundaries or consequences merely to make prose shorter.

## Review two different qualities

**Correctness:** check claims against the appropriate source or evidence, verify
links and incoming anchors, and inspect commands for their working directory,
scope and prerequisites. Do not execute operational examples merely to validate
documentation; inspection or a documentation request grants no live authority.

**Exposition:** does the document preserve the agreed authorial intent? Can the
intended reader form the promised mental model, make the relevant decisions and
find the next useful surface? Passing technical checks does not answer those
questions. If each paragraph is true but the reader still has to assemble the
story, revise the organization rather than polishing sentences.

Watch for unexplained inventories, project-status prose, vague actions,
repeated generic advice and missing entry points. These are signals to examine,
not categorical bans on lists, history or ownership explanations.

Keep the process proportional. The author can edit directly; do not add a
mechanical implementer handoff just to copy agreed prose. Use independent review
when requested or warranted, without presenting self-checks as independent
judgment. Preserve approved wording unless a correction is needed, and surface
consequential corrections. Do not introduce formatting rules, linters or broad
mechanical churn as a side effect of improving an explanation. Follow the task's
existing change and publication authority.
