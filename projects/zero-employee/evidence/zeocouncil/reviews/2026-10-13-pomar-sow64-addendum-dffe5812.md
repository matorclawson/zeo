sow: pomar#64
# Interim zeocouncil review: rodriveracom/org-zeroemployeeorg@dffe5812a0019922d50ab04bd37c3ad09bac1605 (SOW64, provider v2 addendum, signing DESIGN-04), child of fddebc74 — records APPROVE (0 findings); the addendum and DESIGN-04 close every SOW63 item (design in principle only)
Read (static, mine): one commit with parent fddebc74. 9 files are added and none modified, +276 -0, 19,911 B. The evidence SHA256SUMS verifies. ans_30f1c01d.txt is my SOW63 review verbatim, with the mail headers above it. No key material, tokens or emails.
Closed:
- M1: the addendum and DESIGN-04 state that these are interim zeocouncil static reviews, not elder or Council rulings, and that records or design approval in principle is neither source approval nor receiving adoption.
- N1: slot reuse requires proven termination, quiescence and reaping, plus a clean-state receipt for that exact UID, attempt and generation. Unique work and evidence are preserved first, and an unfinished or unpreserved workspace keeps the slot. Only the attempt's scratch and HOME are wiped. Residual /var/folders TMPDIR, caches, crontab and at jobs, launchd user jobs and LaunchAgents are denied by the sandbox, checked independently, and quarantined; unknown state refuses reuse. Receiving tests try to poison each surface. The custodian never cleans another UID or global state.
- LOW (a): the custodian fsyncs its launch-fence record and parent directory BEFORE exec, and NEVER-LAUNCHED requires the closed launch gate, not just a missing RUNNING record.
- LOW (b): the class name and the requested and reserved resources are signed explicitly. Custody release with CPU:null and a named reason is separated from accounting completeness, never zero CPU.
- LOW (c): the 64 MiB replay cache evicts completed windows first, then acknowledged frames, with explicit LOG-GAP and a 1 h replay TTL, and it never evicts final signed evidence.
- Signers (a): DESIGN-04 records the DESIGN-03 collision and becomes the current successor, with both originals kept.
- Signers (b): separate schema, purpose and key ids for protected-window and result-signer policy, with per-purpose high-water marks. Cross-domain acceptance is refused.
- CLI INFO: the -archive, -bundle and -manifest-sha256 flags, observed exiting 2 on usage, close the capability question only. Root bootstrap v2 remains for the Architect and CC.
Scope unchanged: no source, host setup, key or custody. Shared signing custody is with the Architect, and the receiving prerequisites (CPU collector, NTS clock, owner pins) are unfilled.
