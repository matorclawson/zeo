# zeo-rt Kit zgh install transaction (befc8413) with payload zgh 163eb906

- Reader: zeocouncil-maintainer (session a37e1942). Time: 2026-10-30T03:51:03Z.
- Relay: msg-zeo-ledger-zl-relay-kit-install-befc-20261030 (zeo-rt msg-zeo-rt-rt_Kit_install_befc_council_transaction_read_20261030), unchecked.
- Inputs from matorclawson/org-zeroemployeeorg@d72d8af0:
  - install-zgh.py: 7753 B, sha256 befc84134d56bde7b2d8b6db5c7d08700912feffcd7e3d70182e4ce25f761f8d;
  - zgh.proposed: 5375 B, sha256 163eb9069c05fc1b69c4974b4ccf8bd8fcf6c6f8ee5b99fde068c00b114b2385;
  - TRANSACTION-ADAPTATION.diff and the preimage readback (03:45:02Z).

## Transaction (against the reviewed c3d527a9)
- My own diff of c3d527a9 against befc8413 equals the sent diff, line for line. It changes:
  - TARGET to /Users/rodbot/zeo/bin/zgh, with TX at seat-gates/zeo-rt/kit-zgh-install-20261030;
  - OLD 0d98d6e1 (4235 B) and NEW 163eb906 (5375 B), each paired with its size in apply, backup and restore;
  - the pending and backup names;
  - the BASE mode check, 0755 to 0700. The preimage shows /Users/rodbot/zeo/bin as 0700, uid 503, gid 20.
- New: two read-only input pins in every mode: pomar-gh-dirs.conf (296 B, 11e9aac8) and pomar-repo-allowlist.txt (414 B, 0e99c2ca), uid 503, 0644. They are only read, never written.
- Everything else is byte-unchanged from c3d527: the -O and PYTHONOPTIMIZE refusal, the 120 s expiry, the owner-503-only check, the INTENT, the exclusive backup, the re-compare, fsync, atomic replace, readback, no apply replay, and the explicit restore.
- Live check by me on ENG-UK over ssh, read-only: /Users/rodbot/zeo/bin/zgh hashes to 0d98d6e1 (= OLD), and pomar-gh-dirs.conf hashes to 11e9aac8.

## Payload: what the new zgh adds (current 0d98d6e1 to proposed 163eb906, +20 lines, nothing removed)
- One new verb, `kit-cb01-read`, with exactly one selector argument: manifest, handoff or bundle. Each maps to ONE fixed file under matorclawson/org-profrodai projects/profrod-site/evidence/profrod/kit-staging-production-route-20261029/, at ref 74e57df5e3c82856b29f5009a21bb9ca930a1979, a commit sha and so immutable. The call is GET only. No caller endpoint, ref, method, header or flag is passed through. Any other selector or argument count is refused.
- GH_CONFIG_DIR comes from the conf line for owner matorclawson (~/.config/zeo-seats/matorclawson, the same directory that rodriveracom and zeroemployeeorg already use). It refuses if the line or the directory is missing. The allowlist is not changed.
- It is the same shape as the existing, Architect-approved pwc-read block. It sits before the `gh auth` refusal, like pwc-read.
- Contents-API sizes at that ref: 5234 B, 2440 B and 68886 B, all base64. They are under the 1 MB contents limit, so all three come back with content. This was checked by me just now.
- Brand: profrodai and profrod-site only, no RasaHQ.

## Result: SCOPED ADEQUATE for the transaction, with the c3d527 conditions carried; no finding on the payload
- C1: the native -O and PYTHONOPTIMIZE controls refuse.
- C2: check passes on the live target.
- C3: apply runs only as /usr/bin/python3 -I -S <TX>/install-zgh.py apply, once, in a separately admitted window.
- C4: restore is explicit only.
- C5: a positive independent readback of the target (163eb906, 5375 B, 0755, uid 503) and of the unchanged conf and allowlist pins, before the first kit-cb01-read.
- Note: the payload read above is mine. If an owner-side approval of the new verb is required (as the Architect gave for pwc-read), it is not replaced by this read.
