---
name: codebase-design
description: Shared vocabulary for concrete module and interface design. Use for questions about interface shape, seam placement, dependency placement, testability, or an architecture refactor already under discussion. For whole-codebase candidate discovery, tell the user to run /improve-codebase-architecture.
---

# Codebase Design

Design **deep modules**: a lot of behaviour behind a small interface, placed at
a clean seam, testable through that interface. The aim is leverage for callers,
locality for maintainers, and testability for everyone.

Use the prescribed terms consistently in design work. Do not interrupt the
operator merely to correct terminology. Ask for clarification only when an
ambiguous word could select materially different concepts or designs.

## Glossary

Use these terms exactly: don't substitute "component," "service," "API," or "boundary." Consistent language is the whole point.

**Module**: anything with one interface and an implementation. Deliberately
scale-agnostic: a function, class, package, or tier-spanning slice. Materially
different contracts for different caller roles indicate nested or distinct
modules. _Avoid_: unit, component, service.

**Interface**: every fact callers must know to use the module correctly: type
shape, invariants, ordering, errors, partial-failure behaviour, configuration,
consequential side effects, consistency or durability guarantees, and
performance characteristics callers must design around. Observable behaviour
is not automatically a promised interface fact. _Avoid_: API, signature (too
narrow; they refer only to the type-level surface).

**Implementation**: what's inside a module, its body of code. Distinct from **Adapter**: a thing can be a small adapter with a large implementation (a Postgres repo) or a large adapter with a small implementation (an in-memory fake). Reach for "adapter" when the seam is the topic; "implementation" otherwise.

**Depth**: leverage at the interface, not a ratio involving lines of code. A
module is **deep** when a small interface hides substantial behaviour and
coordination, **shallow** when callers must understand nearly as much as the
implementation.

**Seam** _(Michael Feathers)_: where behaviour is referred to rather than
defined; the location at which a module's interface lives. A seam may be
internal or non-public when it remains a real semantic surface. Where to put a
seam is a design decision distinct from what goes behind it. _Avoid_: boundary
(overloaded with DDD's bounded context).

**Adapter**: a concrete, substitutable implementation that occupies a seam. It
describes a role, not arbitrary implementation code.

**Leverage**: reduced caller knowledge and coordination. One implementation
paying back across N call sites and M tests is evidence of leverage, not a
score.

**Locality**: change, bugs, knowledge, and verification concentrate in the
smallest coherent module rather than spreading across callers. For sufficiently
small behaviour, that module may be one file.

## Deep vs shallow

**Deep module** = small interface + lots of implementation:

```
┌─────────────────────┐
│   Small Interface   │  ← Few methods, simple params
├─────────────────────┤
│                     │
│  Deep Implementation│  ← Complex logic hidden
│                     │
└─────────────────────┘
```

**Shallow module** = large interface + little implementation (avoid):

```
┌─────────────────────────────────┐
│       Large Interface           │  ← Many methods, complex params
├─────────────────────────────────┤
│  Thin Implementation            │  ← Just passes through
└─────────────────────────────────┘
```

When designing an interface, ask:

- Can I reduce the number of methods?
- Can I simplify the parameters?
- Can I hide more complexity inside?

## Principles

- **Purpose.** Deep modules concentrate human design judgment in a small
  interface and multiply it across callers, tests, and evolving
  implementations.
- **Depth is a property of the interface, not the implementation.** A deep
  module may contain internal seams as well as its external seam. Internal does
  not mean unreal, and public does not automatically mean promised.
- **The deletion test.** Imagine deleting the module. If complexity vanishes, it was a pass-through. If complexity reappears across N callers, it was earning its keep.
- **The interface is the durable test surface.** Every durable test should be
  attributable to a named seam and behavioural obligation. Tests tied only to
  implementation machinery are disposable development probes. Do not expose
  production machinery or create a seam solely for tests.
- **One adapter is presumptively suspect, not categorically invalid.** A
  single-adapter seam needs independently real variation such as platform,
  process, ownership, or external-system separation. Test convenience alone is
  not enough.

## Designing for testability

Good interfaces make testing natural:

1. **Accept dependencies, don't create them.**

   ```typescript
   // Testable
   function processOrder(order, paymentGateway) {}

   // Hard to test
   function processOrder(order) {
     const gateway = new StripeGateway();
   }
   ```

2. **Make consequential side effects part of the interface.**

   ```typescript
   // Explicit result
   function calculateDiscount(cart): Discount {}

   // Hidden mutation
   function applyDiscount(cart): void {
     cart.total -= discount;
   }
   ```

3. **Small surface area.** Fewer methods = fewer tests needed. Fewer params = simpler test setup.

## Relationships

- A **Module** has exactly one **Interface**. Different caller-role contracts
  indicate nested or distinct modules.
- **Depth** is a property of a **Module**, measured against its **Interface**.
- A **Seam** is where a **Module**'s **Interface** lives.
- An **Adapter** sits at a **Seam** and satisfies the **Interface**.
- **Depth** produces **Leverage** for callers and **Locality** for maintainers.

## Rejected framings

- **Depth as ratio of implementation-lines to interface-lines** (Ousterhout): rewards padding the implementation. We use depth-as-leverage instead.
- **"Interface" as the TypeScript `interface` keyword or a class's public methods**: too narrow: interface here includes every fact a caller must know.
- **"Boundary"**: overloaded with DDD's bounded context. Say **seam** or **interface**.

## Going deeper

- **Deepening a cluster given its dependencies**, see [DEEPENING.md](DEEPENING.md): dependency categories, seam discipline, and replace-don't-layer testing.
