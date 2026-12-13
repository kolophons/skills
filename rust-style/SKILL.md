---
name: rust-style
description: Review, write, or refactor Rust code so semantic type boundaries, contextual errors, persistent schema tokens, and outcome classification are explicit. Use for Rust API and implementation-style decisions beyond rustfmt or Clippy; do not use for generic syntax tutoring or performance work alone.
---

# Rust Style

Favor source whose types, namespaces, and control flow state what the program has
learned. Apply these checks where they improve the current code; do not force a
preferred shape when the existing form communicates distinct phases more clearly.

Related skills approach system legibility at different levels:
[formalism](../formalism/SKILL.md) identifies facts and constraints;
[codebase-design](../codebase-design/SKILL.md) allocates responsibilities to modules
and interfaces; this skill makes those decisions legible in Rust.

## Parse, Don't Validate

Treat any fallible representation transition as parsing, not only byte decoding.
Ask what fact the transition establishes and whether its result type preserves that
fact.

- Return invariant-bearing domain types rather than validating and returning the
  original weaker representation.
- Keep representations private when public construction could violate the
  invariant.
- Put fallibility at representation boundaries so interior code can rely on the
  parsed type.
- Use a narrowly private infallible constructor only after enclosing machinery has
  already established the invariant.
- Do not use a type alias when possession of the type is supposed to prove a fact.
- Do not collapse semantically distinct stages merely because their underlying data
  has the same Rust representation.

## Make Relationships True by Construction

**Keep one fact; derive the next.** Prefer fewer independent inputs over validation
that makes them agree. For example, accept an identity and derive its storage path
rather than accepting an identity/path pair and checking their correspondence.
State the assumptions under which that derivation is valid.

Retaining a derived value can be useful for efficiency or resource cleanup. The
concern is treating it as an independently changeable truth. The goal is less state
and reconciliation, not necessarily more types.

A parsed type preserves an established fact under its stated assumptions. It does
not prove continuing filesystem existence, remote availability, or other changing
external conditions. Keep fallible interactions explicit rather than treating a
validated value as a guarantee that the world has not changed.

## Document Consequential Contracts

Use rustdoc to explain caller-relevant guarantees, obligations, effects, and
failure behavior that the signature does not reveal. This applies to meaningful
internal interfaces as well as public ones.

In particular, explain what may already have happened when an operation returns
`Err`, which resources it owns or releases, whether retrying is safe, and what
success does and does not establish. A `Result` alone promises neither rollback
nor absence of effects on failure.

Local comments explain non-obvious implementation rationale. Avoid narrating the
signature or imposing a comment quota; document what a reader needs to use or
maintain the code correctly.

## Put Constructors with Their Semantic Owner

When a helper primarily constructs or transforms values into one type, consider a
private associated constructor on that type. Prefer call sites that expose the
destination type:

```rust
source_operation().map_err(|source| {
    StoreError::from_io("read store root", &root, source)
})?;

return Err(StoreError::corruption(&root, reason));
```

Avoid ambiguous module-level names such as `to_error`, `io_error`, or `corrupt`
when the type namespace would clarify ownership. Keep the helper free when no type
is its natural owner or associated placement would imply a false abstraction.

Use `From` or `Into` only for context-free, canonical conversions. If conversion
requires an operation, path, source location, domain identity, or other call-site
context, use an explicit constructor and preserve that information. Do not gain
brevity by weakening diagnostics.

First ask whether a conversion is needed. Use `?` when propagation preserves the
appropriate contract. Transform an error when the receiving layer adds meaningful
context, translates abstraction levels, or intentionally limits exposed detail—not
merely to rename the same failure. An associated constructor clarifies ownership
of a useful transformation; it does not justify a transformation at every layer.

Preserve consequential partial success. If a resource was created before a later
step failed, retain the identity or other information callers need to understand
and handle that outcome. Do not erase it behind a generic error or imply that
nothing happened.

## Prefer Direct Functions to Manufactured Indirection

Prefer an ordinary function with explicit inputs over a factory returning a
callback when the extra construction stage adds no meaningful lifetime, ownership,
or configuration contract.

This does not prohibit `new`, builders, closures, or associated constructors. A
value that owns resources may genuinely need a construction and release lifecycle;
a helper that merely captures arguments may not need its own abstraction. Preserve
real dependency seams without introducing indirection solely for hypothetical
substitution or test instrumentation.

## Keep Data Shapes Readable

Group fields because they form a meaningful concept or preserve an invariant, not
merely because they recur together. A reader should not have to reconstruct an
ordinary record through a chain of wrappers created only to deduplicate fields.

Prefer directly readable structs or explicit composition of meaningful values.
Keep newtypes that establish semantic distinctions or protect invariants: flattening
those away would lose facts rather than improve legibility. This is not a mandate
to remove nesting or rewrite existing types wholesale.

## Name Persistent Schema Tokens

Names embedded in a filesystem format, wire format, protocol, or other persistent
contract are semantic tokens rather than incidental strings. Give such a value a
narrowly scoped constant when naming it makes production code reveal the contract
or prevents repeated spellings:

```rust
const STORE_LOCK_FILE_NAME: &str = ".lock";
```

Keep visibility as narrow as its consumers allow. Do not expose internal schema
constants as public API merely so integration tests can import them, and do not
build a schema registry without concrete pressure.

An independent integration test may intentionally spell the literal value when it
is verifying the external representation. Importing the production constant into
that assertion can make a contract test tautological.

## Classify One Operation in One Place

When one operation's outcomes are divided between a `match` and a following
predicate check, consider one exhaustive match with guards—especially when the
successful value is not needed afterward:

```rust
match fs::symlink_metadata(&lock_path) {
    Ok(metadata) if metadata.file_type().is_file() => {}
    Ok(_) => return Err(StoreError::corruption(&lock_path, wrong_type_reason)),
    Err(source) if source.kind() == io::ErrorKind::NotFound => {
        return Err(StoreError::corruption(&lock_path, missing_reason));
    }
    Err(source) => {
        return Err(StoreError::from_io("inspect store lock", &lock_path, source));
    }
}
```

Patterns classify structural shape; guards classify computed predicates. Arrange
arms so the meaningful outcome partition is visible together, and keep distinct
failure transformations beside the conditions that produce them.

Do not combine control flow mechanically. Retain separate `match` and `if` stages
when later code needs the successful binding, when the checks establish genuinely
sequential facts, or when a guarded match obscures rather than clarifies the
operation.

## Do Not Hide Simple Fallible Loops

Iterator adapters do not move per-item work outside iteration. Do not replace a
clear loop with a helper returning `Result<Option<T>, E>`, `transpose`, and
`collect` merely to remove conditionals from the loop body. That shape models three
outcomes—accepted, ignored, and failed—and can obscure them behind type
manipulation without reducing work or allocation.

Prefer an explicit loop when each item must be read fallibly, classified, possibly
ignored, and conditionally accumulated. Extract a classifier only when its result
is a meaningful independent boundary, is reused, or makes the caller materially
clearer. Name and document all outcomes honestly; a function returning
`Result<Option<T>, E>` does not return only success or failure.

## Review Questions

For a Rust-facing change, ask:

- What fact was established, and does the result type preserve it?
- Could a derived value eliminate an independent input or consistency check?
- Are environmental assumptions being mistaken for lasting guarantees?
- Are consequential effects, partial failure, and ownership documented?
- Does a constructor or transformer have an obvious semantic owner?
- Does an error conversion add meaning, or would propagation preserve the contract?
- Would a generic conversion discard context needed by the caller?
- Does staged construction establish a real lifetime or merely capture arguments?
- Does grouping data express a concept or just avoid repeating fields?
- Is a hardcoded value actually part of a persistent schema?
- Are the outcomes of one operation needlessly scattered across control flow?
- Is an impossible case being reintroduced after the type system already excluded
  it?
- Is the proposed abstraction justified by current consumers?

Validate code changes with the repository's formatter, warnings-denied lints,
tests, and any canonical-source regeneration checks. For performance-sensitive
source-shape claims, inspect optimized output or benchmark rather than inferring
machine behavior from Rust syntax alone.
