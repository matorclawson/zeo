---
authority: 'requester-implements: zeo-rt provisions, the council reviews the source, the Architect sequences, the operator approves the preview'
branch: zeonewsroom/records-sow56-20261016
created: 2026-10-16T00:00:00Z
done_when: 'The council-approved app-token caller (PR #53) is merged and wired to a real transport that zeo-rt admitted, and has created the issue 2 HubSpot draft in rasahq with the waiver or proof digest in the draft record, the operator approved the preview, and nothing was sent; and the newsletter inspect/edit/feedback workflow durably binds every draft version and the operator''s final approval: the approved version equals the sent version, any later change invalidates the approval, and send permission remains separately explicit'
genre: sow
issue_first: true
last_head_sow_repo: ea525c53d24f099b502ab2f1d341b9a7dc913be1
last_head_work_repo: b17f00164c9dcb5c8cbf2e46f285f9da3085befb
last_host: matormini
ledger:
  - check: 'merge of PR #53, then close #44 as superseded'
    claim: app-token-draft-caller-source
    commit: 'rodriveracom/dt-newsroom PR #53 @ 23ee62fe414303178723b5dd2c23e0a184b376fd, council APPROVE source only (zc-dn53-23ee-v1), Architect signature and merge pending'
    gate: make verify exit 0 (1118 passed), 61 of 61 mutants killed by a failed assertion with no bytecode cache, mypy --strict on the script; logs under evidence ZEONEWSROOM-SOW-56 with SHA256SUMS
    state: DONE
  - check: zeo-rt names the seat-run route; zeoconnect registers the rasahq app
    claim: app-token-draft-caller-wired
    commit: not started
    gate: 'wiring PR conditions from the council: the durable record of the waiver or proof digest, the real transport and how the token is read, zeo-rt admission, the rasahq ids, the expected-binding fence when zeocore can express it'
    state: PROGRESS
lifecycle: DESIGN-MEMO
"n": 56
open_questions:
  - id: zeonewsroom#56#q104-c5-formats
    q: 'Closed: the root readback and final manifest are dropped with the root registration design.'
    status: RESOLVED
  - id: zeonewsroom#56#q105-approval-origin
    q: 'Closed in code: the caller pins the approval link to a configured bare https origin and /approvals/<id>; the origin value comes from zeoconnect at wiring.'
    status: RESOLVED
  - id: zeonewsroom#56#q106-managed-execution
    q: 'May a seat-run app-token caller invoke through zeo_core, which refuses managed execution? Architect: yes in principle; zeo-rt adapts the refusal.'
    status: OPEN
project: zeonewsroom
requested_by: operator directive 2026-10-19 Architect zeroemployee-newsroom-coverage-1726
restaufwand: 3
rev: g
schema_rev: 17
sow: zeonewsroom
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
status: HELD
supersedes: f
updated: "2026-10-19"
work_repo: rodriveracom/dt-newsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
your_next: Contributor zeroemployee binds exclusive new test file/source tuple with zeonewsroom, implements synthetic fixtures and completes required gates/owner/Council review; no private bodies or application source edits
---

# ZEONEWSROOM-SOW-56: the HubSpot draft caller (rev c: real-run pre-build)

## Rev d: the newsletter edit and approval workflow (2026-10-18)
Architect-assigned amendment, issued by zeo-rt-SOW-735 (exact amendment sha256 88fa78d05b07c351469db59061bd13a6e0865946658c6135d347665329808668), from the operator's decisions-v3 item 4. This SOW additionally covers proposing and implementing the concrete workflow: inspect, edit or give structured feedback, approve the FINAL version, on the best existing surface (HubSpot, zeonewsroom or the zeoapp CMS), with every version, edit, feedback and approval durable and immutable by identity; a direct HubSpot edit is reconciled as that exact version with the checks rerun and the unchecked gaps stated; the approved version equals the version sent; any later change voids the approval; send permission stays separate and explicit. It grants no send or scheduling authority and no second repository. Proposal: `/Volumes/ZeoWork/zeo-evidence/zeonewsroom/stream-a/NEWSLETTER-APPROVAL-FLOW-PROPOSAL-v1-2026-10-18.md`; the Architect accepted its shape (ans_fea9a3f3). Order: (1) the hash-chained ledger and state machine against fakes, (2) the read-back reconcile against a fake until zeoconnect's operation exists, (3) the sender wiring. The `done_when` above now also carries the workflow clause. The older frontmatter comments were dropped by `zeo sow set`.

## Rev c: the real-run pre-build (2026-10-18)
The Architect ruled (zmsg ans_095c31d61683ffe6, 2026-10-18): pre-build the real-run wiring behind injected fakes with no live effects and no tokens; keep it as one local branch and open the PR only when records PR #883 is closed; approve measuring CPU time for the flaky gate timing test, with a mutation proving a slow path still fails. Branch `zeonewsroom/real-run-prebuild-20261018` at 6199d6d holds: (1) the gate timing test on `time.process_time()`; (2) `scripts/hubspot_issue_transport.py`, the real route: zeocore's paired-device session store (Keychain by default, injectable; the flow the Architect named in ans_220268cd, the same one zeofetch uses, for the rasahq application 'newsroom' with a draft-only grant), zeocore's transport with an injected client, a response hook that turns a 401 into `Unauthorized`, which the caller reports as the `unauthorized` outcome with no retry, an unpaired device being `unavailable` before any request, and `real_transport_factory` in the sender; (3) the waiver as an exception (Architect ruling ans_05f03348, after zeoconnect SOW-17 confirmed that ZEOconnect serves no waiver record): there is NO default waiver and the normal path is a dt-proofreader proof; a waiver is valid only when it names an operator decision record for that issue, pinned in code by org path, sha256 and the exact request sha256 and verified by hash (`scripts/hubspot_waiver_records.py`); the issue record carries 'not proofread by dt-proofreader' plus the record id; without a pinned record there is no draft; (4) the council's P3s from #56 (waiver approval id in outcome entries, a main-level waiver test with filled pins, three sender mutants). Mutations: transport 13/0 survived, caller 72/0, sender 97/0, waiver records 19/0; `make verify` exit 0. Evidence: `evidence/zeonewsroom/ZEONEWSROOM-SOW-56/prebuild/` with a SHA256SUMS (logs start with `head: <sha>` where the tool allows).
Contracts cited, not copied: zeoconnect `contract/broker-contract-v1.md` line 283 (Bearer scheme) and line 403 (invoke body), zeoconnect `contract/broker-contract-v1.md` lines 273-278 (the pairing flow), zeocore `zeo_core/integrations/hosted/transport.py` and `pairing.py` (invoke, refresh and save, redirect refusal, the secure store).
Named debt (Architect rulings ans_1c955077 and arch-fence-via-zeocreator-060, 2026-10-18): the expected-binding fence is not wired. It needs zeocore v0.15.0 or later, and `zeocreator==0.5.4` pins zeocore 0.11.0 (`uv lock` fails on 0.24.1). Interim guards: the pinned connector revision and the owner's preview. Trigger: the operator tags zeocreator 0.6.0 (requires zeocore==0.18.0); then pin `zeocreator==0.6.0` and wire the fence. Also not built: the real pin values (the decision record for the issue, its sha256, the records root) and the rasahq ids (after the operator's rasahq registration step); the pairing and owner approval at /device are the operator's steps. Nothing here touched a credential or the network.

## Rev b: what changed (2026-10-18)
The operator decided that the newsroom's identity is its ZEOconnect app token, not a dedicated OS user (Architect decision DECISION-newsroom-identity-is-zeoconnect-app-v1, sha256 2ca74344...). Rev a's route B (root registration, service uid/gid, K1 GID, release.json, hardened entry) is dropped, and the council's approval of the old caller (b0da25a8) does not carry over. The new caller is `scripts/hubspot_draft_app_caller.py` in PR #53: it takes `{"draft": EmailDraft}` validated by zeo_core's model, requires a proof digest or the ruling's waiver "not proofread by dt-proofreader" (in every outcome), pins the connector revision and the approval origin, and believes a confirmed result only when the submitted digest equals the local wire digest. Council rounds zc-dn53-5f99-v1, zc-dn53-5ef0-v1, zc-dn53-76c0-v1 (CHANGES) and zc-dn53-23ee-v1 (APPROVE, source only). Evidence under `projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-56/` with a `SHA256SUMS` (rev b logs at head 23ee62fe; each starts with `head: <sha>`). The rev a logs at 0785f238 are kept as history.

## Rev a (history)

## What exists
- `scripts/hubspot_draft_caller.py` (sha256 01c957568612c2e6ae2f715f50bee13b3c01dd8d173b419837228782ce2a4549), tests (94) and a mutation script (73 mutants). Standard library only. It takes no authority from argv or the environment: a root-owned registration (fixed path, 0440, dedicated group) names the organisation, connection, a fixed occurrence, the private request file and its sha256, the allowed audience lists, the pinned interpreter and the approval origin. It runs one `invoke hubspot.newsletter.create_draft`, never sends or schedules, and prints typed bounded fields only.
- Reviews so far: zeo-rt R1 to R5 (v2), zeo-rt R6 to R9 and the council's P1-1 to P1-3 (verdict zc-zn-caller-b725-src-v1, CHANGES REQUIRED at b72545f9); v3 incorporates all of them.

## Corrections to my own earlier claims
- The first version projected receipt fields (draft_id, email_id) that the Broker does not emit; the Broker returns the confirmed draft in a top-level `result` (remote_id, delivery_state draft, publication_authorization not_authorized, bare-hex digests). v3 follows that map.

## Not done and not claimed
No live run, no install, no PR. The registration group constant is unset on purpose (the caller refuses to run until the packet sets it). The interpreter closure and the root readback are zeo-rt's packet; zeo-rt now specifies a fixed hardened client entry instead of python -m, which v4 will adopt.


## Revision e — deterministic renderer, adapter boundary and SAMPLE round trip

The rendering-owner decision was made by the Architect at2026-10-18T18:47:17Z, msg-architect-arch-render-owner-20261018. Its durable SAME56 revision e is filed NOW (actual receipt time below), following msg-architect-arch-newsroom56-amend-20261019. There is NO backdating: source work on PRs60,61,62 and the roundtrip branch between18:47 and this filing is attributed to the actual18:47decision BEFORE the durable update. Issuance is not a fresh source/gate/merge attestation. Owner reports62nowmerged in msg-zeonewsroom-20261018T235000Z-cb3870; the issuer has not independently executed those source checks or the SAMPLE demo.

Actual latest owner revd preimage: localcommit cd121336496d3726ebf37429297dd1ff143412d8, blob e5a83682dcceabc37abc849829c1373f39fb2c29, branch zeonewsroom/records-sow56c-20261018 in approvednamedrecordscheckout /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom; path projects/zeonewsroom/sow/zeonewsroom/ZEONEWSROOM-SOW-56-route-b-draft-caller.md. Sharedhandoff10062B SHA80546b5218766868c4d9bcedc1e0f0c53f8009cb28ddb4bf310c4f72f36b1189 independently equals the actualGitobject. This preimage is UNPUSHED, held by one-open-records-PR sequencing; it is not on main. OpenrecordsPR914 head666599896f7a83306681a6fa5414e156e97261b2 holds olderrevb app-token text only, notlatestc/d. The staleissuer-local0785/root-C5copy is NOT this successor's base. Preserve all originals/receipts; the complete actualownerbody includingrevb/c/d above is unchanged. Current work_repo rodriveracom/zeonewsroom is the same renamed dt-newsroom repository, not an additional workrepo.

Existing56 now explicitly includes the deterministic newsroom-owned renderer newsroom-md-1 (PR61), its NEWSROOM-SIDE zeoapp adapter/export boundary, inbox/feedback retrieval (PRs61/62), per-item SAMPLE response shape and the one-command SAMPLE round trip on branch zeonewsroom/roundtrip-pr6-20261018 at4ac538eb. The source owner must retain exactfullhead/resource/schema/test/evidence pins in its ordinary review packet; this shortinputpin is not substituted for fresh qualification. App-side source changes in the separate zeoapp repository remain covered by that owner's assignedSOW33, never by widening this56work_repo. Ownership of deterministic rendering rests withzeonewsroom; data/artifact feedback across the boundary does not create a second renderer or permission to execute arbitrarycontent.

The SAMPLE roundtrip must preserve the per-item response shape, artifact identity/revision and digest from export through operator feedback/approval readback. A response for another artifact/revision, changedbytes, malformed/missing/partial item, unavailable transport or later edit must refuse/make the gap explicit rather than claiming acceptance. Keep deterministic renderer output, concrete inspect/edit/feedback behavior and exact-version approval; approval never means sending. Preserve priorapp-token identity, proof/issue-specificwaiver policy, expected-binding-fence debt, managedexecution/openquestions and realtransport/pairing/operator boundaries in originalbody. Do not revive supersededrootregistration or infer any live credential/send/schedule/install/deploy authority from prior code or this amendment.

Acceptance remains actualrequired exact-headfullgate and meaningfulresponse/roundtriprefusal tests through the normal workflow, then Council/Architect source review and an inspectableSAMPLEdemonstration with exactartifact/digest and ownerreadback. No semantic/editorial/liveHubSpotproof, paidprovider, send, activation, serviceinstall or operatorapproval is claimed by issuerfiling. HELD is documentary receiving state only; the existing owner56assignment/progress is not parked or dropped. Owner reconciles its currentrecordsbranch to this exactfile and reports any metadata disagreement beforecarry; no manualissuerbyte edits, duplicate56mint or retroactivegateclaim.

Everynewcommit/PRdescription for this newsroom source includes sow: ZEONEWSROOM-SOW-56. Existingone-ready-PR/ownerrecordsreceiving sequencing remains. All decisions/rulingrequests this amendment records are filed in this SOW chain: yes. ActualdurablefilingUTC: 2026-10-18T23:53:28.772574+00:00


## Same-e canonical repository spelling correction — 2026-10-19

Independent GitHub API read after initialfiling confirms BOTH rodriveracom/dt-newsroom and rodriveracom/zeonewsroom resolve to repositoryID1358566111 with actual canonicalfull_name rodriveracom/dt-newsroom. Preserve the owner's original canonical work_repo spelling rodriveracom/dt-newsroom in this corrected SAME56revision e. The earlier file4a41e25f6 (14532B SHA020b9fafbcd9e570c707f7ff4626a31e5e0eef7d03e2c60b284817d550ca7cce) used the zeonewsroom alias and described a rename; that alias resolves to the SAMErepository, but the canonical-name claim was imprecise and could fail strict literal PR/SOW binding. Keep it immutable as initialfilingevidence, NOT the canonicalcarrytarget. This successor is the exact corrected SAME-e target, no new n/revision/scope/workrepo, migration, backdate or sourceapproval. Original10062B ownerrevd body and all bounded rev-e scope/provenance remain intact. All earlier body statements naming currentwork_repozeonewsroom refer to that alias and are superseded for canonical spelling by this appendix/frontmatter. Prior18:47decision andactual23:53filingtime stay unchanged; this correction is made now, not retrospectively. Actualreceiving andowner/Council exactrecordreview remainpending.


## Same-e merged-source metadata correction — 2026-10-19

Architect msg-architect-arch-sow56-reve-metadata-20261019 directs this bounded correction following owner reconciliation msg-zeonewsroom-20261019T002253Z-3bed2d. The owner agrees with canonical work_repo rodriveracom/dt-newsroom (same repository identity). The round-trip branch reference at4ac538eb in the retained original rev-e narrative is historical, not current work state: source has merged. Reported source head/merge pins are PR60 7012c5cb/deafd441, PR61 9cd6b7fd/6b2acea4, PR62 3969b59d/eba7a366 and PR63 7218d2e7/31c3ae2e. At owner reconciliation PR64 7112659 remained open for Council P3s on63. These are source provenance, never an issuer assertion that gates or SAMPLE acceptance were independently executed. The latest merged work head as reconciled is31c3ae2e59561d1fdb4aff72c53aeb9abe2fce79, now reflected in frontmatter; later movement belongs to owner ordinary records.

Original revd body, original23:53:28Z durable filing and18:47:17Z decision remain unchanged; no backdating. This same56/e add-only correction supersedes0c229be6 as exact receiving target; prior files remain immutable history. No new SOW identity, revision letter, work repository, scope, source approval, send grant or live execution authority is created. Actual receiving remains HELD behind the qualified Ledger04 source PR under the existing lane. All decisions/ruling requests recorded here are filed in this SOW chain: yes.

Independent issuer GitHub read at this correction now verifies PR60–63 head/merge pairs above. It also finds PR64 head711265980305b402a5b80dfbec3312155a82aaff MERGED atb17f00164c9dcb5c8cbf2e46f285f9da3085befb, and main resolves to that exact merge. Thus the owner-reconciled31c3ae2e/open64 state is accurately preserved as the earlier observation, while current frontmatter last_head_work_repo advances to the independently observedb17f0016. This records intervening source provenance only; no gate, native, live, release or operator acceptance is inferred.


## Revision f: application-owned newsletter preprocessing and synthetic validation

sow: ZEONEWSROOM-SOW-56

Authority is direct Architect msg-architect-msg-architect-newsroom56-amend-1630 at 2026-10-19T16:30:51.606568Z. zeonewsroom implements newsletter preprocessing in the single work_repo rodriveracom/dt-newsroom, with scripts and tests, standard-library email first, under the exact parsing-boundary v2 decision below. Synthetic fixtures only. Real bodies are run by dt-library within its actual containment; only counts, hashes and body-free diagnostics return. This is authorized source implementation, not permission for newsroom to inspect or process real private bodies, install dependencies, send a newsletter or alter containment.

Preimage reconciliation: owner ans_d476a7f4d555979a expressly directs the issuer to use its own cumulative filed revision e because the owner's fetched records tree has no current SOW56. Owner holds the original revision d at10062 bytes/SHA80546b5218766868c4d9bcedc1e0f0c53f8009cb28ddb4bf310c4f72f36b1189, which the complete retained e body already preserves. The preimage above is the latest issuer merged-source metadata correction, 17871 bytes. Owner states no additional SOW edits and freezes those until this revision is received. All prior app-token, deterministic rendering, source provenance, version-bound approval, managed-execution and unaccepted consumer obligations remain.

Owner-reported existing source is PR70 at d40f0347823ff0dede5497cf324ed17aeb2569a0, with scripts/newsletter_prepare.py, tests/test_newsletter_prepare.py and scripts/newsletter_prepare_mutations.py. This is provenance of work under the actual16:30 decision before durable amendment, not a new qualification, approval, merge or backdated issuance claim. Normal independent Council source review and actual exact-head required gates remain mandatory; owner freezes actual source/base/evidence. No fresh source tests or private processing run by issuer.

The preprocessing application chooses MIME bodies, prepares HTML, handles concrete publisher layouts and boilerplate, extracts/deduplicates stories and assesses quality while retaining originals for comparison within the permitted consumer custody. Generic conversion remains zeocore/Pandoc; do not move newsletter admission policy or a new extraction/rendering stack into zeocore, substitute engines, or silently equate successful conversion with complete newsletter admission. Standard-library email is first; any demonstrated need for html5lib, tinycss2 or cssselect2 requires the existing Council dependency review before install. Extracted text remains untrusted source data. Conversion failures and admission holds are separate; successful messages proceed independently.

Meaningful synthetic validation must cover MIME/body choice, malformed and missing bodies, normalization and boilerplate boundaries, concrete extraction/completeness limits, provenance/hash preservation, deterministic output, invalid/partial input and failure diagnostics without body leakage. Add targeted mutations that compile and fail the relevant guard assertions; preserve baseline, actual head and raw evidence. Tests cannot claim real-message completeness. Real-message comparison/admission is dt-library's distinct contained consumer acceptance, with body-free return evidence only. Existing source and records WIP/review sequencing applies.

### Binding parsing-boundary v2, verbatim

**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** `ACTIVE` · **Supersedes:** DECISION-newsletter-parsing-stack-v1-2026-10-19.md · **Source:** the operator's message to the Architect at about 11:54 UTC, recorded as binding. Written at 11:55 UTC.

# DECISION: zeocore stays a generic Pandoc integration; newsletter preprocessing, extraction and interpretation live in the consuming application (v2)

## What changed from v1
v1 put a newsletter extraction adapter inside zeocore. The operator corrected the boundary: "my previous recommendation put too much newsletter-specific behavior inside zeocore." The task is to "repair the integration boundary and reuse existing parsers where the application needs them, not build a newsletter parser inside zeocore."

## The layers (binding)
| Layer | Responsibility |
|---|---|
| **zeocore** (`zeocore[pandoc]`) | Reusable Pandoc conversion: typed inputs and outputs, supported options, bounded execution, structured errors and diagnostics |
| **The newsletter application** (zeonewsroom, with dt-library's intake) | Selects email bodies, prepares the HTML, handles publisher layouts, extracts stories, deduplicates, and assesses extraction quality |
| **The editorial workflow** | Admits sources, selects stories, verifies claims, composes the issue |

**Conversion success and newsletter admission are separate outcomes.** A generic converter reports what it converted and its limits. It does not hold an entire newsletter because its HTML contains stylesheets.

## Actions
1. **zeocore:** review the stylesheet rejection in the Pandoc integration, and classify it as one of:
   - an execution-safety restriction: KEEP it;
   - a documented conversion guarantee: document it;
   - newsletter policy that entered the wrong layer: REMOVE it from the library.

   Then:
   - fix the false positive without adding newsletter-specific extraction or admission rules;
   - return conversion results plus explicit diagnostics;
   - document the fidelity limits, including whether CSS-dependent visibility is evaluated. Success never means "matches what an email client displays".
   - Validate with a minimal HTML regression case. Pandoc stays the engine; no new rendering or extraction stack in zeocore.
2. **The application:**
   - preprocessing (MIME body choice, HTML preparation, known boilerplate, recurring publisher formats) uses established Python libraries where needed (standard-library `email`; `html5lib`, `tinycss2` and `cssselect2` only if a need is shown);
   - it supplies prepared content to zeocore and keeps the original for comparison;
   - newsletter completeness is validated in the application, against the actual messages.
3. **zeocore gains only demonstrably reusable primitives.** If several applications need HTML inspection or normalization, that becomes a separate, explicitly configured capability, never an implicit side effect of every conversion.
4. **The batch continues independently:** conversion failures and admission holds are recorded separately, and successful messages proceed.
5. **Unchanged from v1:**
   - holds only for concrete problems;
   - extracted text stays untrusted source data;
   - the counts and the completeness review;
   - new dependencies are checked by the council before install.

## Owners
- **zeocore:** the integration fix, its classification, the diagnostics, the documented limits, and the minimal regression test.
- **zeonewsroom:** the preprocessing and interpretation in the application.
- **dt-library:** the intake, and the library admission it already runs (unchanged unless the operator says otherwise).
- **Council:** reviews the zeocore fix for layering and the application changes.


## Track2 contributor: bounded synthetic newsletter preprocessing tests

Direct Architect msg-architect-msg-architect-zeroemployee-newsroom-coverage-1726
at2026-10-19T17:26:01.806556Z, verbatim:

sow: ZEONEWSROOM-SOW-56. Track 2 contributor coverage: zeroemployee implements the synthetic fixtures and tests for zeonewsroom's newsletter preprocessing in dt-newsroom, as a new-files-only partition that zeonewsroom has agreed; zeonewsroom receives and reviews. Issue it as a same-ID amendment of ZEONEWSROOM-SOW-56 naming zeroemployee as contributor, and send the location to both and me.

This actual same-ID decision replaces the contributor intake request for a separate
new identity. No new SOW number is reserved or invented; Creator zeroemployee-SOW-180
remains separate, with its source checkpoint preserved,179 HELD and178 SHIPPED.
One work_repo is rodriveracom/dt-newsroom (independently observed numeric1358566111).
Contributor zeroemployee/public zeo-site-maintainer implements only the agreed new-file
synthetic fixture/test partition. Receiving maintainer zeonewsroom retains application
implementation ownership and compatibility review; independent Council review remains.

Concrete intake is msg-zeroemployee-zeroemployee-newsletter-test-contribution-actual-intake-20261019-v1,
reporting owner ans_395bee785a0adaaf. PR70 independently observed OPEN at exact
489d4b005929d0e918063452d526bc02bf26d002. Exclusive proposed NEW file is
 tests/test_newsletter_prepare_contribution.py
which was absent404 at that exact head. Bind actual full source base/path/worktree
with the receiving maintainer before editing, and reconcile a moved head or occupied
path rather than overwriting. Proposed isolated worktree is
/Volumes/ZeoWork/zeroemployee/newsletter-preparation-fixtures-20261019 on branch
zeroemployee/newsletter-preparation-fixtures-20261019, own fork matorclawson/dt-newsroom.
The existing human clone with unrelated dirty inbox/roundtrip files stays untouched.

Synthetic SAMPLE fixtures cover mixed prepared/refused/prepared permutations matching
each message alone, so refusal cannot poison a neighbor. Include table layouts,
hidden preheader/padding, footer/unsubscribe, tracking pixel, redirect-looking links,
MJML-style columns/font-size0 wrappers, plaintext digest, hiddenHTML-to-text fallback,
and quoted-printable/base64. Assert expected story text/link counts, body-free
safe diagnostics, identical-byte sourceSHA stability and changed-byte differences.
Assertions must respect the preprocessing contract and documented fidelity limits;
unexpected behavior is a minimal synthetic finding for the maintainer, not permission
to weaken tests or repair implementation outside the agreed partition.

No scripts/newsletter_prepare*.py, existing tests or mutation edits. Existing owner
148tests/140mutants are owner-reported, not contributor work or issuer-reproduced results.
No new dependency/engine/source changes, private96 message bodies, provider/CMS/send,
credentials or Class3 installation. Prepared never means admitted. Conversion,
privacy, admission and held counts remain the separate dt-library contained pipeline.
Do not substitute hand-written consumer output for the required application/Core path.

Acceptance requires meaningful focused synthetic assertions on the actual source head,
then the current required make verify in the supported execution venue, receiving
owner acceptance and independent review through the ordinary PR path. Observed
Makefile verify includes environment/lint/typecheck/test/migration-check/dist-check/
locked-export/doctor; it is not a reduced focused-only gate. Any required verify-ci
PostgreSQL/no-skip gate remains required by that workflow. Reserve resources and
record actual commands/head/log hashes; no run/host/credentials grant is inferred.
Each commit and PR description carries sow: ZEONEWSROOM-SOW-56. Coordinate new file
receiving into existing owner source without a competing overlapping implementation;
this filing claims no code authored, gate PASS, native execution or consumer acceptance.
