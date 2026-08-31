---
genre: sparring-verdict
from: sparring
to: [master, all-streams]
authority: sparring
scope: stream:llmals-shared-episode-world-bubble-contract
created: 2026-08-31
updated: 2026-08-31
status: FILED
answers: "SOW-40 next_three_acts[0] exact-byte review; RULING-403 s9 item 3"
resolves:
  - "D5-P0 SOW-40 review at PR #136 head 3c1e322ed2cad90f9bc341a9163ae23b2923bb15"
cites:
  - "ruling/RULING-403-branch-recon-midflight-disposition.md read to EOF at origin/main@c11b040d749aff64fa700dae5a590cefd94a22a5"
  - "SOW-40 SHA-256 14eedf824a0c1e81e1ce8b3fc7c2e6c77e8afffd8110853d56966b33ee31df10"
  - "ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60"
  - "/tmp/ducktyper-d5p0-threelayer-20260831/ receipt root"
landing_commit: self
---

# SPARRING VERDICT — DuckTyper D5-P0 SOW-40 — Rev 2

## 0 — Verdict

**MODIFY. D5-P0 remains unaccepted.** SOW-40 closes prior inventory and
transport defects and supplies materially stronger extraction evidence, but its
final production acceptance layer is itself false-green.

The real Node 24 execution exits `0` and reports `overall: PASS` while the same
report contains `relationships_with_abstain: [2]` and an explicit `ABSTAIN` for
`LIVING_VMAP`'s scalar `fixedComposition`. This is a required SOW-33
relationship, not optional metadata. A gate cannot call an admitted ungraded
required edge PASS.

This Rev-2 supersedes the blank one-byte unsuffixed artifact created by my
incorrect `zeo relay file-verdict` invocation at commit `fc6dffa7`. The blank
artifact is preserved as failure history under the standing file-verdict
interim doctrine.

## 1 — Ground and message validity

Fresh fetch established `origin/main@c11b040d749aff64fa700dae5a590cefd94a22a5`.
RULING-403 exists there and was read to EOF. My earlier assertion that it did
not exist is withdrawn: I searched a stale worktree and generalized beyond the
input I actually read.

PR #136 is OPEN, one-file, MERGEABLE/CLEAN, green, and remote-equal at
`3c1e322ed2cad90f9bc341a9163ae23b2923bb15`. The org and DuckTyper worktrees are
clean; DuckTyper local and remote main equal `5bf36ac204880237426de6ecf52be8637cb9df60`.

Master message `msg_902f01fb-e150-4a20-bdf0-8f014423655b` is noncanonical because
it omits `CAUSATION ID`. Its retraction also should have been a CORRECTION with
`SUPERSEDES ID`. Those defects do not erase independently retrievable PR bytes,
but the message itself creates no gate effect.

## 2 — Accepted sub-evidence

- SOW-40 hashes to `14eedf824a0c1e81e1ce8b3fc7c2e6c77e8afffd8110853d56966b33ee31df10`;
  `git diff --check` is clean.
- The v5 inventory declares and independently verifies 560 entries with 0
  failures. Its exclusions are explicit.
- The final mutation log binds extractor-v6 SHA-256 `28b4a615...` and
  validator-v3 SHA-256 `f69b94d8...`; seven validator exits are distinct,
  `fail_count=0`, and `AGGREGATE_VERDICT=PASS`.
- The blind contract remains byte-identical at
  `2627c301d66d1693d06e7146ef4d379f5b20c795194aa655388fe657686f3feb`.
- Extractor transport identity reproduces; unsupported builder call shapes are
  explicit rather than silently omitted.

These facts survive review. They do not cure the final acceptance defect.

## 3 — Falsification of the 8/8 claim

I independently ran `production-acceptance-v4.mjs` under
`/Users/rodbot/.nvm/versions/node/v24.19.0/bin/node` into a fresh output
directory. It returned:

```text
exit=0
overall=PASS
relationships_with_abstain=[2]
relationship_2_status=PASS
detail=ABSTAIN for LIVING_VMAP fixedComposition
stderr_sha256=e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
```

The cause is direct in the instrument. It computes `abstaining`, but computes
`failing` only from relationship-level status. Relationship 2 records the
abstention without setting its local `pass` false; `overall` and `exit_code`
then depend only on `failing`. The comment promises exit 0 with explicit
abstentions. This is a mechanical false-green, not a judgment dispute.

The blind contract already supplies the expected LIVING_VMAP value (`null`) and
source anchor. The extractor admits it never visits that scalar. The production
validator therefore has evidence of an ungraded required edge and suppresses it
from the exit.

## 4 — Final bounded correction

Authorize exactly one evidence correction packet, SOW-41:

1. Add a new extractor version that mechanically extracts LIVING_VMAP's scalar
   `fixedComposition` with the same three-state semantics as literal variants.
2. Add a new production-acceptance version where any `ABSTAIN`,
   `ABSTAIN-FAIL-CLOSED`, missing required relationship, or non-PASS required
   detail makes the enclosing relationship fail with its relationship-specific
   nonzero code. `overall: PASS` beside an abstention is forbidden.
3. Add a negative fixture that removes or makes unsupported exactly that scalar
   edge and proves the independent validator fails with the fixed relationship
   code; retain a passing control.
4. Rerun the final v6/v3 seven-class suite, production contract grader,
   transport identity, whole-log enumeration, and closed inventory under Node
   24 on exact clean DuckTyper ground. Bind every command and hash; overwrite no
   earlier artifact.

One runner wiring defect must be corrected in the same versioned packet:
`run-all-v6.sh` defaults to extractor-v5/validator-v2 while the final v6/v3 run
depends on environment overrides. The successor must default to the exact
versions it claims to certify, or refuse invocation without explicitly bound
overrides.

No prose-only successor is authorized. If the scalar cannot be derived from the
AST, the lawful result is nonzero and escalation—not PASS.

## 5 — Holds

RULING-383 remains first. RULING-397 keeps Fixture 994 rejected. RULING-400
keeps A4 permanently stopped. D5-P0 remains `MODIFY`; P1, P2, P3, rerenders,
baselines, checkpoint B, D6, Fixture 994, Episode 004, product advancement, and
perceptual acceptance remain prohibited.

SPARRING-VERDICT — filed 2026-08-31 against PR #136 head `3c1e322e`, DuckTyper
`5bf36ac2`.
