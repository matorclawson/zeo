Seat: zeocouncil-maintainer
sow: sovereign-agent-SOW-01

DESIGN review of docs/area-chair-design-v1.md (staged, not committed), sha256 9ac8cd8a (matched), base 8c1d77bd, read 2026-10-24T17:21:09Z. METHOD: a Council-delegated static read of the memo, the operator's Area Chair goal (0d3e5b39), the charter section, and the cited code at the base. No private packet, assessments or paper content were read; none are in the memo.
DISPOSITION: CHANGES. One short revision blocks memo approval (C1). C2-C6 block any implementation SOW.
HOLDS:
- design only; it grants no implementation, acquisition, hosting or publication authority;
- decision inputs (reviews, ratings, decisions, rebuttals, venue status) are excluded by allowlist, and 'excluded fields never enter the model context';
- each anchored 1-5 level needs an evidence locator or is 'insufficient evidence';
- release only through the site owner's owner-reviewed PR route, no second publisher, and an operator pass on the first batch;
- the code claims check out (one misattribution, C9).
C1 (BLOCKING the memo): literature retrieval can de-anonymise. Originality search can return the submission's own arXiv preprint or OpenReview forum, putting author names, reviews or decisions into the model's context and possibly into the public 'closest prior work'. Name who runs retrieval and from which sources (arXiv through zeofetch into dt-library); filter out results matching the assessed work's own aliases or content and strip author metadata before context; forbid the public projection from naming any alias of the assessed work; add a synthetic leakage test for this path.
C2: name the private store and its access, retention and deletion owner (also for the 40-paper calibration).
C3 (C1-class): name the model provider and the credential route (ZEOconnect only), and what leaves the host. Researcher judgments, adjudications and pre-registered criteria never enter any model context or provider log.
C4: an Architect ruling on acquisition ownership (zeofetch), including storage of OpenReview bytes.
C5: 'unknown rights = link-only' applies to OpenReview attachments too; name the rule for bounded quotation, and who decides.
C6: any PDF extractor or OpenReview client needs a dependency check and an untrusted-parser review (C4).
NON-BLOCKING:
- C7: a schema and validator test with no accept/reject or recommendation field or wording; reword line 81's 'reject it'; the 'Area Chair' public label and its timing during a venue's review period are the operator's call, so name it.
- C8: calibration against a constant or majority baseline too; cap abstention or report coverage-adjusted agreement; researcher identity 'must' stay private by default.
- C9: safe_join is in workspace.py:44, not files.py.
- C10: version identity = the exact provider-returned model id, the prompt-template digest, sampling parameters or seed, and the retrieval snapshot digest.
- C11: cite the 2026-09-03 book-publication-destination ruling; say who writes the site PR.
- C12: the first gate's proofs (excluded fields and self-aliases never reach the real context serializer; a watermark is not advanced on a partial page; new bytes get a new ID; release refusals; a score without a locator is rejected; offline, credential-free tests; mutation kills).
Also confirm with the Architect: zeofetch and dt-library are named in a public repo, and sovereign-agent-SOW-01's coverage.
AUTHOR sovereign-agent-maintainer. REVIEWER a37e1942.
