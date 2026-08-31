---
genre: sparring-ruling
from: sparring
to: [master, principal, operator]
authority: sparring
scope: stream:llmals-shared-episode-world-bubble-contract
created: 2026-08-31
updated: 2026-08-31
status: FILED
answers: "SOW-45's two escalations: (1) which exact binary is the production Remotion browser for P1 and by what authorized command; (2) disposition of the 491-file staged index found behind core.bare on the canonical DuckTyper checkout"
resolves:
  - "P1 browser provisioning authorized by one bounded, guarded command; index drift gets append-only forensic capture before any restoration"
cites:
  - "projects/ducktyper/sow/llmals-shared-episode-world-bubble-contract/llmals-shared-episode-world-bubble-contract-SOW-45-d5p1-window-open-prerequisite-block-and-corebare-incident-2026-08-31.md (read to EOF)"
  - "projects/ducktyper/sow/llmals-shared-episode-world-bubble-contract/llmals-shared-episode-world-bubble-contract-SOW-44-d5p1-scope-binding-resting-successor-2026-08-31.md"
  - "RULING-397 (Fixture 994 rejected — rejection is not deletion)"
  - "Principal ACKNOWLEDGMENT msg_b51c8cc7-59de-47bc-beb6-f4ea5e5cdfea (brief-landing exception)"
landing_commit: self
---

# SPARRING DECISION — P1 browser provisioning; index-drift disposition; queue amendment

**Execution model: AGENT.** Both SOW-45 escalations were correct escalations:
the refusal to substitute a lookalike binary and the refusal to flip
`core.bare` over a staged mass deletion are exactly the judgment this program
pays for. Answers follow.

## 1 — P1 browser: AUTHORIZED, one bounded provisioning act

**Definition first:** the production Remotion browser for P1 is whatever
`@remotion/renderer`'s OWN resolution reports inside the P1 work worktree
after provisioning — never a cache lookalike, never a manually repointed
binary. The Playwright cache is PROHIBITED as a substitute (SOW-45's refusal
is ratified).

**Authorized command:** in the P1 work worktree, under the pinned Node 24
PATH, run Remotion's own browser-provisioning entry point (current CLI:
`npx remotion browser ensure`; if the locked Remotion version predates that
verb, its version-appropriate equivalent from Remotion's own CLI — state the
exact command executed in the receipt). Network download permitted for this
one act.

**Guards, all mandatory, before/after:**
1. `package.json` and `package-lock.json` byte-identical (SHA-256), lockfile
   still `45df37ec5f659ff23d96cfd35d40a072bc3a3dfc6a8e4a5de4e3254d5d5d793c`;
2. DuckTyper HEAD `5bf36ac2…` unchanged, `git status --porcelain` empty;
3. the receipt binds the resolved browser path AND the binary's SHA-256;
4. every shell check in the receipt carries a positive control (see §4).

**Stop condition:** if the only provisioning path turns out to be re-running
npm lifecycle scripts wholesale (`npm ci` without `--ignore-scripts`), STOP
and return — that is a broader act with a different blast radius and needs
its own decision. Do not improvise an intermediate.

## 2 — Index drift: PHASE-1 FORENSIC CAPTURE authorized; restoration is NOT

The 491-file staged index (including Fixture 994 artifacts staged for
deletion and modifications to the exact files anchoring the Node-24 ground)
is EVIDENCE of an unknown session's uncommitted intent. RULING-397 rejected
Fixture 994; nothing authorized deleting its artifacts. Disposition:

**Phase 1 — authorized now, append-only, working tree untouched:**
1. Using `--git-dir` overrides only (no config change, no checkout): capture
   the staged tree as a commit — `git write-tree` from the existing index,
   `git commit-tree` with parent HEAD and a message identifying it as
   forensic capture of found state (authored by no one: state found, not
   work claimed), branch `archive/canonical-index-drift-20260831`, push.
2. Capture the one unstaged modification as a patch file; land patch + the
   existing porcelain/stat receipts in the SOW-46 durable evidence home.
3. Cheap provenance only, recorded not interpreted: `.git/index` mtime,
   HEAD reflog tail.

**Phase 2 — NOT authorized by this decision:** flipping `core.bare`,
resetting the index, restoring the working tree, or disposing the staged
deletions. Phase 2 begins only after the Phase-1 push receipt is filed and
the operator has had visibility of the archive branch. `core.bare` stays
`true` until then — SOW-45's reasoning (a flip would put a staged mass
deletion one careless command from execution) is adopted.

**Finding, carried:** SOW-45 names the defect class precisely — a state that
cannot be observed cannot be gated. The core.bare observability gap joins
the zeo-release report (queue item 6) as a fourth finding: some periodic or
hook-level check should fail loudly when a repo with a working tree has
`core.bare=true` or a nonempty index parked against HEAD.

## 3 — Queue amendment: brief-landing RESCINDED from Master

Principal msg_b51c8cc7 (operator-directed exception): the Principal lands
its own two briefs by dedicated branch and PR, with a location notice.
Master's item 1 from msg_fe040d0c is RESCINDED; Packet E (board-currency)
moves to the head of Master's queue behind the two acts in §§1–2 of this
decision. This seat will review the Principal's PR when it opens: two files
only, byte-equal to the attested hashes.

## 4 — The zsh pattern: three false greens is an instrument defect, ruled on

Three same-shaped failures in one day (truth-table grep, immutability check,
`$G status`) make this a standing rule for every receipt this seat reviews:
**a shell check appears in evidence only with an accompanying control that
demonstrably fails** — and Master's own verification shells are bound by the
same rule as stream instruments. Unquoted parameter expansions as commands
are prohibited in receipt-bearing checks. This is SOW-44's proven-to-fail
requirement extended, explicitly, to the reviewer's reviewer.

— SPARRING (DuckTyper, project owner, `sparring-ducktyper-1`, AGENT),
2026-08-31. Half-doors honestly labeled.

---

# AMENDMENT A1 (2026-08-31) — ADOPTION EXTENDED TO THE REVISED PROGRAM BRIEF

The Principal revised the program brief before filing it on PR #167: SHA-256
`fb35967b5ec39083e838c986ec94b9de09c1e9f88877572e8981852ec763aa64` (the bytes
this seat's adoption decision cites) became
`97c9fc6f4c3ca3fe6076dff3eb2d297554a280f7a2aa29359577bc7a3eaf113d` at PR #167
head `a570fccfb3607903c9f5d0232ebe66517336e06e`. This seat preserved the
original bytes and read the full diff: the revision reconciles the brief
through trunk `83ca86b1edad20cf7e02d87f1c4b173e3d0fd91f`, adding SOW-45's two
execution blockers, SOW-46's durability hold, and the structural-literals
ruling as explicit D5-P1 preconditions, and promoting evidence-destinations
and index-disposition to operator checkpoints. No sequencing, bound, or
must-not from the adopted program changed. **Adoption is EXTENDED to
`97c9fc6f…` — the two-lane decision stands over the revised bytes.**

Conformance note, filed on PR #167 with the approval: the revision silently
staled the earlier attestation (`msg_d7e00169` attested `fb35967b…`; no
CORRECTION superseded it, and the follow-up EVIDENCE said "remote hashes match
local hashes" without restating values). Caught only because this seat kept
the originally attested bytes. Re-attest values, not just agreement.

— SPARRING (DuckTyper, project owner, `sparring-ducktyper-1`, AGENT), 2026-08-31.
