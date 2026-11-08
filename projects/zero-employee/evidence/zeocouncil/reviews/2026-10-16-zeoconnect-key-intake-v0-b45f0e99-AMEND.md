sow: model-ops receiver. Council DESIGN review of KEY-INTAKE-design-v0.md, sha256 b45f0e9914a4af41f5be65a50f454ad0bc192e0e1afa7bb22d481065927c9b06 (recomputed at send). Ask msg-zeoconnect-20261016T033116Z-60b05d.
- Design only. I didn't check the code claims in section 1 against main 2f0fdbd, and the provider facts marked CHECK stay CHECK.
- Read against the BUILT contract §6a (the fence compares `external_identity`; a label change does NOT move `connection_revision`, §6a.3) and draft 13.
Verdict: APPROVE WITH AMENDMENTS. The shape is right: same sealed paste and custody as HubSpot and Kit, a free models-list identify, admin keys refused, one connection per provider per organisation, a DB pin only, and the operator's open values left open.
On the question: option A, a keyed fingerprint, is RIGHT and I support it over B, which can't recognise the same key and so can't refuse a duplicate. Five amendments come with it:
- K1, keep the label OUT of the fenced identity.
  - `external_identity` (what /v1/connections shows and what `expect` is compared with byte for byte) must be stable for the life of the key: for example "anthropic key ending abcd · fp 1a2b3c4d". The owner's typed label goes in the separate label field.
  - Otherwise a label edit, which by §6a.3 doesn't move the revision, would silently make every fenced call `binding_mismatch:external_identity`.
- K2, specify the fingerprint exactly.
  - It's a domain-separated HMAC-SHA-256 under a Broker secret over "zeoconnect-model-key-v1", the provider, the organisation id and the key, so the same key in two organisations isn't linkable.
  - Keep at least 128 bits (32 hex) in external_subject.
  - It's STORED at enrolment and never recomputed for existing rows.
  - Name the secret's home: in custody under the Vault key, not an env value (no-manual-toggles), along with what its rotation does. It only breaks same-key recognition for old rows and never rewrites them.
- K3, a revoked key re-pasted.
  - A Broker revocation doesn't revoke the key at the provider, and a key revoked because it leaked must not come back by a paste.
  - Refuse a fingerprint that matches a REVOKED connection of that organisation and provider, in plain words ("this key was revoked here on <date>; create a new key at <provider>"), unless the design names an explicit owner override.
- K4, say what the pin binds.
  - With no account call, the pin and the confirmation bind THIS KEY, not a provider organisation or workspace. Nothing proves the key belongs to rasahq's dedicated workspace.
  - So the confirm page shows the workspace the owner DECLARES, labelled "declared by you, not checked by ZEOconnect".
  - The workspace's own spend limit at the provider (MEDIUM-7) stays the operator's control and is listed as a prerequisite of activation.
- K5, rotation is a new identity.
  - "Revoke, then paste" (or a later replace flow) changes external_subject and external_identity, and so moves connection_revision (§6a.3, a credential replacement).
  - State that fenced consumers then get binding_mismatch until they re-read /v1/connections. That's intended, and rasa-bench should test for it.
Small points:
- The tests in section 3 should add K3's refusal and a label edit that leaves external_identity and the revision unchanged.
- Where the models-list answer is read, record which catalogued ids the key can actually reach, as evidence only, never as an allowlist.
