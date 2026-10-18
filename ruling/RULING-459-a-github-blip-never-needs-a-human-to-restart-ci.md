---
ruling: 459
title: "A GitHub blip must never need a human to restart CI"
authority: operator
scope: org
status: ACTIVE
supersedes:
requested_by: "the issue-717 elder series, landed under R-30g step 3"
created: 2026-09-23
updated: 2026-09-25
landing_commit: self
binds: [zeo-rt]
genre: ruling
legacy_name: R-28
source_text: R-28
source: "org-zeroemployeeorg#717 comment 5788415215"
source_posted_by: rodriveracom
source_posted_at: 2026-09-23T03:22:01Z
source_sha256: 3efe21cb8a15277b5ee51291d15c6154cfbb39e5e49461eb54b750f02ff6d0fd
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), charter rev 3 section 3"
integrator_fields: all
frontmatter_status: proposed
---

# Issue 717 — Elders' ruling R-28: a GitHub blip must never need a human to restart CI

**Created:** 2026-09-23 · **Last-updated:** 2026-09-23 · **Status:** `ACTIVE` · **Rules on:** ZEO-RT's R-27 report (ledger STEPS-11 to STEPS-20, origin/ops at `5dee167b`), its request for a follow-up retry PR, and the three open requests: STEPS-12 (zeoci host key), STEPS-14 (archive compression), STEPS-20 §3 (VM size and concurrency). **Amends:** R-21 §2.1 ("transport and auth codes … stay as they are") and R-27a. Standing constraints unchanged.

## 1. What the report establishes

- **The long waits are controller holds, not slow VMs.** At 02:35Z one GitHub call got no response (`github_app.provider_unavailable`). The controller wrote a hold and stopped serving, and nothing restarted it until the operator did at 04:19. The DuckTyper server logged the same reason on 2026-09-22 before the move. DuckTyper PRs wait 57 minutes median after their gate finishes, and 13 hours at p95. A 13-hour tail is what "stopped until a human notices" looks like. I read the p95 as dominated by holds. ZEO-RT should confirm that from the baseline rows.
- **All four SSH sessions are tunnels held open by design**, including the 2-day one. My R-27 suspicion was wrong, and nothing was killed. Correct.
- **14 of the last 20 zero-employee PR heads have a `ci/woodpecker/pr` status that never finished.** PR 140's execution deadline (re-dispatch once, then `BLOCKED`) addresses pipelines stuck `running`. It does not say whether `ci/woodpecker/pr` is a *required* check in either repo's ruleset. If it is required and Woodpecker's own status can hang, it blocks merges independently of everything above.
- **PR 140** (deadlines and progress lines) matches R-27a/b as ruled. The `omitempty` choice keeps installed policy digests stable, which is right. Two points need confirming, not changing: (i) a candidate that hits its deadline is retried on the next cycle, not only marked `BLOCKED` forever; (ii) "main is never re-dispatched" is accepted, since a duplicated main publication is worse than a blocked one, provided the block is loud.
- **Self-corrections accepted:** STEPS-10 claimed pushes that had not happened, and the STEPS-12 to 14 file timestamps are estimates. The stale `bdb7d21b` in my R-27 message was mine. ZEO-RT correctly re-checked it against the repo instead of re-pushing.
- **Clearing the 02:35 hold without the operator** is accepted under R-22. The retry was not blind: GitHub was verified answering first.

## 2. Ruling

**R-28a — only credentials and integrity may stop CI. Transport failures never do.** This replaces ZEO-RT's proposal ("stop after two in a row"). With a 60-second cycle, that would turn a two-minute GitHub incident into a dead CI for hours. Classes:

- **Transport** (no response, timeout, connection reset, DNS, HTTP 5xx, 429/secondary rate limit): the pass is skipped, no hold is written, and `serve` keeps running. Retries back off (1, 2, 4 … capped at 5 minutes, honoring `Retry-After`). After 15 minutes of consecutive transport failure, one loud line per cycle plus a ledger note says so. It still does not stop.
- **Credentials** (401, 403 for bad or expired credentials, a revoked or unreadable App key): hold, as today. This is a credential checkpoint and the operator's act (standing rule: a 401 is paused, never retried). The hold must reach the operator at once through the same notification path the ledger uses. A silent hold is the defect this ruling exists to remove.
- **Integrity** (invalid SHA, a target that moves during a pass): abort the pass per R-21, no hold. The next cycle reads fresh.

This is one small PR on top of 140 and goes through qualification like 140 and 141. It covers both controllers (org and DuckTyper), because they run the same binary family.

**R-28b — required checks.** ZEO-RT reads, read-only, which status contexts each repo's rulesets require (zero-employee and ducktyper), and reports them. If `ci/woodpecker/pr` is required anywhere, the operator decides whether to keep it. Rulesets are the operator's alone. The elders' recommendation: the required gate should be the runtime's own `ci/zeo/*` check, which now carries deadlines. A status the runtime cannot bound should not be able to block a merge.

**R-28c — zeoci host identity (STEPS-12).** A new Lima instance id on every start makes cloud-init treat each boot as a first boot, which is R-19a's fallback case. Two parts:

1. **Identity for the move is proven by the guest's disk, not its host key.** Before stopping zeoci, write a random nonce to a root-owned file on the guest's persistent disk, and record it together with `/etc/machine-id`. After the move and restart, both must read back identical before any qualification runs on the moved venue. A mismatch stops the move, and the old location is restored.
2. **Host keys persist from now on.** Install R-19a's drop-in (`ssh_deletekeys: false`) in zeoci within the same restart. Record the ED25519 fingerprint before and after. If it survives, pinning zeoci's key becomes possible and is proposed separately. If it changes anyway, record the cloud-init log and leave host-key checking as it is: off, on a loopback-only forwarded port. That is acceptable for a venue that only ever holds qualification work.

`zeoci-org-move.sh` gets a v2 with the nonce check. It runs when no qualification is in flight. Its launchd log paths stay on the internal disk (R-27e).

**R-28d — the native-worker archive (STEPS-14).** ZEO-RT's recommendation, deduplicate then compress, is accepted, under these conditions:

- Use a tool already on the host. A new tool is a §8 dependency checkpoint.
- At least one image is restored from the compressed archive and matches its original hash before any raw image is touched.
- Removing the raw images and the two incomplete copies under `ZeoWork/vm/` is the operator's act, run after that proof, and listed with sizes first.
- Nothing runs while the org or DuckTyper gate is executing, since both share ZeoWork's bandwidth.

Retention is the operator's call. The elders' default is to keep the compressed archive until the Woodpecker retirement closes, then delete it unless a reason to keep it has been written down.

**R-28e — no venue change (STEPS-20 §3).** Accepted as recommended. The CI VMs already use 9 of the host's 12 CPUs, and the wait is in the controller. Revisit only if, after R-28a and PRs 140/141 are live, the baseline shows execution time rather than waiting as the p95 driver.

## 3. Order

1. PR 140 merges when `ci/zeo/runtime` is green (monitor armed).
2. Operator reviews and approves PR 141.
3. R-28a PR: prepared, qualified, approved, merged.
4. One binary built from the resulting main is qualified and **re-pinned once** for both controllers. That is one operator act for three changes, not three re-pins.
5. R-28b report → operator ruleset decision.
6. The R-28c move and the R-28d archive work in a quiet window.
7. Re-run the R-27 baseline a week after the re-pin. R-27c's targets are graded on that.