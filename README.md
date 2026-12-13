# Skills

A collection of ways to work with a coding agent. I keep these together for
much the same reason I keep my editor configuration in version control. When
I sit down at another machine I want to pick up where I left off.

## Try one

- [Grill me](grill-me/SKILL.md) for working out a design through an interview.
- [Fold and unfold](fold-unfold/SKILL.md) for changing the scale of a discussion.
- [Tutor](tutor/SKILL.md) for taking the time to understand a mechanism yourself.
- [Wayfind](wayfind/SKILL.md) for keeping a plan alive across sessions with `tk`.

Start by reading a skill's `SKILL.md`. The relative links are intentional.
Some skills build on others, so keep their sibling directories together.

## Use in a workshop

Run this from the root of a trusted Git checkout to use the skills with Codex.

```sh
git submodule add https://github.com/kolophons/skills.git .agents/skills/shared
```

Open a new session in that checkout. A project can keep its own skills
beside `shared/`. Other harnesses can load these directories according to
their own conventions. Some skills assume access to researcher agents or
local tools. Check those requirements before starting.

[Metamono](METAMONO.md) describes the workshop conventions and dependencies.
The collection is personal and evolves with use. See the individual
`UPSTREAM.md` and `LICENSE` files for adaptations from
[Matt Pocock's skills](https://github.com/mattpocock/skills).
