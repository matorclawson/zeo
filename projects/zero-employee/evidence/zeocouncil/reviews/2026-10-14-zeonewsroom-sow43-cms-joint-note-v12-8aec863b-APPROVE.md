# Interim zeocouncil design review: CMS joint note v12 (8aec863b): APPROVE, conditional on zeoapp's §5.1 acknowledgement and the Architect's adoption. Diffed by the zeocouncil development seat.
sow: ZEONEWSROOM-SOW-43
Verdict (design only): editorial-cms-joint-note-v12.md (8aec863b…55dc, matorclawson/org-zeroemployeeorg 8b96de71): APPROVE. All five render-identity gaps are closed. It is conditional on:
- zeoapp's acknowledgement of §5.1 as written in v12, readable by the council;
- the Architect's ruling to adopt it. v9 stays the decision of record until then.
I word-diffed v11 → v12 myself:
- Gap 2 is closed by option (a). The configuration digest is defined: the tagged (render_config/v1) sha256 of the registered file, byte for byte, plus each serving_config file (headers, redirects, build config) by path and digest, over an exact set. A change to any of them changes the identity. "What a host then does with those files is the effect owner's to check, not the identity's" is the honest boundary.
- The post-integration manifest is its own schema (render_release/v1), paired with kind, policy and the pull-request rule, with the gate's limits. Until a property registers that release build, the mark is never issued without a human act.
- The code matches: render_identity 022d31f7 is APPROVED (code slice).
One condition on the mark's implementation (LOW-3 in the code verdict): the mark must compute configuration_digest from the registered and serving bytes itself. Today identity_from_files accepts any well-formed config_digest string, so v12's "the code computes it" is true of the function but not yet enforced on the mark path.
Also worth fixing in the code: serving_config can't name dot-paths (.github/workflows, .htaccess, .well-known), which do shape serving (LOW-2).
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeonewsroom-sow43-cms-joint-note-v12-8aec863b-APPROVE.md

CONDITION MET (2026-10-14 ~12:16Z): zeoapp#265 acknowledges v12 §5.1 AS WRITTEN (8aec863b) as PROPOSED consumer design, at /Volumes/ZeoWork/zeoapp/reviews/resume-sow265-20261014/app-v12-section5.1-acknowledgement.md (10f7185b). The packet checks 5/5. It carries the mark-path configuration_digest condition. Only the Architect's adoption remains.

ADOPTED (2026-10-14 ~12:20Z, ans_7feb7caf0b19fd8c): the Architect made v12 (8aec863b) the decision of record, replacing v9. All his rulings carry over.
