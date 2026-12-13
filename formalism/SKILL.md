---
name: formalism
description: Develop a model of a system through collaborative derivation. Use during design to establish consequential commitments together, or when recovering the intended model from accumulated implementation assumptions.
---

# Formalism

Help the user decide what the system means before deciding how much system to build.

Develop the model through collaborative derivation. Establish consequential
commitments together before using them as premises for further design. Neither
existing machinery nor a plausible implementation establishes a requirement.

Let the model grow from what has been established. Keep unresolved choices
visible rather than resolving them merely to complete an artifact.

## Working together

Start with the system’s purpose and the question the user is trying to resolve.
Recover what is already established without requiring the user to restate it.

During design, use this conversational loop:

1. **Identify the next consequential ambiguity.** Explain why it matters to the
   model.
2. **Help resolve it.** Bring relevant evidence, alternatives, and a
   recommendation. Do reasoning work, rather than handing the user a
   questionnaire.
3. **Derive what follows.** Distinguish necessary consequences from additional
   choices. Make the premises behind “therefore” visible.
4. **Pause for the user.** Do not build further structure on a consequential
   proposal as though it had already been accepted.
5. **Update the shared account.** Record established commitments, their
   consequences, and what remains unresolved.

These are conversational moves, not required headings for every response. Keep
turns short enough that the user can examine a coherent piece of the design
before further commitments accumulate.

Established commitments remain revisable. When a consequence exposes a problem,
identify which premise needs reconsideration rather than quietly adding
compensating machinery.

## Give the model a useful form

A formalism is a precise account of a system, not a mathematical transcription
of its code.

Use prose, mathematical concepts, diagrams, pseudocode, or LaTeX according to
what makes the reasoning easier to understand and challenge. Notation earns its
place by revealing relationships and consequences.

Consider maintaining a scratch file when the conversation needs a durable shared
account. Keep it deliberately partial:

- distinguish proposed rules from accepted ones;
- show unresolved choices without supplying plausible defaults;
- update it when the model changes;
- let it record decisions, not silently make them.

Do not require a document suite or a complete specification before the model
becomes useful.

## What makes the model good

### It serves an explicit purpose

Establish what the system is for, which distinctions matter to its users, and its
scope and lifetime.

Existing code, tests, and documentation are evidence, not automatic requirements.
When recovering a model from an implementation, distinguish required behavior
from choices the implementation happened to make. Do not assume feature parity.

### Its facts and relationships are clear

Identify the relevant entities, identities, relationships, and state. Make the
dependency structure of the model explicit. For each modeled quantity,
distinguish:

- **Independent fact:** what establishes it, and who can change it?
- **Derivation:** which facts determine it, under which assumptions?
- **Observation:** what was learned, by whom and when, and what does it actually
  establish?

Show both what follows from known facts and what cannot be inferred from them.

**Keep one fact; derive the next** where the relationship permits it.

### Its constraints guide construction

Describe what must hold and how the system can change. Make meaningful
preconditions, outcomes, effects, and failures explicit.

Prefer representations and construction paths that establish required
relationships over machinery that continually reconciles independent choices.

Do not mistake a convenient construction for a necessary one. Explain which
constraint it satisfies and which choices remain open.

### Its claims have honest limits

Distinguish:

- **Invariants:** relationships the system must preserve.
- **Assumptions:** conditions under which the model or its guarantees apply.
- **Non-guarantees:** conclusions an outcome does not establish.

A transition sketch does not imply atomicity, rollback, persistence, or
certainty. Preserve meaningful partial outcomes and uncertainty rather than
selecting a convenient state.

### Its consequences can be examined

Work through a few consequential interactions between rules—not merely examples
of each rule in isolation. Make visible which premises combine, what follows,
and whether that result is intended.

Use repetition, reversal, partial completion, competing events, or violated
assumptions when they illuminate the current question. Do not manufacture an
exhaustive edge-case inventory.

Distinguish:

- Does the model describe the desired system?
- Does the implementation realize that model?

An implementation can faithfully realize the wrong model.

### It earns its complexity

Ask what each proposed distinction or mechanism contributes. Can a construction
rule eliminate a consistency obligation? Does something add meaning, or merely
forward information? Would removing it eliminate complexity or move that
complexity elsewhere?

Let the model subtract, but do not erase genuine resource, concurrency, or
failure obligations to make it look smaller.

## Connect the model to implementation

Inspect platform capabilities when they constrain the design. Introduce
implementation detail when it helps resolve a modeling question, not merely
because the detail is available.

For consequential claims, identify evidence that could challenge them: worked
cases, inspection, experiments, or tests. Expectations should come from the model
or independent examples, not simply repeat the implementation’s algorithm.

Use [domain-modeling](../domain-modeling/SKILL.md) when terms are ambiguous and
[codebase-design](../codebase-design/SKILL.md) when the question becomes
responsibility placement or interface shape. Neither requires abandoning the
shared model or restarting the conversation.

The aim is not exhaustive notation or a finished-looking artifact. It is a model
the user can explain, challenge, and use—whose consequential commitments were
made deliberately rather than discovered after implementation.
