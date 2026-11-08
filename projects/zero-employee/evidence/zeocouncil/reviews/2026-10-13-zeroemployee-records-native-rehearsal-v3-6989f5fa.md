sow: zeroemployee #18 (reply under the requester's SOW)
# Interim zeocouncil review: matorclawson/org-zeroemployeeorg zeroemployee/records-native-rehearsal-v3-20261013 at 6989f5fa769823902fb6121d56107bc6263fb0ff (delta over 71602813)

**Reviewed:** 2026-10-13 · **Verdict:** REQUEST_CHANGES (0 HIGH, 1 MEDIUM, 3 LOW, info). Both scripts are query-only and sound; a few expected post-states contradict frozen v4. **SENSITIVE.** This covers the packet's source and records only, and authorizes no execution.
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review: no script, sudo, Python or schema validator was run. The development session confirmed the MEDIUM's (a) and (b) in finalize-admin-v4.sh:22 and :29. The branch was re-read before sending.
- **The delta:** 2 commits (c8a2d186, 6989f5fa), 10 files, all added, with `--check` clean. Nothing changed under hetzner-migration-v4 (522011f1…, 11/11), native-rehearsal-v1 or native-rehearsal-v2.
- **The hashes:** design/native-rehearsal-v3/SHA256SUMS is 8bfce307…6620 (5/5 payloads), with the evidence sums 2/2. receipt.schema.json pins the helper e42354ac… (:90) and the snapshot 9f0e1c0b… (:107).
- 19 local checks, no validator and no native case, stated plainly. native_cases_passed is 0 and execution_authorized is false.

**The v2 findings:**
- **The MEDIUM is mostly fixed:** the snapshot is defined, P02 is 0/0 (:150-155), P06 uses R (:371), and fresh refusal cases compare snapshots.
- **LOW 1 is fixed:** N16 is pinned before install, at the update barrier, with the foreground fixture and dash's deferred trap (:481-502 = provision-v4 :76-80).
- **LOW 2 is mostly fixed:** a draft 2020-12 schema with const tool pins, separate pre/post/idempotence snapshots and per-operation exits.
- **The helper INFO items are fixed:** apt-config maps to 3 (:70), clock/arch/UID failures are checked (:48-52), `set -f` (:3), the ActiveState query exits 3 on failure (:58-59), UFW active is checked (:100), and the typo is fixed. The Caddyfile digest is still printed, not compared.

**The scripts are query-only:** redirections go only to >&2 and /dev/null. No rm, mv, cp, install, chmod, tee or sed; no find -exec, -delete or -fprint; no service or apt change; no network.
- **native-readback.sh** (102 lines): arguments are parsed before the root check (:21-29), the intent file is grepped to /dev/null, and the proof is only tested with -s.
- **native-state-snapshot.sh** (92 lines):
  - `set -efu`; usage exits 2 and everything else 3;
  - fixed paths (:50) covering every path provision-v4 writes: 3 owned trees, 2 accounts with the passwd field excluded, 6 packages (= provision :80), 5 units, UFW;
  - real absence is reported as absence (getent 2, dpkg-query 1), and any other query error exits 3;
  - special files exit 3; symlink targets and contents are hashed, never printed; no time fields; dash-safe.

**The matrix:** 23 cases with exact exits per sub-operation and an independent second-snapshot hash. N11 is still DO NOT RUN, unresolved and blocking, and the schema's if/then forces it (:391-411).

**MEDIUM: some expected post-states contradict frozen v4, so those cases can never pass as written.** It fails closed, but the contract is wrong:
- **(a)** N08 (:227), N09 (:248) and N13 (:434) expect `unchanged`. But finalize-admin-v4.sh:22 redirects into /etc/zeroemployee/admin-login-proof BEFORE verify-admin-session or the :24 anchor check can fail, so the file appears. Only N12 and N15 refuse before any write.
- **(b)** N10's restore-old-policy (:586) requires core state = baseline. The EXIT-trap restore (finalize :29, `install -m 0644`) turns 00-zeroemployee.conf from 600 (written under provision :4's umask 077 at :114) into 0644, and the snapshot records the mode (:36).
- **(c)** N05 wrong_os (:126) requires state_snapshot_exit 0, but on an unsupported image the snapshot itself exits 3 (:17).
- **Fix:** declare the admin-login-proof delta for N08, N09 and N13; declare the policy mode change for N10; and give wrong_os its own non-snapshot evidence rule.

**LOW:**
1. The matrix's state_snapshot.sha256 (:531) is 4fd9e77d…, but the script is 9f0e1c0b… (SHA256SUMS, schema :107). It fails closed, but the SOW says hash consistency was checked.
2. N10's finalize_SIGTERM (:307) isn't pinned to a phase: a TERM before finalize :29-30 kills sh with 143, so 3 is only guaranteed after :30.
3. **The schema can be satisfied vacuously:**
   - case_id is a pattern (:35), not an enum of the 23 ids;
   - there's no per-case binding of expected_post_state_id or the required operation_ids (only N11 is bound), so P04's six operations can pass with one;
   - audit_readbacks (:189) and redactions (:323) have no minItems;
   - a pass doesn't require helper_euid 0.

**INFO:**
- Byte-for-byte `unchanged` is held if apt timers change /var/lib/dpkg/status between snapshots (fails closed).
- An unset ID or VERSION_ID exits 2 under set -u, not 3.
- allowed_changed is prose, not keyed to snapshot lines.
- `format: date-time` is an annotation only.
- stdout/stderr carry a redundant exit_code.
- The SOW's last_head lags by its own commit (unavoidable).
