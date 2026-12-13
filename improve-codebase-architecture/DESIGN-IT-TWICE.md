# Design It Twice

When the operator chooses a deepening candidate and wants alternative
interfaces, use this parallel design pattern. Based on "Design It Twice"
(Ousterhout): the first plausible interface is unlikely to expose every
trade-off.

Use the vocabulary in
[`codebase-design`](../codebase-design/SKILL.md): **module**, **interface**,
**seam**, **adapter**, **leverage**, and **locality**.

## Process

### 1. Frame the problem space

Before spawning design agents, explain:

- constraints every proposed interface must satisfy;
- dependencies and their categories from
  [`DEEPENING.md`](../codebase-design/DEEPENING.md); and
- a rough code sketch that grounds the constraints without proposing an
  interface.

Show this to the operator, then proceed while they read.

### 2. Produce distinct designs

Spawn at least three subagents in parallel when delegation is available. Each
receives the same technical facts and a different design constraint:

- minimize the interface to one to three entry points;
- maximize flexibility across known use cases; and
- optimize for the most common caller.

Add a ports-and-adapters constraint when a real cross-process or external-system
seam makes it relevant. Do not create an adapter contract solely for testing.

Give each agent a self-contained brief: current paths, coupling, dependency
categories, what sits behind the seam, the codebase-design vocabulary, and any
project `GLOSSARY.md` vocabulary. Each returns:

1. Interface facts: types, operations, invariants, ordering, errors, partial
   failure, side effects, consistency, durability, and relevant performance.
2. A caller example.
3. What the implementation hides.
4. Dependency and adapter strategy.
5. Trade-offs in leverage, locality, and seam placement.

### 3. Present and compare

Present the designs sequentially, then compare them by depth, locality, seam
placement, and caller obligations. Recommend the strongest design and explain
why. Propose a hybrid when it preserves the best interface facts without
combining incompatible contracts.
