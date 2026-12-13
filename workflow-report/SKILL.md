---
name: workflow-report
description: Extract post-hoc execution metrics and optional narrative retrospectives from workflow transcripts.
disable-model-invocation: true
---

# Workflow reporting

Collect consistent numbers about a workflow so the operator can compare runs,
chart them and investigate their statistics. **The metrics are the primary
product. Narrative explanation and interpretation are optional.** Do not replace
the measurements with an essay about the process.

This workflow consumes execution records. It does not resume the source work,
change its acceptance criteria, or authorize recommendations. Invoke it when
requested, not automatically for every ticket.

## Required deliverable

Produce `reports/<subject>-post-hoc.metrics.json`, unless the project specifies
another location. Start from [metrics.template.json](metrics.template.json) and
follow [the measurement contract and method](method.md).

Keep the standard field names, structure and units consistent across reports.
Collect every supported metric in the contract, not just the numbers that seem
interesting for this run. Leave unavailable measurements explicitly `null` with
an explanation; do not invent values, substitute zero or silently drop fields.

A short handoff identifies the artifact, outcome and important coverage limits.
An accompanying `reports/<subject>-post-hoc.md` is optional. If analysis is
requested, use [the interpretation guidance](analysis.md); its conclusions are
not a prerequisite for delivering the metrics.

## Frame the collection

Establish these from the request and available records:

- **Subject:** the ticket, run or cohort, its intended outcome and relevant goals.
- **Boundaries:** actual start and cutoff events, with dates/timezone. For an
  end-to-end report, include human review and subsequent repair, not just the
  automated handoff. Label an earlier cutoff as partial. Blocked and abandoned
  runs are legitimate subjects too.
- **Participants and sources:** roles, session/conversation IDs, relevant
  branches, source revisions, tickets, PRs and evidence locations. The requester
  should supply known anchors rather than make the investigator rediscover them.
- **Authority and delivery:** permitted reads, destination, publication authority
  and return channel. Follow the project's system-of-record rules.

Do not turn this into a questionnaire when the answers are already available.
Ask only when an unresolved choice would materially change the collection.

## Collect and validate

Use one investigator, with bounded research helpers when useful. There is no
required agent hierarchy or review budget. Give helpers specific slices and have
them return findings to the investigator, not a stream of operator updates.
Separate contexts do not prevent conflicting filesystem writes.

1. Inspect metadata and establish coverage before reading narrative in depth.
2. Verify the recording format's semantics and normalize into the standard
   metrics. Include attributable work on abandoned branches; deduplicate copies.
3. Reconcile role, phase and overall totals. Inspect only the context needed to
   establish attribution, outcome, and grouped review/intervention counts.
4. Check the JSON structure, units, arithmetic, boundaries and source references.
   Account for every standard field with a supported value or an explicit gap.
5. Deliver the metrics. Add causal analysis or improvement hypotheses if wanted.

Scale the collection machinery, not the consistency of its output. A small job
may need only a simple extraction and arithmetic check; it still gets the same
metrics contract. Missing records warrant explicit limits, not automatically
instrumentation, a replay or an authority escalation. Scratch extraction scripts
are appropriate; a reusable reporting tool is a separate change.

Keep raw records and working data private, outside Git. Publish only sanitized
metrics, references and any requested report. Return results through the agreed
channel; for companion delegation, use the companion tool rather than leaving
results only in the worker's final pane response. Do not silently merge, deploy,
close the source ticket or implement recommendations.
