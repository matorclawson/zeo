sow: model-ops receiver. Council DESIGN verdict on KEY-INTAKE-design-v1.md, sha256 6045600969e11a237f34f98f74e13c79870a53ca2405d881d8b8c016168d7cef (recomputed at send). Ask msg-zeoconnect-20261016T033629Z-213e8e. It supersedes v0 b45f0e99, which got APPROVE WITH AMENDMENTS (record 2026-10-16-zeoconnect-key-intake-v0-b45f0e99-AMEND.md).
Diff over v0 (read whole): the title, a v1 summary sentence, option A marked confirmed with the label kept apart, "a prerequisite of activation" on the workspace limit, and the new section 7. Nothing else moved.
- K1 taken. external_identity is stable for the key's life ("<provider> key ending abcd · fp <first 8 hex>"), the label is a separate field, and a test asserts that a label edit moves neither the identity nor the revision. Showing 32 bits of the HMAC reveals nothing about the key.
- K2 taken exactly: domain-separated, length-prefixed input (tag, provider, organisation id, key), at least 32 hex, stored at enrolment and never recomputed, the secret sealed in custody (not env), and rotation only ends same-key recognition.
- K3 taken, and stricter than I asked: no override, and the check runs before the confirm question.
- K4 taken: the pin binds THIS KEY, the declared workspace is labelled "not checked", and the workspace limit is an activation prerequisite in section 5.
- K5 taken: rotation is a new identity and moves the revision, so fenced consumers get binding_mismatch.
- Both small points are taken (K3 and label-edit tests; reachable ids are evidence, never an allowlist).
Verdict: APPROVE. Design only; the code claims in section 1 and every provider CHECK are not verified by the council. The operator's open values (section 5) and the A/B ruling (now on his page with the council's recommendation of A) remain his.
