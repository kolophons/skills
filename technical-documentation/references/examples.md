# Annotated documentation examples

These excerpts are adapted from three operator-approved infrastructure documents:
a deployment guide, a namespace README and a small stack README. Project-specific
names and links are omitted where they are not needed to illustrate the writing.

They are examples of exposition, not instructions for your system. Establish the
actual architecture, authority and operating behavior before writing equivalent
claims. Do not copy their headings, deployment order or commands by default.

## 1. Operating guide: decisions and consequences

**Job:** help an operator take a reviewed specification into service and respond
when deployment cannot proceed as expected.

### Connect the mechanics to their purpose

> Each target is planned after its predecessor finishes. This matters because
> consumers use their producers' actual deployed outputs—not predictions about
> what those producers might create.
>
> Dev precedes Prod for another reason: related infrastructure changes encounter
> development first. A failed or partially completed Dev Apply stops progression
> before Prod. Even when Apply succeeds, problems observed in Dev can be a reason
> to withhold production approval and correct Prod's specification.

**Why this works:** the sequence is not just listed. The reader learns two
reasons for it: data dependencies and operational feedback. The second reason
came from the designer; ordering in YAML alone would not establish it.

The full guide also explains that Dev changes more frequently, so placing it
earlier reduces its wait. It does not turn that rationale into a guarantee that
a successful Dev deployment proves production safety.

### Explain the failure before prescribing recovery

> If the specification remains appropriate, the failure may concern execution
> rather than the intended infrastructure. For example, the deployment identity
> may lack permission for an operation, or an external service may have failed
> temporarily.
>
> Once the cause is addressed, restart the affected stage. This produces a new
> plan against the infrastructure left by the previous attempt, including any
> partial changes. Any remaining changes go through saved-plan approval again.
>
> Restart the stage, not merely the Apply job: restarting Apply reuses the old
> plan. The stage restart still uses the run's original source revision;
> correcting the specification requires a new run.

**Why this works:** "request a fresh plan" would leave the reader translating an
abstraction into an action. The concrete instruction explains which action to
take and why it differs from two tempting alternatives. The full guide links to
the identity specification and authorized operator workflow for permission fixes.

### Keep intended practice distinct from a technical limitation

> Operate one deployment run at a time. Let the active run complete before
> starting another, or deliberately stop it if it must be superseded.
>
> The pipeline locks individual targets, not the entire deployment. This keeps
> the implementation simpler but leaves operators responsible for sequencing runs.

**Why this works:** merely documenting that runs can interleave would teach a
capability while omitting the intended practice. The guide neither endorses the
limitation nor invents a whole-run lock or automatic newest-revision guarantee.

The document begins with the real pipeline link and ends with a short source
reading order. Artifact internals do not precede the operating explanation merely
because those details are available in code.

## 2. Namespace README: a mental map and routes onward

**Job:** orient a contributor to an infrastructure model, its significant units
and relationships, and the paths for changing and deploying it.

### Establish the organizing idea

> This directory has two responsibilities: describe the platform's infrastructure
> as a reviewable specification, and provide the workflows that bring deployed
> infrastructure into agreement with that specification.
>
> The spec describes more than individual resources. It records how infrastructure
> is grouped, which parts own which resources, and the relationships that constrain
> how those parts can change. Those boundaries help us decide where a change
> belongs and what else it might affect.

**Why this works:** the opening supplies a reason to read the rest. It is not a
file catalogue. The following sections introduce the tools, meaningful groupings
and interfaces needed to navigate the source.

### Pair the concept with an instance

> Stacks need information from one another without taking over each other's
> resources. A producer publishes outputs; consumers declare which outputs
> they need.
>
> For example, Common owns the shared container registry. Dev consumes Common's
> registry output to configure access for its own infrastructure:
>
> Common's registry → published output → Dev's input → Dev's access grants

**Why this works:** the first paragraph defines a relationship; the example makes
its meaning concrete. Links to the actual producer and consumer declarations
supply the precise implementation without reproducing it in the README.

The README then offers a source-reading order and a purpose-labelled documentation
index: learn the tooling, change the spec, work locally, deploy, understand a
subsystem, or troubleshoot. Returning readers can navigate without rereading the
introduction. General workflow instructions remain in their owning guides.

**What not to copy:** these infrastructure groupings are not a universal README
outline. A library, service or protocol may need a different mental map and routes.

## 3. Small stack README: keep the local reason

**Job:** explain why one access-management stack exists, how its inputs become
useful access, and where a maintainer starts operating or reading it.

### State the missing relationship

> An Azure identity is not sufficient to read an Azure DevOps repository. Azure
> DevOps must recognize the principal and authorize access to the project and
> repository.
>
> This stack supplies those bindings for the Dev and Prod Flux identities.
> Managing them requires Azure DevOps administrative authority, so this is
> operator work rather than part of ordinary workload deployment.

**Why this works:** the reader learns the problem that makes the stack necessary.
The explanation does not catalogue everything owned by the workload stacks or
repeat the platform's entire permissions model.

### Use an inventory after establishing its meaning

> For each principal, this stack configures:
>
> - An organization entitlement: registers the existing principal with Azure DevOps.
> - Project Readers membership: provides project visibility.
> - Repository Read permission: explicitly authorizes repository access.
>
> For example, replacing Dev's Flux identity produces a new principal ID. This
> stack must then be applied against that output to authorize the replacement.
> The workload Apply alone does not update these Azure DevOps bindings.

**Why this works:** the three related items explain how the earlier problem is
addressed. The replacement example demonstrates the input dependency and its
operational consequence together.

The final version retains the exact stack-scoped operating entry point, two
one-line source descriptions and links to the producers. It removes general
plan/review/apply advice, repeated ownership exposition and generated-file
editing instructions already covered elsewhere.

**What the compression teaches:** local completeness is not the same as
self-containment. Preserve the explanation this unit owes its reader; provide
routes to shared knowledge rather than repeating it. This is not a general ban
on discussing ownership—ownership was central to the namespace README's job.
