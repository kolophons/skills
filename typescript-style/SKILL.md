---
name: typescript-style
description: Review, write, or refactor TypeScript code with explicit contracts, construction-established invariants, readable records, and composable expected failures. Use for TypeScript API and implementation-style decisions beyond formatting or linting; not for generic syntax tutoring alone.
---

# TypeScript Style

Make contracts, established facts, and failure alternatives legible in the code.
Apply these practices to the code being touched; do not turn a local improvement
into a wholesale type rewrite or dependency migration.

Adapted from the Companion v2 style guide. The guidance here is self-contained;
project-specific models still determine what an operation can promise.

## Document Consequential Contracts

Document functions that form a semantic module interface, not merely exports or
signatures. Include meaningful internal interfaces and consequential behavior
that a signature does not reveal.

- Use JSDoc for caller-relevant guarantees, obligations, effects, and failure
  behavior.
- Explain what success establishes, what may already have happened on failure,
  and who owns resources when those facts matter to callers.
- Use local comments for non-obvious implementation rationale.
- Avoid redundant narration and comment quotas; calibrate documentation through
  human review.

## Colocate Command Contracts

Keep command schemas and their types together. Collect human and tool names,
descriptions, usage, and schema references in a declarative table; compose
registrations with explicit handlers. Keep parsing and runtime behavior separate
from presentation metadata.

Do not turn a command table into a generic registration framework merely to
remove a few explicit calls.

## Prefer Simple Functions to Factories

Prefer a direct function accepting configuration and operation inputs over
two-step callback construction and registration when the latter adds no
meaningful contract.

A factory can be appropriate when construction establishes a real resource
lifetime or other contract. Capturing arguments alone does not justify another
abstraction.

## Prefer Readable Record Shapes

Avoid interface extension chains used only to accumulate fields or deduplicate
record declarations. A reader should see what a value contains without tracing
an inheritance chain to recover its fields.

Prefer a directly readable record or explicit composition of meaningful named
values. Meaningful composition is not mechanically replacing `extends` with an
intersection chain or nesting every field in another wrapper. Preserve
inheritance that expresses a genuine subtype contract. This is not authority for
a wholesale type rewrite.

## Define Constraints; Make Them True by Construction

State the constraints that define valid values and relationships, then choose
representations and construction paths that satisfy them. Prefer fewer
independent choices over more coordination and repeated checks.

**Keep one fact; derive the next.** Where one value determines another, derive
it rather than maintaining both independently.

For example, derive a resource's address from its parsed identity under the
project's addressing rules rather than independently choosing an identity and
an address and keeping them consistent. This establishes their correspondence,
not whether the resource is currently reachable.

The aim is less state and machinery, not more types or validation layers.

## Parse, Don't Validate

At boundaries, turn untrusted input into values whose construction establishes
the guarantees downstream code needs. Pass those values rather than repeatedly
checking information envelopes. A type assertion alone does not establish a
runtime fact.

Keep effects and fallible resource interactions at explicit owning seams; types
do not guarantee that external conditions remain unchanged.

## Compose Expected Failures Explicitly

Prefer NeverThrow `Result`/`ResultAsync` for expected fallibility and compose
with `map`, `mapErr`, and `andThen` where those operations clarify the flow. The
goal is a consistent, readable failure vocabulary across module interfaces, not
only fewer lines locally. Replace ad hoc propagation and representations as they
are touched; do not layer another envelope or mandate a global conversion.

Match explicit alternatives exhaustively with `ts-pattern`, including parse
failures. Do not use unchecked unwrap as ordinary error handling.

For example, a response parser could return
`Result<ValidAcknowledgement, ParseError>`, where a valid acknowledgement is
itself submission success or remote rejection. Successful parsing establishes a
valid response, not successful submission. The component owning submission
semantics still determines what that response establishes about delivery.

Results do not prove external liveness or erase effect and resource ownership,
cancellation, or delivery uncertainty. Programmer exceptions remain
rejected/thrown rather than being mislabeled as expected transport or domain
outcomes. When adapting throwing or rejecting APIs, classify the expected
failures rather than indiscriminately converting every exception into one.

Do not substitute Effect or invent a generic Result framework. A style review
is not permission for an unrequested project-wide library migration.

## Review Questions

- Does JSDoc explain consequential guarantees, obligations, effects, and failure?
- Are command schemas and types colocated, with metadata separate from behavior?
- Does staged construction establish a real contract or merely capture inputs?
- Can a reader recover a record's shape without chasing field-aggregation chains?
- Could a derived value eliminate an independent choice or consistency check?
- Does parsing establish the facts downstream code relies on?
- Are changing external conditions being mistaken for lasting type guarantees?
- Are expected failures composed consistently and alternatives matched exhaustively?
- Are parsing success, domain success, and delivery guarantees kept distinct?
- Are programmer exceptions preserved rather than disguised as expected outcomes?
- Does the change reduce machinery without broadening into a wholesale rewrite?

For code changes, run the target repository's formatter, type checker, lints, and
relevant behavior tests. Tooling checks do not replace review of semantic
contracts.
