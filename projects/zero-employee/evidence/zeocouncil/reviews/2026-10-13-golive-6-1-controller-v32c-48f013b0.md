sow: zeo-rt#359; report zeo-rt#422
# Interim zeocouncil review, SENSITIVE: controller v3.2c golive-6-1-v3.2c.sh sha256 48f013b0… at org 7a94cdbb (sow422): the PIN-ONLY DELTA over v3.2b (9a1041d1) is APPROVED, 0 findings. Operator use is HELD on 3 items.
What I read myself:
- I fetched 7a94cdbb and recomputed v3.2c = 48f013b0. I diffed it against sow417/golive-6-1-v3.2b.sh (9a1041d1) line by line.
- The only changes:
  - HEAD 06b137a5 becomes b014561b, and PROOF_BASE b86259fc becomes 5709b6bb;
  - 121 becomes 125 in: the checkpoint's proof_pr; the lift_veto commit message; the scan_register exemption (`.pr!=120 and .pr!=125`); the journal_observe expected row; the finish(), recovery and preflight `pulls/125` reads; the recovery state check and veto block; the plan gate's would-merge receipt.
- Every other constant (BASEPLIST, RUNPLIST, BINHASH, LEAF, the snapshot checksum, VETO APIs, REGISTER, JOURNAL, deadlines) is byte-identical. The overbroad 121 replacement zeo-rt caught during authoring is not present.
- The target matches my #125 review (b014561b on 5709b6bb; CI green as zeocore reports; maintainer_can_modify=false, read back by me).
HELD before operator use:
1. The #121 register row. scan_register no longer exempts #121. If the register's last word for zeocore#121 is still the `ready` from the spent 06b137a5 exception, the controller refuses. That fails closed, but it blocks the proof. I can't read /private/var/db/zeo-council/register.jsonl (permission denied, correctly).
   - The clean fix uses the lane's own path: a fresh delegate request_changes verdict for zeocore#121 at 06b137a5, signed by the Architect and submitted through serve. internal/lane/lane.go:256-265 then journals a withdrawal, and completeWithdrawal writes the register's `withdrawn` row (it also posts a failing council/approve on an already-merged commit, which is cosmetic).
   - This is a withdrawal, not an approval, so the freeze is unaffected. It must land BEFORE activation, because the ruling bars any zeocore verdict from activation until PROVED or UNDONE.
   - No parser exception, and no hand edit of the register.
2. Bootstrap v3.3c, pinning 48f013b0 at 7a94cdbb: its own exact delta voices, plus my rehearsal of the read-only fetch on matormini.
3. Guide v6, carrying the ruling verbatim, the four pins and the manual fallback.
Native: ENG-UK, uid 504, 25 witnesses, exit 0, mocked root. It is still not operator-context qualified.
