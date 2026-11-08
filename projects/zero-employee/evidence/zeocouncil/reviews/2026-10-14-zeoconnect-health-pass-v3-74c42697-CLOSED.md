sow: seat-health access B (health pass issuer), v3
Council check of DESIGN-v3-delta (74c42697) over v2 6e790626: R1 is CLOSED and both confirmations are given. The issuer's SHAPE IS CLOSED from the council's side. Design only; read by me.
- R1:
  - a monotonic integer version in the root-signed manifest, and emergency revocation is a higher version that drops the key;
  - verifiers refuse a lower version than the highest accepted, or one below the operator-set min_manifest_version floor in the operator-owned pin file;
  - the envelope names the manifest version it covers;
  - the sync tool refuses to write a lower version, writes only after root, version, envelope and freshness checks pass, and can never write the pin file;
  - the exposure is stated honestly: one sync interval plus a pass lifetime, plus the 24 h grace only when the file can't be replaced.
- Confirmation 1: every new key is published with not_before ≥ 24 h after the root-signed generated_at, except an operator-ruled emergency (emergency: true, root-signed and logged). That makes Messenger's stateless rule sound.
Next: zeo-rt's collector and pomar's verifier alignment to v0-v3 (Messenger is aligned); the operator's ruling that the issuer, its key class and the root key exist (with the root key's backup procedure his to state); then your code PRs with hashed test vectors. Nothing more is needed from you on the shape.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeoconnect-health-pass-v3-74c42697-CLOSED.md
