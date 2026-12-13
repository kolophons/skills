# Optional workflow interpretation

Metrics are the required product. Use this guidance when the operator also wants
explanation, causal analysis or improvement hypotheses. Do not delay useful
measurements until there is a comprehensive story about them.

A useful analysis lets the operator disagree precisely: with an assumption, an
explanation, or a judgment about what mattered. Numerical precision does not
make those judgments objective.

## Separate observation from judgment

Distinguish:

- **Observation:** what the record establishes, with a useful reference.
- **Assumption:** an unestablished premise needed for the interpretation.
- **Interpretation:** why an event mattered or what plausibly caused it.
- **Hypothesis:** what a different approach might improve, and how to find out.

A long interval followed by a plausible story is not sufficient causal evidence.
Distinguish what participants could know then from what became known later.
Original participants are useful sources, not independent confirmation of their
own claims; describe the actual basis of verification.

## Judge both conduct and the contract

Ask two separate questions:

1. **Within the contract:** what did the actual authority permit or require?
   Did participants use their available discretion, or mistake their own
   interpretation for a restriction? Was outside authority genuinely missing?
2. **About the contract:** did those rules fit the assets, threat model,
   reversibility and operator priorities? Could a simpler arrangement have
   delivered the needed confidence at lower cost?

An escalation can be required by a rule without making that rule worthwhile.
Conversely, a costly check that caught a consequential error may have paid for
itself. Neither more safeguards nor fewer interruptions is inherently better.

For example, SSH identity checks in a controlled disposable VM test should be
assessed against the relevant risk: contacting the wrong workload, a hostile
network, or something else. Establishing ownership of a local endpoint and
pinning its first key might suffice under one set of assumptions and not another.
Do not infer that elaborate verification was necessary merely because the
harness required it—or recommend accepting arbitrary keys in every environment.

Ask what each control was intended to buy, what it demonstrably bought, and what
a cheaper alternative would give up. An imagined worst case is not an observed
incident; absence of an incident does not prove a control was useless. Honesty
about uncertainty is essential. Maximal certainty is not always required.

## Account for value, not just activity

A human review conversation can produce understanding, better intent, a corrected
risk model or durable explanation. Those can be part of the desired outcome,
not overhead to subtract. Unwanted interruptions, repeated explanations and
intentional learning are different uses of operator involvement.

Likewise, fewer agent responses may mean efficiency or superficial work; fewer
findings may mean better implementation or worse review. Counts describe the
process. They do not by themselves grade its participants.

Offer a few concrete improvement hypotheses with guardrails. For example:

- Reduce avoidable operator unblocks while preserving necessary release decisions
  and honest reporting of genuine blockers.
- Reduce harness-format failures while preserving the workload/effect boundaries
  justified by the actual environment.
- Improve review comprehension with less unnecessary navigation, rather than
  simply trying to suppress questions.

State the expected benefit, relevant trade-off and observable way to assess each
proposal. Comparing future runs requires compatible boundaries and definitions,
plus attention to task difficulty, model choices and changed objectives. One
case rarely establishes a general causal effect. Avoid a single efficiency score
whose apparent improvement could come from weaker acceptance or hidden work.

## Preserve the outcome's meaning

Distinguish source acceptance, human acceptance, merge, deployment and ticket
closure where relevant. Preserve qualifications such as writer-attested tests
versus independently observed execution. Inspecting retained evidence, observing
a run and independently repeating it are different checks; none is a universal
prerequisite to acceptance.

A legitimate blocked outcome is not made into failure for the sake of a score.
Merge does not erase unresolved limits. If a central conclusion depends on
unavailable evidence, narrow or withhold it rather than turning uncertainty into
an unsupported verdict.

The operator's response can challenge the analysis without changing measured
facts. Preserve material disagreement as subsequent interpretation when recording
it; do not silently rewrite the original judgment as consensus. Keep review of
this report outside the source run's costs.
