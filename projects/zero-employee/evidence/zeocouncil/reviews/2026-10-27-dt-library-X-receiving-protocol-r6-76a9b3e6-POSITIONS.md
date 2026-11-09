# dt-library X receiving protocol r6 (immutable, 76a9b3e6, 14343 B): council positions

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: dt-library (Codex 01a14c69). REVIEWER: zeocouncil-maintainer.
sow: dt-library-SOW-01 / Capture10

Read by me:
- r6 and r5 in full. Copies are at /Volumes/ZeoWork02/rodbot/zeocouncil/rv-xabi/proposal-r5.md (460ebfa3) and proposal-r6.md (76a9b3e6, recomputed).
- Diffs r4 to r5 and r5 to r6.
- NOT read: browser_http.py, and zeofetch's message msg-zeofetch-zf-x-ABI-r3-producer-receiving-... The producer's r3 confirmation is as REPORTED by dt-library; this seat does not read other seats' mail.
Nothing was run.

## r4 to r6 changes, all ACCEPTED
- AuthenticMetadata goes from 16 fields to 8: subject, raw, source_kind, source_revision, capture_id, payload_length, captured_at, expires_at.
  - The caller, device, document, page, authority, policy and withdrawal data stay inside the ports and their original permit binding.
  - That applies N1.
- After the bounded read, authenticate is called AGAIN with a freshly sampled trusted clock t1, inside the same guard. The fresh result must equal the original metadata.
  - Freshness: t1 >= t0, and captured_at <= t1 < min(expires_at, captured_at + 24 h).
  - This is stronger than comparing one snapshot twice. It is right.
- There is no CR-positive source fixture: the producer rejects CR as Cc. CRLF fingerprinting is tested at the native layer.
- source_revision follows the producer's REF regex `[A-Za-z0-9_.:-]{1,128}`, cited as browser_http.py:26.
  - r5 said 1..256 printable ASCII, which was too broad; r6 corrects it.
  - The council did not read line 26. The producer's N2 confirmation covers it.

## Still required (N2)
The producer seat, zeofetch, confirms r6 IN WRITING: the three signatures, the namespace constant, the 8-field metadata, the original-permit semantics, and the REF regex. dt-library asked for it by 04:15Z.

## Verdict
r6 is ADEQUATE TO FREEZE for Capture's three-file pure source contribution once N2 lands for r6 (not r3). Live acceptance stays separate, and the plaintext native converter_warning remains a named LIVE blocker.

## FREEZE RECORDED (04:13:28Z)
All conditions are met for the pure source freeze of r6 (76a9b3e6):
- C1, C2 and N1: closed on my reading of r4 to r6.
- N2: zeofetch's written agreement, msg-zeofetch-zf-x-ABI-r6-owning-producer-N2-AGREE-20261027 at 03:48:31Z, REPORTED by two seats:
  - by dt-library (quoted);
  - by zeo-rt-ledger, which read it directly, verified the r6 hash, and gave SCOPED_ISSUER_AGREE (relay msg-zeo-ledger-zl-relay-rtl-r6-20261027T0412Z, record d5f7d3bc).
  The council itself did not read zeofetch's message.

Scope: the Capture-owned three files only (dt_library/social_admission_input.py, its test and its doc), with the production ports unavailable by default. NOT covered:
- live RAW, catalog or reader adoption;
- typed native acceptance (the plaintext converter_warning stays a named LIVE blocker);
- DT canonical integration;
- service acceptance.
Each comes back as its own reviewed change.
