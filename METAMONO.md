# Metamono

Metamono is a way to work across repositories from one place. Keep the
habits you want to bring to a project in the workshop. Put the instructions
a collaborator needs to work on the project in the project itself.

## What goes where

| Place | Purpose |
| --- | --- |
| `skills/` or `.agents/skills/shared/` | Portable practices, including this collection |
| `.agents/skills/` | Procedures specific to the workshop |
| `.tickets/` | A shared Markdown ticket store, optionally on its own Git branch |
| `repos/` | Reference checkouts |
| `workspaces/<ticket-id>/` | Working copies and evidence for one undertaking |
| `words/` | Small commands that compose local operations |

A ticket is a reminder that something deserves attention. It can stay a
question. When the scope is settled, mark it `triage/ready`. A `repo/name`
tag identifies a checkout the work will need. The workshop maps those
names to repositories and chooses how to prepare worktrees.

## A typical session

Interview the person about the outcome. Write the current understanding
in the ticket. Keep the discussion that led there in its journal. Pick up
a ready ticket, prepare an isolated checkout, make the change and record
what you verified at which revision. Move it to `in_review` for acceptance.

The ticket body answers “where are we now?” The journal lets you recover
why a choice was made without carrying every prior conversation into
each session.

## Dependencies

Most skills work without a ticket store. [Wayfind](wayfind/SKILL.md)
uses the `tk` CLI. [Upstream ticket](https://github.com/wedow/ticket)
provides the basic Markdown graph. The
[journals-and-plugins branch](https://github.com/kolophons/ticket/tree/journals-and-plugins)
of [my fork](https://github.com/kolophons/ticket) adds journals, bounded
display, editing from stdin, session tags and a review state. The fork's
commands use Bash, Ruby and jq. Use `tk help` to check plugin discovery.
Workshop-specific commands for search, pickup and session identity live
with their workshop.

Keep the interfaces small. A word can print a workspace path and let the
caller decide whether to open a shell, an editor or a fresh agent there.
