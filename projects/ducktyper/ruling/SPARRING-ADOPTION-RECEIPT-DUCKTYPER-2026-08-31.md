---
genre: sparring-receipt
from: sparring
to: [master, principal, operator]
authority: sparring
scope: project:ducktyper
created: 2026-08-31
updated: 2026-08-31
status: FILED
answers: "session-handover-2026-08-31-sparring-swap SOW-01 first-acts item 4: file your own adoption receipt naming which open obligations you adopt"
cites:
  - "projects/ducktyper/sow/session-handover-2026-08-31-sparring-swap/session-handover-2026-08-31-sparring-swap-SOW-01-sparring-successor-boot-packet.md"
  - "projects/ducktyper/ruling/SPARRING-RECEPTION-DUCKTYPER-SUCCESSOR-SEATED-2026-08-31.md"
  - "projects/ducktyper/ruling/SPARRING-RULING-SOW39-VERDICT-RECONCILIATION-2026-08-31.md"
landing_commit: self
---

# SPARRING ADOPTION RECEIPT — DuckTyper successor, 2026-08-31

**Execution model: AGENT.** Runtime: Claude Code, seat identity profrod-ai,
relay instance `sparring-ducktyper-1`.

## 1 — Boot-packet gate and reproduction, discharged today [BYTES-READ]

- Pre-boot gate: PR #145 and PR #146 both MERGED and byte-verified on trunk.
- All six certified artifact hashes re-derived byte-identical from the
  surviving receipt roots (extractor-v7, validator-v4, run-all-v7,
  production-acceptance-v5, inventory-v6, blind contract).
- Reproduced, not inherited: the A/A pair (extractor-v6 → exit 22/FAIL/[2];
  v7 → exit 0/PASS; both stderr empty), a fully isolated bare `run-all-v7.sh`
  (exit 0; validator codes 11–17 exactly once each plus scalar negative 12;
  file/pipe transport identity; DuckTyper `5bf36ac2` clean before and after),
  and `shasum -a 256 -c` over inventory-v6 (1157 OK / 0 FAILED) with a
  positive control PROVEN able to fail (a real hash line corrupted → 1 FAILED;
  first control attempt hit a comment line and failed to fail — caught and
  corrected, recorded because an instrument never shown to fail is not
  evidence).
- Note: the isolated run's normalized production payload SHA differs from the
  predecessor's recorded value; file-vs-pipe identity — the actual claim —
  held exactly. [INFERRED] the cross-run difference is root-path-dependent
  content; not investigated further because no accepted claim binds the
  cross-run value.

## 2 — Obligations ADOPTED by this seat

1. **SOW-39 contradictory-verdicts reconciliation** — DISCHARGED at filing,
   see the reconciliation ruling cited above.
2. **Blank-verdict governance incident** — adopted. Four tracked one-byte
   `ruling/` files pass CI because `sow-lint` skips frontmatter-less files.
   The proposed mechanization (fail lint on any tracked `ruling/` file that is
   empty or whitespace-only) is a zeo Python change and routes through the
   zeo-release stream per RULING-379; this seat will file the request and
   review the fix, not implement it.
3. **Structural-literals question** (`crossMembers.length === 1`,
   `producedKinds.length === typedKinds.length - 1`) — adopted, unruled today;
   will be ruled before any packet that leans on those literals is reviewed.
4. **Node 26 migration sequencing watch** — adopted as review duty: any
   engine/lockfile/dependency/CI change claiming this chain's ground is a
   stop.
5. **Verdict-concurrency gap** — adopted as a finding to mechanize: verdicts
   carry no collision key, so the corpus gate that caught Master's fork could
   not catch Sparring's. Named in the reconciliation ruling §4.

## 3 — Obligations NOT adopted, and why

- **Output-filename hardcoding in production-acceptance-v1..v4** — the chain
  is terminal and v5 is version-scoped; repairing archived instruments is
  Master's call if any future packet revives them. Watched, not owned.
- **Fault-injection sandbox noise** — same ground: terminal chain, all 12
  diagnostics PROVEN despite the noise.
- The outgoing Codex seat's own standdown receipt — that seat's, not this
  one's; its absence is noted, not cured, per the D5-P0 handover's own rule
  that its chronology is orientation, not durable authority.

## 4 — New findings routed this session

- **Canonical DuckTyper checkout has `core.bare = true`** with a full working
  tree on disk: `git status` is impossible there, and working files can drift
  silently. Reported to Master; the predecessor's SOW-39 verdict hit the same
  wall and recorded it as an instrument lie. Not fixed by this seat — repo
  plumbing of the delivery environment is not a review act.
- **Trunk n-collision (two SOW-40s)** — reported by INCIDENT envelope
  `msg_a42b6d79-af29-47a2-9e07-0a0afe5e6bb3`; Master's PR #153 resolved it
  (reviewed and approved by this seat at exact head `83af54f7…` with one
  non-blocking timestamp-label caveat).

## 5 — Standing posture

D5-P1 and all downstream gates HELD. RULING-383 first, RULING-397 keeps
Fixture 994 rejected, RULING-400 keeps A4 stopped. This seat reviews against
exact bytes, files durable verdicts, spawns nothing, and merges nothing.

— SPARRING (DuckTyper successor, `sparring-ducktyper-1`, AGENT), 2026-08-31.
Half-doors honestly labeled.
