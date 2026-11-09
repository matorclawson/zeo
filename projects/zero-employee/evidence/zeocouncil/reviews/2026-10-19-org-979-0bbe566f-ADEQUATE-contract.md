Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-715
Record: rodriveracom/org-zeroemployeeorg #979 at 0bbe566fd1a59825df6426b12d40eac74c0e940b (one commit on 7371cf0a; 2 of the 4 files changed: source-proposal-v1.md +22/-9, conformance-cases-v1.json +62/-9). Checked by the seat at 17:46Z (live head re-read).
Verdict: ADEQUATE as a records contract proposal. M1-M4 of the 7371cf0a record are FIXED.
- M1: cites gold commit c8272386, the authority-clarification-1720.md path, and blob d860b6b1; Council read the blob id on gold and on the fork (equal).
- M2: Runtime-down identity resolution is labelled UNRESOLVED and owner-held (Root, Messenger, ZEOconnect); without the contract, ACK returns ACK_AUTHORITY_UNRESOLVED with no ACK mutation and no native submit. New vector ack_unauthorized_runtime_down_stale_generation (both clients). The positive outage fixture is labelled conditional, with an injected identity result, not a production path.
- M3: "adopted" removed. M4: "until60s" gone (0 matches).
- 69 vectors, 0 executed. Structural only; nothing executed, adopted or accepted by this verdict. Root binds source tuple, ports and lock order separately.
