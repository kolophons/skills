---
name: tdd
description: Test-driven development via vertical red-green-refactor slices at approved seams.
disable-model-invocation: true
---

# Test-Driven Development

TDD is an explicit, provisional red → green implementation modality. Use it
only when the operator selects TDD or test-first work. Ordinary implementation,
testing, platform, or infrastructure work does not activate it, and a request
merely to add tests is not sufficient.

This skill makes the loop produce tests worth keeping: what a good test is,
where tests go, the anti-patterns, and the rules of the loop. Every section
applies during each cycle.

When exploring the codebase, read `GLOSSARY.md` (if it exists) so test names and interface vocabulary match the project's domain language, and respect ADRs in the area you're touching.

## What a good test is

A durable TDD test is an executable behavioural obligation of a stable semantic
seam, not merely a test written before implementation. It verifies behaviour
through that seam rather than implementation machinery. A semantic seam need
not be public in the language-level sense.

A good test reads like a specification: "user can checkout with valid cart"
names a capability and survives implementation refactors because it does not
depend on internal structure.

See [tests.md](tests.md) for examples and [mocking.md](mocking.md) for mocking guidelines.

## Approved seams: where durable tests go

A **seam** is where behaviour is referred to rather than defined. Durable tests
observe a named seam through its interface. Tests tied only to implementation
machinery are disposable development probes, not lasting obligations.

**Test only at approved seams.** Before writing durable tests, find evidence
that the seam was approved in the current discussion or a durable artifact such
as the ticket. Do not reopen an approved seam during every PR or red-green
cycle. If no approved seam exists, ask the operator rather than inventing one.

If implementation reveals that the interface must change or a new seam is
required, return that design decision to the operator. Do not expand a
production interface or introduce a production adapter solely to provide test
instrumentation.

When interface shape or seam placement is unresolved, consult
[`codebase-design`](../codebase-design/SKILL.md) for the shared module, interface, depth, seam, adapter,
leverage, and locality vocabulary. TDD consumes an approved design; it does not
invent seams or ticket graphs.

## Coverage planning

Before implementation, list all known behavioural scenarios for the requested
change, including failure cases, interactions, and existing behaviour that must
remain intact. Map the requirements to planned tests at approved seams or to
explicit integration evidence. Keep this inventory visible and update it as
new cases emerge; it is a coverage plan, not a commitment to test internals.

Follow the distinction in Kent Beck's [Canon TDD](https://newsletter.kentbeck.com/p/canon-tdd):
plan the scenarios up front, then turn exactly one into a concrete runnable test.
Do not pre-populate the executable suite with failing stubs or write every test's
setup and assertions in advance. Select the next case from the inventory as each
cycle finishes.

Before declaring completion, reconcile every planned obligation with a passing
behaviour test, recorded integration evidence, or an explicit disposition within
the authorized scope. Deferred or unverified required behaviour remains an open
acceptance item; a green implemented suite alone does not establish completion.

## Anti-patterns

- **Implementation-coupled**: mocks internal collaborators, tests machinery
  beneath the approved seam, or verifies through an unrelated side channel.
  The tell: the test breaks when implementation changes but the behavioural
  obligation has not.
- **Tautological**: the assertion recomputes the expected value the way the code does (`expect(add(a, b)).toBe(a + b)`, a snapshot derived by hand the same way, a constant asserted equal to itself), so it passes by construction and can never disagree with the code. Expected values must come from an independent source of truth: a known-good literal, a worked example, the spec.
- **Horizontal slicing**: converting the whole scenario inventory into concrete
  tests before implementing the first case. This commits to test structure before
  earlier cycles can inform it. Plan coverage up front, but work through it in
  **vertical slices**: one runnable test → minimal implementation → repeat.

## Rules of the loop

- **Red before green.** Turn the selected scenario into a meaningful failing test
  first, then write only enough code to pass it. Planning future tests does not
  justify implementing their behaviour early.
- **One slice at a time.** Select one behavioural obligation from the coverage
  inventory, write one failing test, and make its minimal implementation pass
  alongside all previously passing tests.
- **No speculative behaviour.** Implement only the current obligation; let the
  next red test justify the next behaviour.
- **Refactor after the loop.** Perform holistic refactoring during the
  subsequent review stage while approved seam tests remain green. The final
  relationship between TDD and language-specific style review is deliberately
  unresolved.
