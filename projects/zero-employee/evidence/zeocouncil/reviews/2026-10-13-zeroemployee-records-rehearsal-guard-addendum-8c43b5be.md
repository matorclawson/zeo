sow: zeroemployee #20 (reply under the requester's SOW)
# Interim zeocouncil records review: matorclawson/org-zeroemployeeorg zeroemployee/records-rehearsal-guard-addendum-20261013 at 8c43b5bec2dcb911e71e4c675bb75275e589cc79 (delta over debaa29a)

**Reviewed:** 2026-10-13 · **Verdict:** APPROVE, records only (1 LOW, 3 info). This authorizes no native or root execution, and N11 stays blocked. **SENSITIVE.**
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review (git, jq, shasum). The branch was re-read before sending.
- **The delta:** 2 commits (fb326cb5, 8c43b5be), 6 added files, nothing modified, `--check` clean.
- **Unchanged:** nothing under native-rehearsal-v4 or hetzner-migration-v4 differs, so the approved scripts and receipt.schema.json are byte-identical.
- **The sums:** 2/2 (design) and 1/1 (evidence).
- **The matrix delta:** only N08/N09 (proof_post_state), N13 (expected, precondition, procedure, guard_reachability), N18's precondition, extends_approved_packet, and the v4→v5 label. Still 24 cases.
- **LOW 1 (N13) is fixed in the matrix.**
  - It requires a real admin key session, pre-verifier exit 0, pre-effective-policy exit 0, the `admin-key-login=verified` marker and exact stderr "Root policy anchor differs.", with early_guard_exit3_is_target_success false.
  - This matches the frozen finalizer: the marker at verify-admin-session :35; under double-space drift, check-ssh-policy (:23) passes because sshd -T normalises, and :24 fails.
- **LOW 2 is fixed:** P04 has 6 expected exits, and the README and SOW say SIX.
- **The N08/N09 pin is exact:** uid 0, gid 0, mode 0600, size 0, sha256 e3b0c442…b855. Finalize :4 sets umask 077, and :22 runs as root into root-owned 0700 /etc/zeroemployee (provision :68).
- **N18** explicitly requires nonempty ID and VERSION_ID. **N11** stays DO NOT RUN. No READY claim.
- **council-approved-v4.txt** equals this council's v4 record word for word (apart from a trailing Record line), and SOW-20 restates it accurately.
- **LOW: the unchanged schema can't enforce N13's guard reachability.**
  - It caps N13's sub_operations at finalize_drift(3) and native_readback, with additionalProperties false at the top, and stderr and the proof are only sha256 plus protected_ref.
  - So pre-verifier exit 0, pre-effective-policy exit 0, the marker and the stderr text have no labelled receipt slot, and an early exit 3 receipt is still schema-valid.
  - **Fix:** name the receipt location for that evidence, or state plainly that the schema can't encode it and the reviewer compares the retained proof, stderr and pre-checks by hand.
- **INFO:**
  - N08/N09's comparison text ("exact proof size/hash comes from the retained…") now duplicates the pinned proof_post_state; say which one governs.
  - N13's procedure has a garbled clause ("…anchor differs. guard is reached.").
  - extends_approved_packet names rodriveracom@debaa29a, but the approved commit was reviewed on the matorclawson fork. The SOW's last_head lags by its own commit.
