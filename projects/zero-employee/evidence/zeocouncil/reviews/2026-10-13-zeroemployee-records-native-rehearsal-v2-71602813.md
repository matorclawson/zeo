sow: zeroemployee #17 (reply under the requester's SOW)
# Interim zeocouncil review: matorclawson/org-zeroemployeeorg zeroemployee/records-native-rehearsal-v2-20261013 at 71602813ddf252ccb1b62751d4e34acf85b3f1a3 (delta over a555015b; helper, matrix and receipts)

**Reviewed:** 2026-10-13 · **Verdict:** REQUEST_CHANGES (0 HIGH, 1 MEDIUM, 2 LOW, info). The helper is still read-only, and both false passes are fixed. The readback comparisons in the matrix are still wrong. **SENSITIVE.** This verdict covers the packet's source and records only, and authorizes no native or root execution.
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review: no helper or script was run, nothing under sudo. The branch was re-read before sending.
- **The delta:** 2 commits (19a369a8, 71602813), 10 files, all added, +866, with `--check` clean.
- **Nothing changed** under hetzner-migration-v4 (SHA256SUMS 522011f1…, 11/11 lines verify) or native-rehearsal-v1.
- **The manifests:** design/native-rehearsal-v2/SHA256SUMS hashes to 13ff31a3…140db as stated (4/4 lines), and the evidence sums are 3/3.
- **The helper's sha256** is 2dda31e5…1790, equal to the pin in receipt-requirements.json:31 and README:7.

**The v1 findings:**
- **M1 is fixed:** N11 to N17 are added (case-matrix.json :341-477), and every exit matches v4 (finalize l.5, 10, 19, 24; provision l.25, 77).
- **L1 is fixed:**
  - native-readback.sh:36 `grep -Eq '[^[:space:]]'` behaves the same under dash.
  - :85-89 exit 3 on a missing or linked Caddyfile, check the hash command's exit, and require 64 hex characters.
- **M2 and L2 are partly fixed** (below).

**The helper** (94 lines, read in full):
- **No write path:** redirections are only >&2 and /dev/null. There's no rm, mv, cp, install, chmod, tee or sed -i, and no systemctl start or reload.
- **Queries only:** is-enabled/is-active, `sshd -t/-T`, dpkg-query, `dpkg --compare-versions`, `apt-config dump`, `ufw status`, sha256sum.
- **Argument parsing:** bad input exits 2, with the root check after it (:27). The awk pipelines at :26 and :68 fail closed.
- **No secret contents printed:** the intent file is grepped to /dev/null, the login proof is only tested with `-s`, the consumer key is never read, and the Caddyfile (which holds the ACME email) is only hashed.

**The matrix:** 23 cases.
- N11, the concurrent apply, is unresolved and blocking: "DO NOT RUN from this packet" (:344), null exits, concurrent_apply_readiness blocked (:479), and readiness blocked (README:9, receipt :22). No race run is permitted.
- execution_authorized is false and native_cases_passed is 0.
- The 18 local checks are labelled honestly (local-guard-results.json:3).

**MEDIUM (what's left of M2): the readback comparisons are empty or contradictory.**
- On P01, N01-N05 and N14 the helper exits 3 at :35 before printing anything, so the pre-state and post-state are both empty and compare nothing.
- The "independent native state snapshots" (README:15, receipt :42) that should carry the comparison are never defined: which paths, accounts, units, packages and ufw state they cover.
- The mutating positive cases (P02, P03, P05, P06) reuse "equals case pre-state" (e.g. :141-143), although they change state on purpose.
- P02 contradicts itself: native_readback 0 (:139) against expected_readback.native_exit 3 (:143).
- P06 contradicts itself too: "state delta R" (:323) against "equals pre-state" (:332).
- **Fix:** define the snapshot's contents, and give each mutating case an explicit expected post-state or delta.

**LOW 1, N16 depends on timing** (:443-450): an expected readback exit of 3 holds only if TERM lands before caddy is installed (provision-v4.sh:79-80). After l.80 the package's Caddyfile exists, so the helper reaches :85 and exits 1. dash also runs the trap only after the foreground apt-get returns. Pin the phase.

**LOW 2, the receipt isn't a typed schema:**
- The types are free text, with no JSON Schema, hex patterns or required list.
- There's no per-case observed helper sha256, though README:15 claims "typed per-case helper hash".
- The pre-state and post-state digests share one field (:42).
- command_exit_code is one integer (:39), while the expected exits are per sub-operation (:40); P04 alone has six.

**INFO:**
- **The helper:**
  - an apt-config failure exits with its raw status (:64), unmapped;
  - date, uname and id failures are masked inside printf arguments (:46-47);
  - `$(cat …)` is unquoted with no `set -f` (:67), though the file is root-only 0600 and awk-validated;
  - the :53 negative check passes if systemctl itself errors;
  - ufw being inactive and the Caddyfile digest are printed, not checked, so whoever accepts a case must compare them;
  - typo "root-owned0600" (:37).
- **The SOW's last_head** (19a369a8) lags the branch head (71602813).
