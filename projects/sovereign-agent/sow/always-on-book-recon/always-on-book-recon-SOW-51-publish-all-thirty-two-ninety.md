---
sow: always-on-book-recon
n: 51
schema_rev: 17
project: sovereign-agent
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: All chapter practicals are remotely durable with passing execution and
  download evidence and verified links in org issue 666
restaufwand: No implementation or distribution remains for this request; protected
  review and classroom observation remain external
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: operator 2026-09-09 implement all self contained ninety minute chapter
  notebooks and publish ticket links
---

# SOW-51: Publish all thirty two ninety minute practical units

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

The implementation and publication work left by SOWs 49 and 50 is complete. Product commit 7260302f2d988ca296662481d8df3ea33dffe58a is contained by origin/master/book-notebooks-20260909. Product PR 97 is https://github.com/profrodai/sovereign-agent/pull/97. The branch is clean. No protected merge was attempted. GitHub's zeo check passed; the Python CI job was still running at this filing. Both required local gate executions passed before publication.

The delivered edition is book/always_on/practicals/ninety-minute-v1: thirty-two student notebooks, two per chapter for all sixteen chapters; thirty-two worked instructor counterparts; matching canonical Markdown for all sixty-four; sixteen teaching guides; chapter and course indices; thirty-two chapter ZIPs and two complete course ZIPs. Each student notebook has a ninety-minute dedicated-work plan, for forty-eight planned hours. Foundations, learner construction, actual runtime connection, fault diagnosis and repair, predictions, progressive hints, retrieval, changed-constraint tasks and saved evidence are included. Unit B can start independently from a visibly labelled supplied reference, or use a validated learner-selected Unit A artifact. The Chapter 2 notebooks and Markdown include the complete Pydantic introduction. The course requires Python 3.14 and Pydantic 2, with no repository clone, prior kernel, model key or supplier account.

The final execution receipt binds all sixty-four notebook and Markdown pairs to their tested hashes. All sixty-four independent fresh-kernel runs and all sixty-four same-kernel repeated runs passed. All sixteen successful Unit A artifacts were selected and consumed in separately started Unit B kernels. Instructor core and additional transfer holdouts passed; untouched student transfer tasks remain EXPECTED_UNFINISHED. Runtime imports were confirmed inside the embedded source root. All sixty-four canonical Markdown conversions reproduced byte-identical notebooks. Thirty-two focused tests passed, including plausible incorrect solutions, fabricated errors and receipts, exact type and mutation checks, missing handoffs, payload provenance and rejected site frontmatter.

The first full repository gate exposed that the existing curriculum checker admitted Jupytext only under the earlier exercise directory. A versioned successor, scripts/verify_curriculum_v2.py, preserves the prior checks and admits only paired practical notebook paths with Jupytext metadata. Counterexamples reject site headers, mixed site/Jupyter headers, unpaired sources and wrong locations. Make and CI now invoke that successor and the practical receipt/archive checks. The original verifier remains preserved.

The first clean-archive onboarding run then exposed five generated src/sovereign_agent.egg-info text files in the embedded payload. Their content changed during installation. The builder now selects support source files from the tracked tree at declared source basis 444c5f6, and generated package metadata is excluded. Every notebook payload was rebuilt; the complete kernel, replay, handoff, parity and archive verification was repeated successfully. This is a repaired packaging defect, not a waived gate.

Final make verify passed: 936 tests in the source workspace and 924 tests in the clean onboarding archive. The archive explicitly skipped twelve existing Git-history/repository checks because it contains no .git; eighteen live tests were deselected in both runs. Format, lint, typecheck, source dependency/budget checks, curriculum, snippets, chapter structure/depth, all companion labs, publication, practical receipts, archives, offline commands and documented clean onboarding all passed. The mandatory pre-push make verify repeated successfully against the committed tree. Logs: /tmp/course-make-verify-v3.log and /tmp/course-product-push-v1.log. The durable notebook receipt and archive manifest are in the published edition.

All 197 published edition files returned HTTP 200 on their first attempt and matched the committed local bytes exactly, covering 130,871,426 downloaded bytes. The full download evidence is retained at evidence/20260909-practicals-downloads-v1.json beside this SOW chain. The complete student ZIP is 14,421,405 bytes with SHA-256 5456bc4852f1aab05c54c02d5782311cb58a20cfcdf1fe7e60c84dc984ee9b68. The instructor ZIP is 29,259,497 bytes with SHA-256 1fd5a266f2a1c849806989c425be1e1d46cc51a2945f31780262e5972b985f4d. All thirty-four archives passed exact membership, byte, integrity, answer-separation and internal-link checks; repository chapter index links also passed.

Org issue https://github.com/rodriveracom/org-zeroemployeeorg/issues/666 now leads with the complete course, both ZIP downloads and a sixteen-row chapter table linking each student notebook, matching Markdown, chapter packs and teaching guide. Every current link pins product commit 7260302f2d988ca296662481d8df3ea33dffe58a, so protected merge and website deployment are not prerequisites for downloading the material. The issue body was reread and matched the submitted text exactly; both student notebook paths occurred once for every chapter. Earlier Chapter 2 editions and the original 404 investigation remain in a historical section. No website deployment claim is made.

Timing remains planned and classroom outcomes remain unobserved. Instructor judgment of explanation quality is not replaced by execution or a numeric proxy, and no computational result claims equivalence to a named author. Offline results do not certify live providers, phone delivery, operating-system containment or supported-host operation. The requested implementation and distribution are complete; protected review and classroom use are the remaining external acts. All decisions and findings this session are filed in the SOW chain: yes.
