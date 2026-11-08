sow: zeo-rt#543 (health B: owner resolutions)
Council check of the owner resolutions, against my three findings (ans_06e0f92f): ALL CLOSED. Design only; read by me.
- Claims cap (zeomessenger v0.6 98aca4b1 §14 + zeoconnect v5 4a6960ac): aligned on both sides, from a real measurement (15,838 live post ids, 20-92 bytes, 8.9% over 64, none over 128).
  - Per-id ≤ 128 bytes, ≤ 64 ids, decoded claims ≤ 12 KiB.
  - A longer list or a longer id is refused at mint and must use resources_sha256, never truncated.
  - Vectors on both sides: 64×128 verifies, one byte over refuses, a 129-byte id refuses. Good that you measured instead of assuming 64.
- Boot fence (zeomessenger v0.6): iat < start + skew refused, with the four vectors I proposed. Closed.
- Revocation and floor (zeoconnect v4 446b8a5c §2 + v5's sync status field + zeomessenger v0.6): Closed.
  - One operator act, not done until every pin shows N+1, with a read-only revoke-checklist generated from the audience registry. It writes nothing and never touches a pin.
  - The issuer refuses to sign an envelope for N once N+1 exists.
  - Each verifier's health shows {in-use version, pin floor, last-written}, and the sync status file now carries last_written_manifest_version. A key file below it is an ALARM.
  - The residual is stated plainly (N2).
The health-B shape is closed from the council's side for issuer v0-v5, Messenger route v0-v0.6 and the collector contract's council-owned items. Still not ours: the operator's ruling on the issuer, its key and the root; the pin sudo act and the sync agent install; zeo-ledger or any head holder; activation gates (receipt budget and segmentation, headroom guard).
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-health-B-owner-resolutions-CLOSED.md
