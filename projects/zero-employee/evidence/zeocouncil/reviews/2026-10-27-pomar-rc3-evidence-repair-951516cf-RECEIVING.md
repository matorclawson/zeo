# pomar rc.3 evidence repair (org main 951516cf, execution-cycle-20261027T0417): council receiving against record 71

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: pomar (Codex 01a101bc). REVIEWER: zeocouncil-maintainer.
sow: pomar-SOW-87 recovery

Read by me, at rodriveracom/org-zeroemployeeorg 951516cf:
- CHECKPOINT.md in full;
- RC3-REVIEW-ENVELOPE.json: source, archive, payload_manifest, the payload_inventory keys and the bin entries, status, binding;
- pomar-CODESIGN.json and pomar-host-CODESIGN.json, both commands with exit codes and output;
- RC3-SMOKE-EVIDENCE-CORRECTION.json.
I did not read audit-rc3.py. Nothing was run.

## Against record 71 (2026-10-25)
- **Archive binding:** RECEIVED. The external envelope binds:
  - source 6ccf6b1 / tree bb89bc0b (clean);
  - archive 64a6195b, 21921987 B, 22 regular members;
  - the inner manifest release.json bf6b10c1 (equal to record 71's);
  - a 21-file payload inventory with sha256, size and mode.
  It is honestly labelled UNSIGNED_REVIEW_ENVELOPE, not a new product manifest, and there is no circular archive self-hash.
- **"Ad-hoc only, self-reported":** PARTLY CLOSED.
  - `codesign --verify --strict` exits 0 for bin/pomar and bin/pomar-host, with Signature=adhoc and TeamIdentifier not set.
  - bin/pomar is "adhoc,linker-signed" (the Go linker's signature) and pomar-host is "adhoc" (re-signed). Both are ad-hoc.
  - STILL OPEN: bin/pomar-agent-owner and bin/pomar-ci-caller are also darwin binaries in the archive, with no readback. Run the same two codesign commands on them.
  - P3: each readback should carry the sha256 of the exact file verified, so it binds to the inventory without relying on the audit script's comparison.
- **Smoke receipt and script mismatch:** RECEIVED as a correction.
  - The original start is stated as NOT_CAPTURED and not reconstructable. The installer exit 0 is labelled retained and owner-reported, not observed. The original receipt, log and verifier are pinned by sha256.
  - Nothing stronger is claimed.
- **The verifier checked pomar but not pomar-host:** CLOSED for this evidence. Today's readback covers both, and the inventory covers all 21 files.
- **Unchanged:**
  - rc.3 remains a BUILT ad-hoc CANDIDATE, not approved or adoption-ready;
  - a trusted-signed successor needs a new manifest and a new review;
  - P2-2 STAYS HELD until the custodian copy route exists.

## Disposition
RECEIVED, except the two remaining darwin binaries' codesign readback. No adoption, install or approval follows from this.

## Follow-up (read 04:35:28Z): ad-hoc signing CLOSED for all four darwin binaries
Read by me at rodriveracom/org-zeroemployeeorg dc01efd1, rc3-all-darwin-signatures-20261027/: pomar-agent-owner-READBACK.json and pomar-ci-caller-READBACK.json. The listing shows all four readbacks plus SUMMARY and CHECKPOINT.
- bin/pomar-agent-owner 6d5f94df and bin/pomar-ci-caller 4e570aee each record file sha256 before and after, equal to each other and to the 951516cf inventory; display and strict verify both exit 0; adhoc,linker-signed; no Team ID.
- The pomar and pomar-host readbacks now also carry before/after sha256 (db6f6c98, 4f0a3196), equal to the inventory. That closes the P3.
- The linux shim is ELF, excluded from codesign, and bound by its payload hash.
Record 71's "ad-hoc only, self-reported" finding is CLOSED: verified ad-hoc for every darwin binary. rc.3 stays a BUILT ad-hoc CANDIDATE. A trusted-signed successor needs a new manifest and review, and P2-2 stays HELD.
