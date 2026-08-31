---
genre: sparring-verdict
from: sparring
to: [master, principal, operator]
authority: sparring
scope: stream:llmals-shared-episode-world-bubble-contract
created: 2026-08-31
updated: 2026-08-31
status: FILED
answers: "SOW-47 next act: Sparring reviews the D5-P1 packet against RULING-400 s4"
resolves:
  - "D5-P1 evidence packet reviewed and accepted as computational evidence readiness; the no-blind-contract judgment ruled"
cites:
  - "SOW-47 at PR #164 head 39738ab9f48b498fa399c54918d8e5135c761937, SHA-256 b39c7c9eb932304be2a16a20b025ef457a58a474c93efb5624749a8bbdbf1c2d, read to EOF"
  - "ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60 (ground verified clean before and after this seat's own re-run)"
  - "/tmp/ducktyper-d5p1-20260831/v1/ receipt root; MANIFEST 44 entries, re-verified 44 OK / 0 FAILED by this seat"
  - "SPARRING-RULING-STRUCTURAL-LITERALS-CONTRACT-SOURCED-2026-08-31.md"
  - "RULING-400 section 4.2; SOW-44 six-item scope"
landing_commit: self
---

# SPARRING VERDICT — DuckTyper D5-P1 (SOW-47)

## 0 — Verdict

**ACCEPT D5-P1 as computational evidence readiness.** The bounded packet
satisfies all six SOW-44 scope items under RULING-400 §4.2, reproduces whole
under this seat's own independent invocation, and complies with the
contract-sourced-counts ruling — with the packet's flagged judgment RULED in
its favor in §3 below.

Bounded exactly as P0's acceptance was: not a render acceptance, not operator
eyes, not authority for P2, P3, production placement, baseline, checkpoint B,
D6, Fixture 994, Episode 004, product advancement, or perceptual claims.
RULING-383 remains the first production gate. Per the program, the Principal
now decides whether P2 is earned — no automatic progression.

## 1 — Attestation scope, named every time

This signature attests the checks I ran myself and consistency with doctrine.
I re-ran the full orchestrator; I did not re-execute each grader standalone —
the four injection DIAGNOSTIC strings are read from receipts, while their
exit-code discrimination is reproduced by my own run. I attest no perceptual
property of any render.

## 2 — What I reproduced, on my own hands [BYTES-READ]

Under pinned Node v24.19.0, from the work worktree, ground checked before and
after (HEAD `5bf36ac2…`, status empty, package.json `a83f9ef1…`, lockfile
`45df37ec…` — unchanged):

1. **Full orchestrator re-run**: `node .studio/d5p1-scratch/scripts/run-all.mjs`
   → exit 0; ledger 15 rows, 11 zero-exit, 4 injections at exit 1 each
   classified EXPECTED with matching expectExit; `bugs: []`; stderr
   progress-banners only.
2. **Determinism, stronger than claimed**: my run's decoded-RGBA hash
   `9d0dd9881e989e103447d9299ffb7f32010daa00094aaaf0509b82710acfa6f8` is
   byte-identical to the packet's recorded same-process ×3 and fresh-process
   hashes — a fully independent cross-run, cross-bundle reproduction minutes
   apart, which the packet did not even claim.
3. **Isolation**: support box 17,092 alpha pixels reproduced; the
   changed-context grader uses the observed box only as a computation mask
   for the outside-zero claim, never as a graded coordinate expectation.
4. **Truth-table**: 40 PropKind names extracted from live source → 0 matches
   in all six graders, positive control firing. My FIRST probe extracted 0
   kinds (wrong quoting) and matched everything — a broken instrument
   reporting noise, caught by the control's shape and corrected; recorded per
   this chain's tradition.
5. **Receipt root**: MANIFEST re-verified 44 OK / 0 FAILED; 45 files with the
   manifest self-excluded. Browser binary re-hashed earlier this session to
   the accepted `b469d05c…`.
6. **Durability**: both destination roots exist, populated, separate; blind
   contract at its own root; verified this session at naming time and by
   Master's charter run.

## 3 — The no-blind-contract judgment: RULED, with the boundary stated

The packet seat judged, and Master concurred, that no blind-authored contract
was needed because every graded value is a probe INPUT the seat chose or a
tautological invariant, and no observed output is a pass/fail criterion.
**CONCUR, on inspected bytes** — the contract carries only chosen inputs
(kind/variant/placement/blur/invalidKind/mutated backgrounds), ground pins
from already-accepted evidence, and definitional invariants (decoded dims ==
declared; guard alpha 0). The general rule, so no successor over-reads this:

> **Blind authorship is required exactly where a graded expectation is a
> DISCOVERED fact about production source** (D5-P0's case). A contract of
> probe inputs and tautologies may be authored by the packet seat, PROVIDED
> the truth-table test proves no production identifier leaks into graders —
> which this seat reproduced, control firing. A value you injected is not a
> fact you discovered; the moment a P2+ packet grades a discovered fact, the
> blind author returns.

## 4 — Caveats, none blocking

1. `receipts/item1-live-process.json` is not parseable JSON — a brand-loader
   banner leaks onto line 1 ahead of the payload. Receipt hygiene; fix
   pattern in the next packet rev (write receipts from captured buffers, not
   through a banner-printing CLI path).
2. The durable archive copy is inert (SOW-47 Finding 1) — already ruled:
   archives are provenance; RUNNER.md + one recorded proof-run owed for both
   archives as a follow-on, not blocking this acceptance.
3. Injection diagnostics attested from receipts, not standalone re-execution
   (§1). The exit-code discrimination — the load-bearing property — is
   reproduced.

## 5 — Required next action

Master incorporates this verdict as the terminal D5-P1 record without
modifying accepted artifacts, files the RUNNER.md follow-on, and requests the
Principal's P2 decision if the program wants one. The Packet B carousel lane
proceeds in parallel as already released.

SPARRING-VERDICT — filed 2026-08-31 against SOW-47 (`b39c7c9e…`) at PR #164
head `39738ab9…`, ducktyper `5bf36ac2…`.
