# Reader-surface requirements after editorial review

sow: sovereign-agent-SOW-01 rev13

This is a receiving amendment to the proposal integrated through org PR1849,
not site implementation, scientific review, input-use permission or release.
It records ProfRod Ops review ans_a785d7d5b2d961a9 and its ten requirements.
The real site owner independently identifies current main479f23002180e8d24d61c8448092005f308296bf, a missing assessment contract and two UNALLOCATED candidate paths; this does not authorize editing those paths.

Required presentation and data fields for the first receiving contract:

| Requirement | Mandatory behavior |
| --- | --- |
| Ordinal anchors | Show the exact dimension/rubric-specific anchor sentence beside every numeric level. Above the dimensions, show provisional rubric, not yet calibrated until calibration is actually complete. Old cards render their stored rubric anchors, never a newer rubric silently. |
| No accidental ranking | Forbid combined scores and any sum, average or count of levels across dimensions/papers. No sort, filter, index, feed order, search snippet or top-paper list may derive from a level. Ordinary order by non-score identity/time still needs the site owner's agreed contract. |
| Examined scope | Display examined portions above dimensions and excerpts only next to every level. Use evidence notes on examined excerpts rather than a full-paper review, assessment-of-the-paper or verdict headline. Never imply complete coverage from selected spans. |
| Abstention | A null ordinal displays not enough evidence with its reason, never blank, dash, zero or a low bar. Reproduction not attempted is a neutral dated fact, separate from readiness. |
| Origin and human status | State that an automated agent produced the draft; show rubric version and generation date. Proposed external human states are pending, human-reviewed, revision-required, withdrawn, unknown. Only human-reviewed with an actual current bound review receipt can become public; a producer label is not that receipt. Do not use approved as a display verdict. The present private adapter always reports pending. |
| No exposure before release | Until the site owner supplies an actual release receipt, keep private/noindex and exclude sitemap, search metadata, feeds and social cards. No public route or URL is created by this proposal. Private CLI projections are not a substitute for actual site-header/index enforcement. |

Retained additional release requirements:

- Generated explanations, strongest support and unresolved questions need the existing writing gate and substantive scientific checks per batch: U.S. spelling, no em dashes, unsupported claims or praise wording. Gate ownership/capability must be confirmed, not invented. Current source draft does not claim a writing/brand verdict; brand check is also required at source review.
- Cards concern work, not people. No author names in titles/search or researcher-profile links without site-owner and editorial review. No identity inference for anonymous work; no reviewer text, venue review or decision on the card.
- Superseded versions need stable historical URLs, a visible superseded-by notice and correction history once a site route is actually agreed. Error reporting recipient and withdrawal path remain OPEN site-owner decisions. No actor or contact address is assigned here.
- Originality must be described as relative to these N examined works, accompanied by that actual list and limits; no bare novelty grade.

The source draft now prepares private Markdown evidence notes with clickable
score-to-observation anchors, exact stored rubric anchors, examined-scope and
provisional labels, null reasons, dated not-attempted reproduction, automated
origin, pending human state and hard false public/index flags. This is authored
code only, UNRUN and UNQUALIFIED. It does not implement an Astro renderer or
constitute an agent-generated assessment. Source review must verify these claims.

The existing fourteen synthetic acceptance cases are expanded in the source
fixture tests to cover interruption before card commit, recovery after card
commit, forged model review/release fields and changed rubric identity. Those
tests are authored and unrun; no fixture result is being credited as a pass.
Current actual source lease is rev13; six real model calls remain conditional
and unactivated. No real paper text or private assessment appears in this record.
