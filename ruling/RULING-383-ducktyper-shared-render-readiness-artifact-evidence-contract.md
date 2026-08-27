---
ruling: 383
title: "DuckTyper shared render-readiness and artifact-evidence contract"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-08-27 via SOW-07 at org@3d9bbece"
created: 2026-08-27
updated: 2026-08-27
landing_commit: self
binds: [ducktyper/master, ducktyper/llmals-shared-episode-world-bubble-contract]
genre: ruling
---

# RULING-383 — DuckTyper shared render-readiness and artifact-evidence contract

## 0 — Disposition and attestation

**APPROVED WITH BINDING GUARDS.** Every render-capable DuckTyper entrypoint
must consume one shared, observable renderer-readiness contract and one
artifact-evidence contract. A process exit code, a remembered prior `dt boot`,
or a partial artifact is never production evidence.

This is an AGENT-mode Sparring review of SOW-07 at org commit `3d9bbece`,
DuckTyper PR #83 at published head
`4741c5e38a4d8c14687b1d66af9d361f741a7399`, and the named worker commits
`c19c579b`, `2ec6203b`, `b4e4b616`, `e3d51958`, and `a06968e2`. The last five
are locally readable worker ground, but are unpushed and unintegrated; this
ruling treats them as diagnosis/proposed repair only, never as release evidence
or PR #83 approval.

The attestation is of the contract's consistency with RULING-381 sections 4–5
and RULING-382 sections 3–4. It does not attest that the proposed code works,
that a complete fixture packet exists, or that any visual/audio output is
acceptable.

## 1 — Ground

[BYTES-READ] The SOW records a real false-green sequence: the episode renderer
and midpoint renderer could return success without a usable output; a macOS
Remotion bootstrap could return success without the expected executable; and
direct render commands could bypass `dt boot` in a fresh worktree. Its one
2,058,317-byte fixture-994 midpoint proves only that a renderer was reached at
one earlier frame, not that the fixture, contact sheet, or a release packet
passed.

[BYTES-READ] PR #83's body expressly says runtime furniture, prop, and caption
emitter geometry remains outside its claimed closure. GitHub reports only
content-lint and ZEO checks for its published head. RULING-381 already requires
full-duration E04 and non-004 render/contact-sheet packets plus operator eyes;
RULING-382 already binds all three production surfaces to one ProductionRun
lifecycle and says generated output and an exit status are not accepted output.

[INFERRED] Fixing only `make episode-render` would recreate the false-green
shape in HUD, comic, midpoint, contact-sheet, Studio, or future direct CLI
paths. Readiness and artifact closure are lifecycle responsibilities, not
episode-script responsibilities.

## 2 — One readiness contract is binding

Master must define a versioned shared `RendererReadiness` contract, owned below
surface adapters and recorded by the relevant `ProductionRun`. Before any
render-capable public entrypoint reports that rendering has started, it must
obtain a successful readiness receipt from that contract.

The receipt must prove, at minimum:

1. the exact renderer executable and resolved version are present and
   executable, not merely that an installer process exited zero;
2. all required media/font links and provider-independent local assets for the
   selected surface resolve under the approved media root;
3. the selected run-identity output directory is creatable and writable; and
4. the receipt's effective environment and tool identities are recorded without
   leaking secrets or machine-absolute content identity.

Episode MP4, HUD video, comic/image, midpoint, and contact-sheet entrypoints —
including `dt`, Make, Studio/Ops, and any direct package command exposed as a
supported render route — must obtain this receipt. They may share an internal
implementation, but none may rely on a separately remembered boot action or
silently bootstrap an unverified browser. Unsupported ad-hoc scripts must be
removed from documented production routes or refuse with a typed diagnostic.

## 3 — Artifact closure is binding

Each render route declares its complete expected artifact set before execution.
After execution, the shared artifact contract validates every declared member
and appends the result to the run's mechanical evidence:

- each required path exists, is a regular file, and is non-zero;
- image and video outputs pass the repository's format/decode probe, not merely
  a byte-count check;
- a video run has its declared MP4 plus any required audio/stream metadata;
- a midpoint run enumerates every expected moment, with no missing midpoint;
- a contact sheet names and consumes the complete ordered source set it depicts;
  it cannot certify a partial still set; and
- the RunRecord records exact paths, content hashes/sizes, readiness receipt,
  command identity, and terminal disposition.

Any readiness or artifact failure is `FAILED` mechanical evidence. No command
may convert it to a generated or accepted result. Retrying creates a new
ProductionRun attempt under RULING-382; it does not overwrite the prior failed
record.

## 4 — Composition and release boundaries

This ruling reinforces, rather than widens, RULING-381:

- the runtime geometry/solver repair must remain generic composition and
  obstacle resolution; no E04, fixture-994, character, or moment exception;
- real prop, furniture, caption, cast, safe-margin, and baked-tail geometry
  must feed the canonical inventory and final verifier before a rendered pass
  is claimed; and
- a still, midpoint, or contact sheet is not a substitute for the required full
  MP4 on either animated episode.

## 5 — Evidence gates before PR #83 or Episode 004 advances

PR #83 remains draft and merge-held. Neither it nor Episode 004 may advance to
Sparring approval/release review until the following exact-head packet exists:

1. the shared readiness and artifact contracts are normally pushed and tested
   from a fresh worktree, including a negative proof that a missing executable
   and a missing/zero-byte artifact fail;
2. fixture 994 renders through the public production entrypoint to a valid full
   MP4, complete midpoint set, and contact sheet, with expected-versus-produced
   enumeration recorded in its RunRecord;
3. fixture 994's deterministic plan/identity and final canonical obstacle
   verifier are green on the exact head, with all nonzero results enumerated;
4. Episode 004 is rendered through the same contract to a valid full MP4,
   complete full-duration contact sheet, midpoint/contact-sheet evidence, and
   declared audio checks — never a still-only replacement;
5. `make verify` exits zero on the exact normally pushed integration head; and
6. the operator records separate eyes/ears acceptance for both packets.

Only after items 1–6 may Master request a fresh Sparring review against the
published SHA and evidence paths. A SHA change after that review requires
another review. This is not RULING-382 six-output acceptance; that broader
platform-readiness gate remains independently in force.

## 6 — Execution order

1. File the next implementation SOW citing RULING-381, RULING-382, and this
   ruling with a resting state.
2. Land the shared readiness/artifact contract and fresh-worktree negative
   proofs.
3. Finish the generic runtime geometry/obstacle repair, then produce the
   fixture-994 packet.
4. Produce the E04 packet through the identical contract.
5. Obtain operator eyes/ears acceptance and then request the final PR #83
   Sparring review.

**DISPOSITION: SHARED READINESS AND ARTIFACT CLOSURE REQUIRED; FALSE-GREEN
EXIT STATUS INSUFFICIENT; PR #83 AND E04 HOLD RETAINED PENDING BOTH COMPLETE
PACKETS AND OPERATOR ACCEPTANCE.**

— SPARRING (`render_evidence_escalation_review`), 2026-08-27.
