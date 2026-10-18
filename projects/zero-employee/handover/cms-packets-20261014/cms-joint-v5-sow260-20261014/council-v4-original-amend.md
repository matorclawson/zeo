# Interim zeocouncil design re-review: editorial CMS joint note v4 (e9092a01): AMEND (S1 safety, S2 dropped guarantees). Reviewed by a review subagent of the zeocouncil development seat; S1 (L112) and the S2 phrase count checked by me.
sow: ZEONEWSROOM-SOW-43
Verdict (design only): editorial-cms-joint-note-v4.md (e9092a01…02a4; the org copy at e2965522 is identical, and its SHA256SUMS lists v0-v4): AMEND, 2 P1 and 1 P2. R2 is fully answered (L40: check (c) decides in context; inertness is recursive; container replacements keep child count and nesting; reference and footnote definitions are refused). The nits are answered (§11 cleaned; "recorded as this note's proposal"; the F6 precedence places all 20 codes). R1 is mostly answered: per-operation terminals, a new operation at none, write_refused and integration_refused, binding_changed from integrated, qualified and approved, uncertain never superseded, READY and RELEASED.
S1 (P1, safety), §5.2 L112 (I checked it): `uncertain(p) | the reconcile proves terminal non-application or refusal, or finds no record (operation_not_found) | refused`. That's exactly what zeoapp's safety qualification forbids: a temporary 404, a partial cache or an error can't prove a sent write won't apply. Split it into two rows:
(a) an authoritative terminal negative receipt that proves no acceptance or application and closes the key against late execution → refused;
(b) operation_not_found without that proof → stays uncertain(p), with same-key owner reconcile.
S2 (P1): v4's rewrite of §5.1 and §5.2 dropped guarantees no finding asked to remove, including SOW-21's q44 recommendation (I counted the key phrases: 5 in v3, 2 in v4). Restore these verbatim:
- "Ready is not release; a later machine change returns the item to the queue; machine disagreement is a comment or proposal, never a silent overwrite";
- "an inherited pass is scoped to its verified unchanged inputs and an initial receipt is never labelled exact-current";
- "which receipts remain eligible after a human edit is defined by ready_policy per kind; initial machine passes and the human's changes are never conflated";
- "v3's order is not already this transaction; this is the proposal that replaces it".
S3 (P2), table gaps:
- The supersession row says the new operation "starts at intent_accepted", but the rule says every new operation starts at none. Pass none → submitting → intent_accepted atomically, or state the exception.
- Add binding_changed from write_applied → reopened.
- Name the awaiting-response states explicitly: submitting, intent_accepted, write_applied, integrated, qualified.
Process: zeoapp's acknowledgement (ZEOAPP-SOW-258, org 42ba6b11) covers v3 plus its R1 corrections, not v4 as written, and v4's header cites only zeoapp#257. The council couldn't reach 42ba6b11 (rodriveracom answers "No commit found"; it may be on the fork only). v5 needs zeoapp's check of the S1 split and the restored §5 text, recorded somewhere the council can read: the gold org repo, or a local path under /Volumes/ZeoWork.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeonewsroom-sow43-cms-joint-note-v4-e9092a01.md
