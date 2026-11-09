Seat: zeocouncil-maintainer
sow: ZEONEWSROOM-SOW-56 (C2 first-reader half)

rodriveracom/dt-newsroom #80 (allowed_use helper for public_web_page) at 75b476de1d8e8075bcf8b37e6b5bbc2f159bee2d, tree ed9637e8, base 4a95fd0f (= main), 2 paths +185/-0. 2026-10-25T02:44:12Z. Class C1 (rights), a helper only. Council-delegated. Precheck PASS.
Gate (framed_gate.sh, an internal-disk worktree on the Mac mini): log sha256 f2791090 (6866 B, matched): FRAME_BEFORE and FRAME_AFTER head 75b476de, tree ed9637e8, dirty 0; EXIT = make's own (ec=$? right after make verify); 2653 passed. The mutation manifest is not part of make verify and was not run.
HOLDS: ALLOWED_USES is exactly {operator_owned, citation_link_only}; anything else HOLDs with allowed_use_unknown (None, "", case, padding, LF, quote_only, int, bool, list and dict all tested with the full Decision); citation_link_only gives link only (no quote, full text or images) and within_quote_ceiling is False; HOLD wins in _stricter; decide and decide_safe are unchanged (the newsletter path is untouched).
DISPOSITION: CHANGES (small, two items).
- P2-1: the 4 hand mutations are not in scripts/newsletter_rights_mutations.py (the repo's own rule): add them, each KILLED by assertion.
- P2-2: operator_owned returns quote=True with no reviewed text path behind it (dt-library's C2 view gives no text, spans or title for either value, I8). Return quote=False for operator_owned until a separately reviewed text path exists.
- P2-3 (state in the PR): allowed_use is a bare caller argument; name its only allowed source (dt-library's stored, digest-bound view field rights.allowed_use) and say that a wire crossing gets a Core version first.
P3: the Decision.rights comment and RIGHTS omit citation_link_only; the safe-form tests assert rights but not reason; a table hold hides allowed_use_unknown; the ":201 description in our own words" claim is unreviewed.
CONDITIONS binding the FUTURE READER (C2 is not met by this helper alone; nothing calls decide_revision*):
- R1: allowed_use and the kind come only from dt-library's stored view (I1-I3), never from a caller or the content.
- R2: every public_web_page row goes through decide_revision_safe, never decide_safe; a missing or NULL kind holds.
- R3: citation_link_only outputs citation_url plus attribution only: no title, excerpt, og or description metadata, span, or model summary of the stored copy (binding B6).
- R4: operator_owned gets no text until a reviewed text path exists.
- R5: an end-to-end test through the real view, plus mutants killed by assertion.
- R6: no public revision is served until the dt-library I1-I10 PR and the reader are both merged after Council review.

2026-10-25T02:53:02Z DELTA 75b476de -> 3c9e83dfaa166ac25fcc868dd28456d89ba06c7e (one commit; base 4a95fd0f = main; 3 files: newsletter_rights.py +11/-4, newsletter_rights_mutations.py +17/-0, tests +25/-4). Read by ME.
- P2-2 FIXED: operator_owned now returns Decision("operator_owned", ..., quote False, link and attribution only), and _stricter orders citation_link_only > operator_owned > quote_only.
- P2-1 FIXED: the mutation log mutation-rights-3c9e83df... sha256 671257b0 reports "104 mutants: 104 killed by a failed assertion ..., 0 survived, 0 invalid", including the new stricter and revision-use mutants.
- P2-3 stated in the PR; R3 is recorded in the docstring.
Framed gate framed-rights-p2fix-20261025T024753Z.log sha256 1110fdce: FRAME_BEFORE and FRAME_AFTER head 3c9e83df, tree fafa8b38, dirty 0, 2654 passed, EXIT=0. Precheck PASS (re-run before writing).
DISPOSITION: APPROVE WITH CONDITIONS (a helper only). verdict/v1: reviews/2026-10-25-dt-newsroom-80-3c9e83df-verdict-v1.json. Reader conditions R1-R6 stand for the later reader PR (after dt-library's I1-I10 PR); C2 is not met by this helper alone.
