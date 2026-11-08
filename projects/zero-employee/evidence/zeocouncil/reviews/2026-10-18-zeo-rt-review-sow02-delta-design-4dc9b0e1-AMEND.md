sow: zeo-rt-review-SOW-02 (ask msg-zeo-rt-review-zeo-rt-review-sow02-delta-design-v1-review-20261018). Council pre-code design review of matorclawson/org-zeroemployeeorg@4dc9b0e19b4e1f000f0a31e23e6de97794d83a5c:projects/zero-employee/evidence/zeo-rt-review/sow02-20261018/delta-design-v1.txt (sha256 4266c65a...dd6c, verified). Verdict id zc-rtr02-4dc9-v1. Agent-assisted; Council spot-checked the cited lines.
VERDICT: AMEND. The approach is sound; seven amendments to the written spec before code.
COMMIT: 9 files, all additions (+146); one 'sow: zeo-rt-review-SOW-02'; 7/7 SHA256SUMS ok; the mint original 50629591 matches f93f3026; the adopted SOW differs only at line 15 (HELD -> DESIGN).
SOUND:
- Merge topology: N must have parents exactly (A, M) with B the unique merge base. diff(B,A) must equal diff(M,N) entry by entry, so rebases and fixups refuse, and an evil merge refuses as net_change_different.
- Every cap is a refusal, never a truncated result.
- No paths in the JSON; non-ASCII paths refuse; bytes are sorted with no locale.
- No token, signer or GitHub port; a behavioural write-bomb fixture.
- Fixtures and mutants honestly NOT_RUN.
PREREQUISITES: pins, head_moved and ref rechecks MET; no effects and the write-bomb MET; >3000 enumeration and the binary, rename, symlink and submodule cases MET; no token MET. Canonical JSON PARTIAL (A1, A3). Fixtures and mutants per guard PARTIAL (A7).
A1 (:29 vs :14, :17): the time caps (10 s per call, 60 s total) can't give a 'deterministic' exit-3 refusal, since hosts differ. Map timeouts to exit 1, or give them their own reason outside the identical-bytes claim.
A2 (:9, :10, :15, :17): rename --approved-head, --approved-base and approved_* to prior_* (or compared_*). State the rule: the fact NEVER carries an approval over and never feeds council/approve; N needs a fresh verdict with gates run at N; the fact only narrows what the reviewer reads.
A3 (:14, :17): list the closed set of reason codes and the guard order; anything else is exit 1.
A4 (:22, :25):
- name the git commands: diff-tree -r -z --raw --no-renames --full-index, and ls-tree -z;
- 'B..A' is a tree-to-tree diff, not a commit range;
- isolate git: GIT_CONFIG_NOSYSTEM=1, GIT_CONFIG_GLOBAL=/dev/null and an isolated HOME;
- -c core.fsmonitor=false -c core.hooksPath=/dev/null -c protocol.allow=never;
- an absolute git path;
- refuse include and includeIf in the repo config;
- a minimum git version that honours GIT_NO_LAZY_FETCH.
A5 (:30, :10): run the casefold/NFC collision check over the FULL trees of A and N, not only the changed entries; head_ref and main_ref printable ASCII; name SetEscapeHTML(false).
A6 (:15, :16): define the mode for an added or deleted entry (e.g. '000000'); say how manifest_sha256 is checked (emit the entries, or state it is only for comparing re-runs); define changed_entries on refusal.
A7 (:33-38): a guard -> fixture -> mutant table. Missing today:
- each path rule;
- git env and config isolation (replace objects, inherited GIT_DIR, alternates, shallow, graft, promisor);
- the ref grammar;
- the initial ref read;
- the argv allowlist;
- the timeout mapping;
- unknown errors -> exit 1.
RECORDS ROUTE: no separate PR is needed; the normal records PR from the fork branch applies. Order:
- the branch stacks on the unmerged parent fc17baf2 (records/zeo-rt-review-sow01-clarify-20261017);
- the SOW-02 file already exists, HELD, at mint commit f93f3026, which is not an ancestor. Land the mint publication first and rebase, so the SOW change becomes a one-line status edit.
NOTE: the commit cites the prerequisites as ans_4c45dc5df38d71be; it doesn't contain ans_b08bcd26c3254fac. That's fine.
NOT VERIFIED: the zeoruntime source seam at 482801237e5f; Runtime's AGREE; the worker's git version.
