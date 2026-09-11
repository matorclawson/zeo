# Cast recovery audit

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HANDOVER

PROVES: 31 published cast ZIPs match GitHub asset SHA256 and pass local CRC checks. Every one of 146 distinct consumer-hub destinations has a recorded archive/member source; 23 unmatched destinations and the hub are preserved in a supplemental ZIP.
PAID-FAILURE: Earlier amended HTML, initial production outputs and receipts were machine-local despite the later source releases being durable.
proven-at: rodriveracom/org-zeroemployeeorg@caf90293cdb4cdea8fae5c6c3c9a70f6e31becbb and rodriveracom/ducktyper@fb4b2b0016d899b5d609c1a5ed6c6414d063d997

Start with `RECOVERY-v1.txt` and `recovery-manifest-v1.json`. SOW120 records the remote code heads and scope. The supplemental asset is `cast-recovery-supplement-v1.zip` on release `quackster-expression-2026-09-11-v1`; its hash is in `supplement-receipt-v1.json`.

To reproduce inventory, first fetch `gh api 'repos/rodriveracom/ducktyper/releases?per_page=100'` into `/tmp/cast-recovery-releases-20260911-v1.json`. Run `audit-releases-v1.py NEW_OUTPUT_DIRECTORY`. It reads local media and remote metadata, compares full ZIP hashes, checks CRCs and hashes all members. `package-supplement-v1.py` uses the recorded 2026-09-11 output directory and refuses an existing archive. Version paths forward for a new snapshot.

The consumer snapshot is retained as bytes and provenance. Use the portable individual release reviews when moving machines; the historical hub expects neighboring source packages. This is not a full filesystem backup or a claim that every exploratory frame was published. No environment secrets or private tool source are included in the media supplement.
