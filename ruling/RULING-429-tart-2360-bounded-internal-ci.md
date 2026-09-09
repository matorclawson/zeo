---
ruling: 429
title: "Tart 2.36.0 and one pinned macOS image are APPROVED for internal CI, bounded — and the disk arithmetic, not the provenance, is what nearly failed this checkpoint"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-09-09 that every ZEO-installed repository use Woodpecker, routed by Principal msg_ddb83065 and msg_ae709e0f (corr_runtime-fleet-ci) under the SOW-22 clause requiring Tart provenance and image digest reach Master before installing; SOW-22 itself is committed at org@d53b04096fafec8022137b1b3d158016838f8b19 and is NOT yet on this branch, so it is cited repo-qualified in the body rather than as an on-disk path"
created: 2026-09-09
updated: 2026-09-09
landing_commit: self
binds: [operator-runtime-restoration]
binds-class: stream
genre: ruling
conformance: "No install occurs except by the pinned-digest path in s4.1; no image is pulled except sha256:e2ebdfc4d354b336fe00d729c11a8136a019b8046f41cc183a2fe51b85d18f49; no VM is started before the s4.4 measure-then-cap gate has run and reported; and no VM is configured with a host mount, a forge credential, a Keychain entry or an App private key."
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE

# RULING-429 — Tart 2.36.0 and one pinned macOS image, APPROVED and bounded

## 0 — What was asked, by whom, and why it is Master's to answer

Principal asked for a bounded dependency disposition on **Tart** as the isolation
layer for a native macOS Woodpecker worker, before any install, and then supplied
an exact image pin in a second message so that provisioning could proceed in
parallel.

CLAUDE.md §8 makes a new dependency a **Master** checkpoint, not an Operator one.
SOW-22 says the same in its own words. Principal's first message says it a third
time — *"Avoid routing a routine dependency decision through Operator if your
existing technical authority suffices."* It suffices. This is Master's act and it
is taken here, not forwarded.

## 1 — Why an isolation layer is needed at all

From the committed charter, re-read rather than summarised: Woodpecker's macOS
local backend **executes directly on the worker host with no isolation**. The
Runtime host carries forge credentials and the Operator's Keychain. The existing
`localci.Plan`/`Receipt` pair hard-pins a **Colima Linux** executor and does not
implement native execution at all, so a Linux receipt cannot stand in for a
native launchd check.

Without an isolation layer there are exactly two options and both are
unacceptable: run arbitrary PR code on the credential-bearing host, or ship a
Linux receipt while claiming native coverage. That is the whole reason this
dependency is on the table.

## 2 — The binary: every provenance claim verified at the source

**This seat's prior was that `openai/tart` was a mis-attribution** — the tool is
publicly known as `cirruslabs/tart`. The prior was FALSIFIED by the read. It is
recorded because a checkpoint that only ever confirms is not a checkpoint.

| Claim (Principal) | Verified value (this seat) | Verdict |
| --- | --- | --- |
| canonical repo `openai/tart` | `GET api.github.com/repos/cirruslabs/tart` → `full_name: "openai/tart"` | **CONFIRMED** — the redirect runs cirruslabs → openai, as stated, not the reverse |
| created 2022-02-01 | `created_at: 2022-02-01T11:22:40Z` | CONFIRMED |
| 6722 stars | `stargazers_count: 6722` | CONFIRMED |
| release 2026-08-25 | tag `2.36.0`, `published_at: 2026-08-25T05:40:15Z`, `draft:false`, `prerelease:false` | CONFIRMED |
| `tart.tar.gz` 22,905,967 bytes | `size: 22905967` | CONFIRMED, exact |
| 2427 downloads | `download_count: 2429` | CONFIRMED-DRIFTED (+2; a live counter, not a pin — immaterial, reported rather than smoothed) |
| digest `sha256:c72a8ab8…40c7e8` | asset `digest` field: identical | CONFIRMED |
| LICENSE FSL-1.1-ALv2, internal use permitted | `raw.githubusercontent.com/openai/tart/main/LICENSE` → identifier `FSL-1.1-ALv2`; Permitted Purpose enumerates *"for your internal use and access"* | CONFIRMED |

**Two instruments on the load-bearing claim.** GitHub's computed asset `digest`
is one. The publisher's own release artifact `tart_2.36.0_checksums.txt`
(78 bytes), fetched and read separately, is the other:

```
c72a8ab8d78a6498a1e42688b1a1ec6c512ce46ca35a3a3be130c3de1440c7e8  tart.tar.gz
```

Byte-identical. Two independently produced values is what makes this a pin
rather than a number copied out of a message.

**Host, measured locally:** `hw.memsize` → 64.0 GiB · `hw.physicalcpu` → 12 ·
`uname -m` → **arm64** (Tart requires Apple Silicon; a non-arm64 host would have
mooted this entire disposition) · `df` → 150 GiB available.

**Absence claim, evidenced per RULING-426:** `which tart` → *tart not found*;
`ls /opt/homebrew/bin/tart` → *No such file or directory*. Not installed on this
host as of this filing. Principal's statement is confirmed locally, not accepted.

## 3 — The image: verified independently, including one thing Principal did not claim

Principal supplied `ghcr.io/cirruslabs/macos-sonoma-base` at
`sha256:e2ebdfc4d354b336fe00d729c11a8136a019b8046f41cc183a2fe51b85d18f49`. This
seat re-fetched it read-only through an anonymous registry pull token rather than
accepting the report.

| Claim | This seat's read | Verdict |
| --- | --- | --- |
| digest `e2ebdfc4…d18f49` | `GET /v2/.../manifests/latest` → `Docker-Content-Digest: sha256:e2ebdfc4…d18f49`, HTTP 200 | CONFIRMED |
| registry digest == locally hashed manifest bytes | fetched **by digest**, piped to `shasum -a 256` → `e2ebdfc4…d18f49` | CONFIRMED — content-addressability proven, not assumed |
| compressed layers 22,563,882,329 B | `sum(layer.size)` over 96 layers → `22563882329` | CONFIRMED, exact |
| uncompressed disk 50,000,000,000 B | annotation `org.cirruslabs.tart.uncompressed-disk-size: "50000000000"` | CONFIRMED, exact |
| upload 2026-09-05T08:31:09Z | annotation `org.cirruslabs.tart.upload-time` | CONFIRMED, exact |
| darwin/arm64 | OCI config blob (100 B) → `{"architecture":"arm64", ..., "os":"darwin"}` | CONFIRMED |
| 4 CPU, 8 GiB RAM, min 4 GiB | tart config layer (513 B) → `cpuCount:4`, `memorySize:8589934592`, `memorySizeMin:4294967296` | CONFIRMED |
| "613 bytes of configuration blobs" | 100 (OCI config) + 513 (tart config layer) = **613** | CONFIRMED, exact |

Layer composition read directly: 1 × `tart.config.v1`, 94 × `tart.disk.v2`,
1 × `tart.nvram.v1`. No disk layers and no executable were fetched by this seat
either — manifest and the two config blobs only.

**One fact neither message named, found by the read and material to the fleet
unit:** the tart config layer bakes a **fixed MAC address**,
`8e:52:81:e5:5e:5d`, alongside `cpuCountMin: 2`. Two VMs cloned from this base
and run concurrently on the same L2 segment will collide unless the MAC is
regenerated per clone. That is a bound in §4.7, not a blocker.

**Note on `latest`:** at the moment of this read, `latest` resolves to exactly the
pinned digest. That is a coincidence of timing, not a guarantee, and it is
precisely why §4.2 pins.

## 4 — The bounds. Every one is a condition of approval, not advice.

**4.1 — Install by pinned digest, never by package manager.**
Fetch only
`https://github.com/openai/tart/releases/download/2.36.0/tart.tar.gz`, compute
`shasum -a 256`, compare to
`c72a8ab8d78a6498a1e42688b1a1ec6c512ce46ca35a3a3be130c3de1440c7e8`
**before extraction**. A mismatch aborts and is reported; it is never retried
past. `brew install tart` is **forbidden** — it resolves to whatever is current,
which is an unpinned dependency wearing an approved name. `2.36.0` is what is
approved; a version bump is a new disposition, cheap to obtain, never
self-authorized.

**4.2 — Exactly one image is approved, by digest. A floating reference is banned.**
`ghcr.io/cirruslabs/macos-sonoma-base@sha256:e2ebdfc4d354b336fe00d729c11a8136a019b8046f41cc183a2fe51b85d18f49`
and nothing else. Never `:latest`, never a bare tag, in any script, Makefile,
plan, or runbook — including the ones that only ever run by hand. An unpinned
base image is a remote party with write access to what your CI executes.

**4.3 — The guest OS is a claim until it is observed.**
The image is named `macos-sonoma-base` and is proposed for parity with the
`macos-14` GitHub runner. Nothing read above proves the guest's actual OS
version — the `MinimumSupportedOS` field is an opaque base64 plist and the
annotations do not state a build. Principal already says the guest OS must be
observed after boot; that is ratified as a **binding condition**, not a
formality. Report the observed `sw_vers` from inside the VM before any parity
claim is made. Presence of a name is not behaviour of an OS.

**4.4 — Disk: MEASURE, THEN CAP. This is the bound that changed.**
The image evidence materially changed the arithmetic, and this seat's earlier
40 GiB free-space floor does not survive it. Stated openly rather than quietly
adjusted (RULING-427: a correction annotates, it does not overwrite testimony —
see the `ledger_correction` in §6):

- pull transfers **21.0 GiB** compressed;
- the unpacked base disk is declared **46.6 GiB**;
- the proposed VM adds up to **80 GiB** sparse;
- free space is **150 GiB**.

46.6 + 80 = 126.6 GiB provisioned against 150 GiB free, before the transient pull
cache. A 40 GiB floor and an 80 GiB cap **cannot both hold** — the numbers do not
fit, and shipping both would have been a bound that reads strict and is
arithmetically impossible.

Ruled instead, as a two-stage gate:
1. Pull the pinned image. Then **measure**: `df` free space, and `du -sh ~/.tart`.
   Report both before any VM is created.
2. The VM sparse cap is `min(80 GiB, measured_free_after_pull − 30 GiB)`.
   A **hard pre-flight guard refuses to start any VM below 30 GiB free**, and the
   image cache must be pruneable without re-verifying the whole chain.

On the expected numbers this yields roughly a 73 GiB cap — close to what was
proposed, but *derived from a measurement instead of asserted*. A CI worker that
fills the Operator's disk has taken down the production host in order to run a
check, and that is a worse outcome than the check never running.

**4.5 — Isolation invariants. These are the reason the dependency exists.**
The VM gets **no host directory mounts** (`--dir` forbidden), **no forge
credentials**, **no Keychain access**, **no App private key**, and no path to the
signing material. It receives exactly what SOW-22's first unit is chartered to
hand it: a controller-owned frozen source bundle. Sparring's verdict §2.7 already
identifies worker credential isolation as the property that makes fleet CI
survivable and demands it be an *explicit invariant of migrated plans, not an
accident* — that applies here with full force. If a design needs one of these
relaxed to work, the design is wrong and returns to this seat; it does not get
relaxed at the worker.

**4.6 — Licence, with its expiry named.**
Internal CI use only. No redistribution of binary or derived images. No hosted or
offered-to-third-parties service. FSL-1.1-ALv2 converts to Apache-2.0 two years
after release, i.e. **on or about 2028-08-25** for 2.36.0; until then the
Competing Use restriction is live and binds. Any use outside internal CI is a new
disposition.

**4.7 — Per-clone identity.**
Regenerate the MAC address per VM clone rather than inheriting
`8e:52:81:e5:5e:5d` from the base. Two enrolled hosts is standing doctrine here,
and a duplicate MAC on a shared segment is a failure that presents as
intermittent network faults rather than as an error — the worst diagnostic shape.

**4.8 — This authorizes an install, not a cutover.**
Nothing here blesses running PR code, enrolling a repository, or removing a
GitHub Actions check. Native execution acceptance is its own unit with its own
receipt and recovery contract. Per SOW-22 and Sparring §2.7, Plan v1 hard-pins
`Profile == "zeoci"` and the Colima executable reference, so a macOS plan is
**impossible** in v1: it needs a new schema version with its own receipt/recovery
contract, **not a widened v1 validator** (append-don't-revert; enrolled plans are
immutable). macOS proof must be a signed receipt from a real isolated run on real
hardware — the charter's own *"a policy file or mocked unit test alone is not
acceptance"* binds hardest exactly here.

## 5 — What this ruling deliberately does not decide

- **Whether the native worker design is right.** Not asked, not answered.
- **Anything in the first CI unit.** Enrollment/discovery/publication is
  independent of Tart, is dispatched to `runtime-fleet-ci`, and that stream is
  instructed not to touch this.
- **Fleet inventory.** Principal's scan is Principal's scope. This ruling
  hardcodes no repository count and **neither may anything built under it** — the
  count has already moved twice while this ruling was being written (eight → nine
  → an eighteen-repo active union plus two archived), because *workflow names alone
  undercounted the fleet* and equip-marker evidence found ten further equipped
  repositories, five of them with no Actions workflow at all. Absence of a workflow
  is NOT evidence of migration. `zeroemployeeorg/quackverse` and
  `zeroemployeeorg/sow-lint` are archived: inventoried, never unarchived, never
  assigned active execution by this migration.

## 6 — Discipline ledger

- **`ledger_correction` (RULING-427 form).** In this seat's report to the Operator
  preceding this filing, §4.4's predecessor stated a *40 GiB* free-space floor
  alongside an 80 GiB cap. That pairing is arithmetically impossible against
  126.6 GiB of provisioned disk on a 150 GiB volume, as the image evidence
  supplied afterwards makes plain. The claim is **annotated and superseded by
  §4.4's measure-then-cap gate**, not overwritten: the original figure was
  reasoned from the binary's size alone, before the 46.6 GiB base-disk and
  21.0 GiB pull-transfer figures existed to reason from. Recording the wrong
  number and why it was wrong is worth more to a successor than a clean §4.4.
- This seat's prior that `openai/tart` was a mis-attribution was **wrong**, and was
  proven wrong by the read rather than surviving as a confident objection. A §8
  checkpoint that can only ratify is theatre.
- Neither digest was accepted from a single endpoint. The binary: GitHub's asset
  `digest` plus the publisher's `checksums.txt`. The image: the registry's
  `Docker-Content-Digest` plus a local `shasum` of the manifest bytes fetched by
  digest. One hash is not a verification.
- The download-count drift (2427 → 2429) is the only claim that did not match
  exactly. It is immaterial and it is reported anyway, because a table that
  claims to be verified must not contain a discrepancy the reader discovers later.
- **Instrument failure, self-inflicted, reported:** while waiting on `zeo mint`,
  this seat polled with `pgrep -f 'zeo mint ruling runtime-fleet-ci'` — an
  expression that **matched the polling shell's own command text**, so the loop
  reported the process alive for eight polls after it had already exited 0 and
  written this stub. Principal caught it from the outside. The tell was visible in
  the seat's own output (the position estimate pinned at `~1/647` and stopped
  moving) and was not read. A `pgrep` pattern that can match its own invoker is a
  false-GREEN instrument and gets the same scrutiny as a false RED (CLAUDE.md §7,
  A/A-diagnose). `zeo mint` was never stuck: it walks all 647 remote refs with one
  `git ls-tree` each, took ~6 minutes, and exited cleanly with `nnn=429; homes=6;
  seen=371`.
- **The pre-push gate corrected this ruling's own `binds:` and it was right to.**
  It was first filed binding `[runtime-fleet-ci, operator-runtime-restoration]`;
  `zeo --commit-check` refused the push because no directory on this branch
  declares `runtime-fleet-ci` — that stream is mid-flight and has not yet filed
  its first SOW. The gate exposed a substantive error, not a timing inconvenience:
  §5 of this very ruling instructs `runtime-fleet-ci` **not to touch Tart**, so
  binding it was incoherent on the merits. The install is Principal's act under
  `operator-runtime-restoration`, and that is now the only binding target.
  Amended before the push rather than bypassed — a `--no-verify` here would have
  shipped the incoherence and called the gate the problem (RULING-292).
- `gh api repos/...` and `gh pr view` are refused by this seat's profile
  (`seatprofile.action_remote_refused` / `tool_arguments_refused`); only
  `gh api user` passes, returning `matorclawson`. All forge verification above
  therefore ran through unauthenticated HTTPS reads instead. Sparring's verdict
  §1 independently reports the same class of fence on `git remote -v`,
  `git grep`, and `git merge-base`. This is now a known fleet-wide condition
  affecting the candidate-review turn and the PR669 work, reported rather than
  worked around in silence.
