---
name: wayfind
description: Chart or revisit a multi-session plan in tk when open questions shape what to do next.
disable-model-invocation: true
---

Read and apply [grilling](../grilling/SKILL.md) and [domain-modeling](../domain-modeling/SKILL.md) on how to reach the destination. Follow the questions whose answers could change the plan.

## Anchor on the map epic

- **Given a ticket `<id>`**: Run `tk show <id>` (and `tk journal tail <id>` when deeper recent context helps) to load the current map, children, and recent notes, then pick up the frontier.
- **No `<id>` yet**: Use Round 1 to settle a 1–2 sentence **Destination**, confirm creating the map epic (`tk create "<title>" -t epic`), and anchor on `<id>` immediately. Follow workspace ticket conventions (such as tags or authoring rules) when workspace instructions define them.

## Keep the map as current truth

The epic body (`<id>.md`) holds **current truth only**, never a chronological transcript. Overwrite reversed decisions in place; history belongs in the journal. Because `tk show <id>` renders `## Children`, `## Blockers`, and `## Linked` automatically from frontmatter, keep `<id>.md` to a lightweight default skeleton—omitting empty sections and adding problem-specific sections (such as a diagram) only when they clarify the plan:

```markdown
# <Title>

<1–2 sentence Destination: what becomes true when we arrive.>

## Decisions

- <Current settled choices shaping the plan.>

## Open & Held

- <Unresolved questions, external asks, and candidate workstreams held on the map.>

## Out of scope

- <Work explicitly ruled beyond this destination.>
```

## Cadence

1. After each answered round, record the settled questions, answers, and rationale worth carrying across sessions with `tk journal append <id> --stdin`.
2. Ask **“Given that answer, what changes on the map?”**
3. Refresh `<id>.md` with `tk edit --stdin <id>` (preserving its YAML frontmatter) at natural checkpoints—when graduating a child ticket, after a major pivot, or before pausing or ending the session—rather than rewriting the file on every turn.

## Graduating child tickets

When work takes shape, ask **“Do we make a ticket for this or hold?”** Consider its size and what else belongs with it.

- **Hold by default**: Keep nascent tasks under `## Open & Held` until their shape and boundaries settle. Never file child tickets for individual `grilling` questions—answer decisions in conversation and record them on the map.
- **Graduate when session-sized**: Create a child ticket (`tk create ... --parent <id>`, adding `tk dep` edges where order matters) only for a **probe** whose outcome could reshape the map (a prototype, spike, or deep investigation) or a **settled slice** ready to execute in its own session.
- **Fold findings back**: When a completed child ticket changes what you know, update `<id>.md` to reflect the new state of the map.
