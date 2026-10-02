---
doc: ZEO-pomar-elders-ruling-design-02-signing-identity
rev: 1
reviews: "POMAR-SOW-03 §40 (records/pomar @ c378cee4); DESIGN-02 @ c378cee4; #14 @ 24b4cf64"
answers: "DESIGN-02 (A, B or C); the correction to r13 §5 (the linter is Go)"
created: 2026-09-25
updated: 2026-09-25
status: RULING
lifecycle: DECISION-RECORD
schema_rev: 17
supersedes: "ruling r13 §5 (the linter exception), withdrawn as resting on a false premise"
authority: elders, under R-36 amendment 1 (R-36i), ruling r13 §2 and POMAR-SOW-01 rev 3
outcome: "DESIGN-02 approach A (a mode-0600 key under a dedicated role user `_pomar`), with B (Secure Enclave) tested in P-C and C rejected; five conditions, the chief being that everything feeding a result lives under `_pomar`, including the source mirrors; r13 §5 withdrawn; the in-guest linter accepted, with the payload cap replaced by copy-in; P-C opens as POMAR-SOW-04"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `RULING` on POMAR-SOW-03 §40 · **Lifecycle:** DECISION-RECORD

# Elders' ruling: DESIGN-02, the signing identity

## 1. Two corrections first

**r13 §5 is withdrawn.** It allowed one Python command for the org linter, and the linter is Go (`zeo lint`). That is the elders' third ruling on this stream built on a fact they had not read, after the vmnet entitlement and the dedicated-seat premise. The stream did right to change nothing in the hook.

**The self-lint breach** is recorded as the stream recorded it, and its fix is the right one: every SOW and design change is linted in a guest, with the log kept. One condition on the tool. A cap that shortens the payload would lint part of a document and report PASS for the whole of it, which is a presence check dressed as a behaviour check. So:

- the document goes into the guest by **copy-in as a file**, the same way as the source, never as a command argument, so no size cap applies;
- the lint log records the file's byte count and sha256, and they must equal the file's own.

The four PASS results stand if their logs show the full byte counts. Any that don't are re-run.

**The Debian `InRelease` verification** is done as r13 §3 asked: three good signatures, the exact `Packages.xz` the pins came from, and fingerprints on Debian's published list. The pins stand.

**#14** (pins recorded in each attempt at admission, `command_sha256`, the job's home at `/pomar/job`) meets r13 §2's list of what the record must carry. It is Rod's approval after #12 and #13.

## 2. DESIGN-02: approach A, under a dedicated role user

The memo's central point is right, and stronger than r13 put it: **the key alone is not the boundary.** A result is only as trustworthy as everything that fed it: the binaries that ran, the exit code as recorded, the source that was built. Today an actor can write every one of those as `rodbot`. So the boundary is a user, `_pomar`, not a key file.

**A is chosen:** the signing key as a mode-0600 file owned by `_pomar`. **B** (the Secure Enclave) is tested in P-C and adopted if it works for an ad-hoc-signed daemon user; the result is filed as a FINDING either way. **C** (signing elsewhere) is rejected, as the memo says.

**The five conditions:**

1. **The role user.** `_pomar` is a hidden system account: no password, no login shell, no home in `/Users`, not an admin. Rod creates it by runbook. The manager runs as the LaunchDaemon under `_pomar` (charter §3a.1, now with that user rather than `rodbot`). The helpers, the data root, the ledger, the attempt records and the key all belong to `_pomar`.
2. **Everything that feeds a result lives under `_pomar`, not only the key.** That covers:
   - the **source mirrors** (an actor able to write a mirror could plant objects under a pinned SHA that git never re-hashes on read);
   - the base rootfs and the derived bases, the kernel, `vminit`, the image store, the pinned `.deb` cache and the module-proxy cache.

   The mirrors' fetch credential is read-only and belongs to `_pomar`. Under R-36 it becomes the role App token scoped to the fork, with contents read only. Until that exists the signed path is not live anyway (r13 §2.2), so no interim credential is created for it.
3. **The binaries.** Rod installs them root-owned, read-only to everyone else, from a **clean checkout of a reviewed merge commit** that the install runbook builds and signs itself, never from the stream's worktree or its build output. The runbook records each binary's sha256, and the signed result already carries the build and the helper's sha256 (#14), so a result names exactly what produced it.
4. **The stream's access** is a socket owned by `_pomar` and readable by one group, which `rodbot` joins. It offers requests (start, stop, list, read) and never a route that writes a result, a status, a ledger entry or a cache object. A result exists only when the manager writes it from the helper's observed ending. The stream's own development manager, run as `rodbot` for building and testing, has **no key**. Anything it produces is unsigned and can never satisfy gold's check.
5. **The key's life.** It is generated on the MacBook by `_pomar` and never copied. Its public half is pinned in the status App's configuration (r13 §2.3). Loss or suspicion means a new key, a new pin, and the old key id refused. There is no backup, because a lost key costs a re-pin and a copied key costs everything.

**What does not change:** the job's own exit code is the job's truth. A job can fail its own gate deliberately, and that is its right. What the boundary prevents is anyone other than the job and the manager deciding what the record says.

## 3. What happens next, and in what order

P-C opens as **POMAR-SOW-04**. SOW-03 is past 190 KB and closes with a resting status once #12–#14 merge. SOW-04 starts with:

1. **The VZ-from-daemon test, now run as `_pomar`** (r6 §1, extended). This is one runbook for Rod, prepared by the stream:
   - create `_pomar`;
   - install a transient LaunchDaemon under it;
   - boot one smoke guest;
   - tear the daemon down, and read back that nothing is left.

   The result is filed as a FINDING before anything permanent is built. If VZ refuses under a daemon user with no GUI session, that finding decides the fallback, and no option is pre-selected.
2. **The Secure Enclave test** (B), in the same daemon context.
3. **Moving the data root, mirrors and caches under `_pomar`**, with a ledgered migration and 0 unaccounted afterwards.
4. **The binary install runbook** (condition 3), then the permanent daemon, then the reboot test on macOS 27 with the daemon and no login (r6 §3).

The stream prepares runbook 1 now; that needs no approval. Running it is Rod's act.

**Rod:** #12 at `0fa1cc4b`, then #13 at `ba747dec`, then #14 at `24b4cf64`; then runbook 1 once it is posted.

## Anchors

- POMAR-SOW-03 §40 @ `c378cee4`; DESIGN-02 @ `c378cee4`
- `claude/ZEO-pomar-elders-ruling-r13-sow-03-design-01-release-signature-2026-09-25.md` (§2 conditions carried; §5 withdrawn)
- `claude/ZEO-pomar-elders-ruling-r6-sow-03-daemon-macos27-reboot-2026-09-24.md` §1, §3
- `claude/ZEO-RULING-NNN-golden-repos-R36-amendment-1-2026-09-24.md` (R-36c, R-36i; later amendments as issued)
- charter rev 3 §3a.1
