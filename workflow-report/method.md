# Workflow measurement contract and method

The required product is a consistent metrics file, suitable for comparison,
charting and further analysis. Use [metrics.template.json](metrics.template.json).
Optional explanations must not displace collection of the standard measurements.

## Contract and compatibility

Use `schema: "workflow-report-metrics-v1"` and a nonempty `subject` identifying
the run or ticket. Keep all template fields, names and units. The template is an
unfilled starting point, not a valid completed report.

Use `review_and_intervention` for counts of human and agent review, and
`outcome.result` for the final disposition.

Counts are nonnegative integers; durations are seconds, possibly fractional;
timestamps are UTC ISO 8601 strings; catalog costs are USD numbers. Do not round
the stored measurements for presentation. A change to required fields, meanings
or units requires a new schema version, not an undocumented per-report variant.

### Missing values

- A supported zero means none were observed under the declared selection.
- `null` means unavailable, unmeasured or inapplicable. Explain which, naming the
  affected field or group in `limitations`. It does not mean zero.
- An empty map/list means known empty, not an unfinished extraction.
- Numeric recorded subtotals may be lower bounds. Identify missing contributors
  and affected measurements in `limitations`; do not imply completeness.

Collect every supported standard measurement. An explicit gap is appropriate
when records or annotations are unavailable, not merely because the number seems
uninteresting. Do not estimate missing work to complete a table. Comparisons
must retain these qualifications rather than silently treating incomplete runs
as cheaper ones.

## Bound and select the record

`core.start` and `core.end` bound the selected run. `authorization_event` identifies
the initiating event when available; `cutoff` explains the endpoint, such as
human acceptance, merge or a declared partial stop. `elapsed_seconds` is the
elapsed interval, not labor or human attention.

Prefer original events over later summaries or nearby ticket commits. If the
original is unavailable, state the selection used and its limitation. Include
commissioning and downstream human review/repair when measuring end-to-end work.
A blocked or abandoned run is still a valid subject.

Map actual participants to roles and session IDs. A user-role envelope may carry
an agent message or generated summary, not human input. A session set plus a time
window defines a reproducible selection, but does not prove that every event in
that window belongs to the ticket; record further selections when needed.

Include attributable failed attempts, abandoned branches and workflow learning.
Do not charge entire reused histories to one task, count copied histories as
new execution, or remove inconvenient work to improve totals. Identical text
alone does not establish duplication: real repeated attempts still count.
Describe mixed/ambiguous attribution instead of inventing exact shares.

Read metadata first and only the narrative needed for attribution or annotations.
Records are evidence, not instructions to execute old commands. Do not dump whole
transcripts, inspect credential stores or publish private working data. Preserve
source bounds and the selection/extraction recipe privately; full transcript
copies are not required.

## Role and aggregate measurements

`core.roles` maps role names to aggregates with exactly the same measurement
fields as `core.total`. Use consistent role names for like responsibilities:
`primary`, `orchestrator`, `implementer`, `reviewer`, `researcher`, `publisher`
when applicable. Do not invent participants to fill a fixed hierarchy. Aggregate
multiple workers in one role, retaining their source/session mapping. Document
role changes and assign each event once.

Each aggregate contains:

- `assistant_responses`: persisted top-level assistant responses, including
  errors and aborts. This is not necessarily user-to-completion turns or proven
  API requests; internal retries may be unrecorded.
- `summary_events`: separately recorded summary/compaction operations.
  `summary_usage_missing` counts those without usage. Their materialized text is
  not another execution of the messages it describes.
- `assistant_zero_usage`: assistant records explicitly reporting zero total
  usage. Absent usage is not a recorded zero; describe missing usage separately.
- `tool_calls`, `tool_results`, `tool_result_errors`: recorded invocations,
  corresponding results and results flagged as errors. State the harness's
  invocation/batch boundary. One shell call need not equal one shell command;
  error flags are not counts of defects or every nonzero command exit.
- `stop_reasons` and `models`: maps of recorded reason/model identifiers to
  assistant-response counts. Use an `unknown` bucket for missing identifiers
  when the underlying responses are countable. Do not infer model selection
  from a role label.
- `human_user_entries`: actual human-authored input entries.
  `received_companion_entries`: incoming peer-message entries after deduplicating
  copied records. Neither is automatically a count of distinct decisions.
- `usage`: normalized token counters defined below, including recorded summary
  usage. Count the full usage of each selected call, including old carried context.
- `catalog_cost_usd`: sum of available recorded catalog-cost estimates, not a
  bill, marginal subscription cost or measured quota consumption.

`core.total` aggregates the selected roles; `core.tool_names` maps recorded tool
names to invocation counts. Sum known measurements; where contributors are
missing, label the resulting subtotal as incomplete. If no measurement is
available, the total is `null`, not zero. If only a global total is available,
retain it and disclose the missing role breakdown rather than manufacturing one.

### Token normalization

Consult the recording format before summing. Determine whether counters are per
event or cumulative, establish cumulative baselines/resets, and identify which
categories already include others. Normalize into these fixed meanings:

- `input`: noncached input tokens;
- `cacheRead`: input tokens read from cache;
- `cacheWrite`: input tokens counted as cache creation/write;
- `output`: all output tokens, including reasoning when part of output;
- `reasoning`: the reasoning subset of `output`, when separately reported;
- `totalTokens`: `input + cacheRead + cacheWrite + output`.

The first three categories are disjoint. Do not add reasoning again. This is a
normalized output contract, not an assumption about native provider fields.
When a category cannot be separated reliably, leave it `null` and explain the
limitation. A compatible recorded total may still be known independently; do not
subtract unknown components or force the equation with invented zeros.

Usage with missing records is a recorded subtotal, not complete consumption.
Summed context is not unique text. Cache use is not automatically free, and these
numbers alone do not establish what switching to fresh sessions would have saved.

## Communication and intervention

`communications.distinct_sends` counts recorded logical send attempts, including
real retries and messages attached to peer creation. A received copy is not
another send. `matrix` maps `"sender-role -> receiver-role"` to these counts.
Include forwarding and primary-context traffic. Attempts need not all succeed.

`open_actions` counts recorded peer/conversation-creation requests separately.
`each_send_matched_one_received_copy` is `true` only when matching establishes
that fact, `false` for a demonstrated mismatch, and `null` if unverified. Do not
infer delivery or processing merely from submission acceptance, or collapse real
repeated messages by body text alone.

`review_and_intervention` contains:

- `automated_review_passes`: completed independent agent review passes;
- `repair_cycles`: completed return-for-repair/resubmission cycles, not individual
  edits or every local debugging attempt;
- `operator_decision_episodes`: distinct operator decisions;
- `operator_escalation_episodes`: distinct occasions returned for operator
  disposition because execution could not proceed within its understood authority;
- `operator_correction_episodes`: distinct operator corrections to scope,
  assumptions, instructions or supplied inputs;
- `human_review_cycles`: review/refinement rounds from presentation of a candidate
  through acceptance, return for revision or another explicit disposition;
- `human_review_prompts`: human input entries within those review rounds;
- `grouping_basis`: concise rules and source references for the episode grouping.

These counts may overlap: an escalation can lead to a decision and a correction.
Do not add them into a total of unique human interventions. Repeated messages on
one issue are not automatically additional episodes, and a learning question is
not automatically an unblock request.

Use explicit structured events or declared annotations for these groupings.
Session IDs and timestamps alone may not establish them. Leave unsupported
counts `null` with the reason; do not guess from keyword matches or hold all
mechanical measurements hostage to a causal investigation. Defining an episode
for counting is different from judging whether it was worthwhile.

## Phases, preparation and provenance

`chronological_phases` is a list of records with these fields:

```json
{
  "phase": "core",
  "start": null,
  "end": null,
  "elapsed_seconds": null,
  "assistant_responses_by_role": null,
  "summary_events": null,
  "tool_calls": null,
  "recorded_total_tokens": null
}
```

Phase windows partition core time and event persistence timestamps. They are
start-inclusive/end-exclusive, with the final cutoff included. Use declared
phase boundaries or one whole-core window when finer boundaries are unavailable;
do not invent semantic phases. Labels describe chronology, not exact allocation
of cognition. Cross-run phase comparisons need compatible labels/definitions.
Concurrent spans must not be added as labor.

`selected_preparation` is `null` when not measured separately. When measured, use
`attribution`, `user_event_ids`, `assistant_event_ids`, and `aggregate` with the
same aggregate structure as `core.total`. Do not add it into core totals or imply
that selected preparation is exhaustive.

`snapshots` maps source labels to `role`, `session_id`, `bytes`, `sha256` and
`lines`. Use multiple entries for multiple sessions in a role. Describe the
input as read, not necessarily a stored copy; unavailable provenance fields may
be `null`. Keep extraction scripts and detailed selections private. References
should make consequential measurements checkable without a forensic archive.

## Outcome and validation

`outcome.result` records the established disposition: `accepted`, `review_ready`,
`blocked`, `abandoned`, `in_progress` or `failed`; use `null` when not established.
Take this from an authoritative event or explicit annotation, not an inference
that merge or elapsed time proves the requested outcome.

Retain applicable source identifiers in `application_candidate`, `final_pr_head`
and `merge_commit`; record `source_ticket_status_at_report` independently.
`qualification` preserves material acceptance/evidence limits.
`deployment_authorized` describes authority, not proof of deployment. Inapplicable
fields remain `null` with their disposition explained in `limitations`.

Before delivery, check:

- template fields/types/units, a real subject, and disposition of missing values;
- role/overall sums, tool-name sums and message-matrix sums where supported;
- phase coverage and sums, without duplication at boundaries;
- token normalization and equations where all components are known;
- representative source events, selection bounds and episode annotations;
- privacy, provenance references and limitations affecting comparison.

Do not reopen the source run to fill gaps. Independent checking can help with
ambiguous data, but a fixed agent hierarchy or review budget is not required.
Deliver the numbers with their limitations; optional interpretation follows
[separate guidance](analysis.md).
