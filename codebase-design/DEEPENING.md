# Deepening

How to deepen a cluster of shallow modules safely, given its dependencies. Assumes the vocabulary in [SKILL.md](SKILL.md): **module**, **interface**, **seam**, **adapter**.

## Dependency categories

When assessing a candidate for deepening, classify its dependencies. The category determines how the deepened module is tested across its seam.

### 1. In-process

Pure computation, in-memory state, no I/O. Always deepenable: merge the modules and test through the new interface directly. No adapter needed.

### 2. Local-substitutable

Dependencies that have local test stand-ins (PGLite for Postgres, an in-memory
filesystem). Deepenable if the stand-in reflects an independently real source
of variation. The deepened module is tested with the stand-in running in the
test suite. The seam is internal; no port appears at the module's external
interface merely for tests.

### 3. Remote but owned (Ports & Adapters)

Your own processes across a network seam. Define a **port** (interface) at that
independently real seam. The deep module owns the logic; the transport is
injected as an **adapter**. Tests may use an in-memory adapter. Production uses
an HTTP, gRPC, or queue adapter.

Recommendation shape: *"Define a port at the seam, implement an HTTP adapter for production and an in-memory adapter for testing, so the logic sits in one deep module even though it's deployed across a network."*

### 4. True external (Mock)

Third-party services (Stripe, Twilio, etc.) you don't control. The deepened module takes the external dependency as an injected port; tests provide a mock adapter.

## Seam discipline

- **One adapter is suspect, not automatically invalid.** A single adapter needs
  an independently real source of variation such as platform, process,
  ownership, or external-system separation. A test double does not by itself
  justify a production port.
- **Internal seams vs external seams.** A deep module can have internal,
  non-public semantic seams as well as the external seam at its interface. Do
  not expose internal seams through the production interface merely for tests.

## Testing strategy: replace, don't layer

- Old tests on shallow implementation machinery become waste once the same
  behavioural obligations are proved at the deepened module's interface;
  delete them.
- Write new tests at the deepened module's interface. The **interface is the test surface**.
- Tests assert on observable outcomes through the interface, not internal state.
- Tests should survive internal refactors, since they describe behaviour, not implementation. If a test has to change when the implementation changes, it's testing past the interface.
