---
ruling: 430
title: "The Woodpecker darwin/arm64 CLI at v3.18.1 is a platform sibling of an already-pinned dependency, not a new one — APPROVED, with the two pins bound to move together"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-09-09 that every ZEO-installed repository use Woodpecker, routed by Principal msg_6cd7c3e7-d86e-4373-bed5-f3a8c0947c41 (corr_runtime-fleet-ci, bound to org@75634502bb06c6f39ec4da54126dea02262d6ab4) which supplied the darwin/arm64 artifact pin for the native macOS worker"
created: 2026-09-09
updated: 2026-09-09
landing_commit: self
binds: [operator-runtime-restoration]
binds-class: stream
genre: ruling
conformance: "The darwin/arm64 CLI is fetched only from the v3.18.1 release URL and admitted only on sha256 a10f00ca6af4856a7d4c9c1aad83199e30625436def8530702978a496b19e72c verified before extraction, with the extracted binary's own sha pinned separately per the s3.2 two-stage pattern; and no change moves the darwin pin off v3.18.1 while scripts/bootstrap-isolated-ci-v2.sh still pins Linux at v3.18.1, or vice versa."
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE

# RULING-430 — Woodpecker CLI v3.18.1 darwin/arm64: approved as a platform sibling, with the two pins bound together

## 0 — The question, and why it is not the question it looks like

Principal supplied a darwin/arm64 Woodpecker CLI artifact for the native macOS
worker and asserted it is *"the same already adopted dependency/version for the
native platform, not an unrelated package."*

That framing decides the whole disposition, so it is the claim this ruling tests
first. If true, the supply-chain decision was already taken and this is a platform
split of one release. If false — if v3.18.1 were being introduced fresh here — then
a release published **one day before this filing** with **8 downloads** on the
artifact in question is squarely CLAUDE.md §8's *"suspiciously new or low-download
package is a hard block, not a judgment call you make alone."*

**The claim is TRUE, and it is verified in this org's own bytes, not accepted.**

## 1 — Prior adoption, proven in-repo

`scripts/bootstrap-isolated-ci-v2.sh` in the Runtime work repo pins it mechanically,
not in prose:

- line 20 — `ci_tools="$ci_root/ci-tools/woodpecker-3.18.1"`
- line 25 — `ci_archive_sha=25edfe1f763aed2d8f2c4d8629932b77aec82136625bfbf194e857f34fb39404`
- line 28 — `.../releases/download/v3.18.1/woodpecker-cli_linux_arm64.tar.gz`

That hardcoded archive sha is **byte-identical** to the GitHub release API's digest
for `woodpecker-cli_linux_arm64.tar.gz` at `v3.18.1`. The org has already taken
v3.18.1, already pinned it by digest, and already runs it. Adding the darwin
artifact from the same release is not a new supply-chain decision.

Worth naming: the only other in-repo mention of the version
(`docs/operator-runtime-operations-v1.md:75`) is **doc prose**. Had that been the
sole evidence, this ruling would have gone the other way — a documented version is
a claim, a pinned sha in an executed script is a fact. The scripts are what carried
it.

## 2 — The darwin artifact, verified at three instruments

| Claim (Principal) | This seat's read | Verdict |
| --- | --- | --- |
| size 19,598,680 B | release API asset `size: 19598680` | CONFIRMED, exact |
| `sha256:a10f00ca…19e72c` | release API asset `digest` | CONFIRMED |
| same digest | publisher `checksums.txt` line: `a10f00ca…19e72c  woodpecker-cli_darwin_arm64.tar.gz` | CONFIRMED, second instrument |
| — | `checksums.txt`'s own sha256 = `912c31dd…5daac` = the API's digest for that asset | CONFIRMED, the checksums file is itself authenticated |
| v3.18.1 released | `published_at: 2026-09-08T23:35:40Z`, `draft:false`, `prerelease:false` | CONFIRMED |

Three layers: GitHub's computed digest, the publisher's signed checksums file, and
that checksums file authenticated against its own API digest — so the second
instrument cannot be a forgery served alongside the first.

## 3 — The bounds

**3.1 — Pin, and never let the two platforms diverge.**
Fetch only
`https://github.com/woodpecker-ci/woodpecker/releases/download/v3.18.1/woodpecker-cli_darwin_arm64.tar.gz`
and admit it only on `a10f00ca6af4856a7d4c9c1aad83199e30625436def8530702978a496b19e72c`,
verified **before extraction**. **The darwin pin and the Linux pin move together or
not at all.** If v3.18.1 is ever rolled back on Linux, darwin rolls back with it;
a version bump on either platform is one new disposition covering both. Two
platforms silently drifting to different Woodpecker versions is a class of bug that
presents as "works on the Linux worker, fails natively" and costs days.

**3.2 — Follow the existing two-stage sha pattern; do not invent a new one.**
`bootstrap-isolated-ci-v2.sh` pins the **archive** sha (line 25) *and* the
**extracted binary** sha (`ci_worker_sha`, line 26), checking archive-before-extract
and binary-after-extract. That is the correct shape and it is already proven in this
repo. The native adapter reuses it rather than re-deriving it — a rebuild is an
unproven re-implementation wearing a proven name.

**3.3 — Freshness is owned, not dismissed.**
v3.18.1 is one day old with ~129 downloads across the release and 8 on this
artifact. That is not a blocker *here* only because §1 shows the version decision
was already made and pinned. It IS a standing reason to prefer the pinned digest
over any floating reference and to treat a future bump as a real checkpoint rather
than a routine bump.

**3.4 — Principal's own verification still stands.**
Principal states the publisher checksum will be verified before guest installation.
Ratified as a condition, not superseded by this seat's remote reads: this ruling
verifies the *pin*, the install-time check verifies the *bytes that landed*.

**3.5 — This authorizes an artifact, not an execution.**
Per Principal's own statement and RULING-429 §4.8: no arbitrary PR execution and
no Actions removal before the adapter exists, is independently reviewed, and a
signed live proof is produced. Go 1.27.0 and `make go-unit1-gate-macos` on arm64
with actual launchd behavior are the parity target, and none of them are blessed
by this ruling.

## 4 — Discipline ledger

- The disposition turned entirely on a claim that could have been waved through —
  *"same already adopted dependency"* is exactly the kind of framing that gets
  accepted because it sounds procedural. It was tested against the repo's own
  bytes, and the answer changed what the ruling could say: on doc prose alone the
  one-day-old release would have been blocked under §8.
- The second instrument was itself authenticated. Reading `checksums.txt` and
  finding the expected digest proves little if `checksums.txt` could have been
  substituted; its own sha256 matching the API's digest for it closes that loop.
- No `gh` was used: `gh api repos/...` remains refused by this seat's profile
  (`seatprofile.action_remote_refused`), so all forge reads ran over
  unauthenticated public HTTPS. Same condition recorded at RULING-429 §6 and by
  Sparring independently.
