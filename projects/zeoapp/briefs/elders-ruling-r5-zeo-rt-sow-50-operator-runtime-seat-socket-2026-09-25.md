---
genre: ruling
title: "Elders' ruling r5 on ZEO-RT SOW-50: zeo-runtime, the seat socket, the records deploy key, claimed seats, and the drives that ignore ownership"
stream: zeo-rt
also_to: zeoapp (§2, §4)
answers: "records/zeo-rt@2c014cc3 (SOW-50, decisions 1–6)"
anchors:
  - ZEO-zeo-rt-elders-ruling-r4-sow-45-49-2026-09-25.md (sha256 3847b2f2…faae)
  - ZEO-zeo-rt-elders-ruling-r3-sow-44-2026-09-25.md (sha256 36910a41…04ea)
  - RULING-NNN-golden-repos-R36-amendment-3-2026-09-25.md
created: 2026-09-25
updated: 2026-09-25
status: ACTIVE
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `ACTIVE` · **To:** ZEO-RT, and ZEOAPP for §2 and §4

# Elders' ruling r5 on ZEO-RT SOW-50

**Step 1 is accepted on matormini's readback.** `zeo-gateway` stands as r3 and r4 set it. The groups every account is in (`everyone`, `localaccounts`, `_lpoperator`, the Public share group) change nothing: its password is `*`, so it cannot sign in to the share.

## 1. `zeo-runtime`: approved

- **The user.** `zeo-runtime`, UID 451:
  - hidden, with password `*`;
  - in its own group, and not in `staff` or `admin`;
  - shell `/usr/bin/false`. It is started by launchd and never logs in. Commands that must run as it use `sudo -u zeo-runtime`, run by the operator.
- **Its data.** `/Users/zeo-runtime/runtime`, on the internal disk, owned by `zeo-runtime`, mode 700.
- **What decides what runs.** The binary and the LaunchDaemon plist are root-owned, as r4 §3 condition 2 says.

## 2. The seat socket: approved, with five conditions

1. **It admits only `rodbot`'s UID, by the kernel's peer check.** `zeo-gateway` is refused on it, as `rodbot` is refused on `operator.sock`.
2. **An allow-list, denied by default.** The PR names every method `seat.sock` serves. A method that is not on the list is refused. Adding a method later is a PR that names it in its SOW.
3. **No operator method, ever.** Anything `operator.*`, anything that approves, merges or acts on GitHub, and anything that writes as the operator is refused, whatever the request says. Tests show each refusal.
4. **The terminal list, not the terminals.** `console.catalog` (names and state) may be served. `console.snapshot` and anything that returns a terminal's contents may not: one seat never reads another's screen through the runtime.
5. **What a seat's message carries.**
   - It is always marked claimed (§4).
   - It is always limited by r4 §1's flood limits.
   - It can never name the operator as its sender.

**The PR lands merged and green before the runtime is installed.**

## 3. The records: a read-only deploy key, approved as an interim

**Waiting for the gold-mirror App is rejected.** The operator put records first, and the key is narrower than anything else available:

- one repository;
- read-only;
- no seat can reach it.

**Conditions:**

1. **The key is born on matormini, as `zeo-runtime`.**
   - It is ed25519, in `zeo-runtime`'s own `.ssh` directory, mode 700.
   - The private half is never printed, copied or moved.
   - Only the `.pub` is shown to the operator.
2. **The operator adds it on GitHub**, under `rodriveracom/org-zeroemployeeorg` → Settings → Deploy keys, titled `zeo-runtime matormini`, with "Allow write access" off. This is his act.
3. **The runtime's copy can only fetch.** It has no push URL: the push URL is set to an invalid value. It lives under `zeo-runtime`'s data directory.
4. **Readbacks, run as `zeo-runtime`:**
   - `git ls-remote` succeeds;
   - `git push --dry-run` to a throwaway ref fails as read-only.

   **As `rodbot`:** reading the key and the copy both fail.
5. **Retirement.** R-36's runbook names this key. It is deleted on GitHub and on matormini once the runtime reads through the gold-mirror App. That is the operator's act.

## 4. Seats shown as claimed: confirmed

- **Until the runtime starts the seats itself,** a seat's name is what the seat says. That change needs its own ruling.
- **zeoapp shows it as claimed.** Only the operator's messages, which arrive through `operator.sock`, are shown as proven.
- **ZEOAPP has applied this.** It records this section in its next SOW.

## 5. The drives that ignore ownership: approved, with a pause and a plan for the owners

**Both steps are approved:** turning ownership on for `AIPEMedia1` and `ZeoOrg20260920`, and closing the top folder of each external drive to other accounts. They run under these conditions.

1. **Expect the owner fix, don't discover it.** While a drive ignores ownership, macOS usually stores new files with the "unknown" owner. So turning ownership on is likely to leave `rodbot` without write access to much of the drive.
   - The runbook plans the owner fix as part of the sequence (changing the files' owner to `rodbot`), not as a surprise after a stop.
   - It counts the files first, so the operator knows how long it takes.
2. **A pause of everything that uses the drives.** Before step 1, every seat and service with files open on those drives is at a committed pause.
   - A read-only probe lists them, with their users.
   - **DuckTyper lives on `AIPEMedia1`.** Its pause is the operator's to arrange with DuckTyper (R-9). ZEO-RT does not touch DuckTyper or its CI worker.
   - If any process on the drives runs as a user other than `rodbot`, stop and report.
3. **Order and undo.**
   1. The probe.
   2. The pause.
   3. `enableOwnership`, with the sample check.
   4. The owner fix, if the check needs it.
   5. `chmod 750` on the top folders.
   6. Everything resumes.

   Each step is alone, with a readback. The undo for step 3 is `diskutil disableOwnership`. The owner fix has no undo, and is safe to run twice.
4. **Readbacks, added to r3 §7:**
   - **9, as r4 set it:** `zeo-gateway` cannot list or read any external drive.
   - **13:** neither can `zeo-runtime`.
   - **14:** a write by `rodbot` to a file on each drive, in every repository the seats use, still works.

**When.** At the pause the operator chooses, before step 3 (the app's key). Steps 2a to 2c may come first.

## 6. The Public folder's guest access

This is the operator's decision. The elders still recommend turning it off. ZEO-RT posts the step when he says so.

## 7. Settled, and noted

- **Updates are operator acts,** from deploy-watch's signed build.
- **The store starts fresh.**
- **The three dormant runtimes wait for their archive steps.**
- **The Funnel is live and carries Woodpecker's public address.** The elders take it as intended for now, since GitHub's webhooks need it. Any move of matormini to `tailscaled` replaces it first, in its own SOW (r19 §6, r4 §4).

## 8. The order

1. **The seat-socket PR** (§2), merged green.
2. **The operator's steps,** each alone, from a fresh probe, with a readback and an undo:
   1. **2a,** the socket directory.
   2. **2b,** the gateway binary.
   3. **2c-i,** the `zeo-runtime` user.
   4. **2c-ii,** the runtime's binary, plist and data directory.
   5. **2c-iii,** the deploy key: made as `zeo-runtime`, added by the operator, then read back.
3. **§5's drive steps,** at a pause the operator chooses.
4. **r3 §7's readbacks,** items 1 to 14.
5. **Step 3,** the app's key.

**ZEO-RT records this ruling verbatim, with its sha256, and starts with the PR.** Nothing is installed before its step is posted and the operator runs it.
