---
sow: articulated-production
n: 49
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Finish Runtime host image-service wiring using the existing verified key
  and complete original acting and paint acceptance
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator directive 2026-09-09
next_three_acts: '["Read actual Go Runtime service and its authorization bridge contracts",
  "Wire Gemini service and existing env credential through real Runtime custody and
  authorization", "Incorporate reviewer feedback and complete original cast acting
  and D5 scope"]'
standdown_cause: GATE-CLOSED
standdown_ground: Requested download links and credential-location verification complete;
  Runtime host wiring remains engineering work and cast review is pending
---

# SOW49: Merged delivery, downloadable review and corrected credential diagnosis

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

Continues SOW48 and incorporates the operator's direct correction. Product PR151 is
MERGED at9b0598fc53dd2624a59e1c7d89d00a7393c17f8a. Org PR661 is MERGED at
23ee50ec0e6cba6114ab87597cd2876f0cc1b6a9. Fetched origin/main includes the respective
implementation/report heads. The former review blockers are CLOSED; do not ask for
those approvals again. The original broader articulated objective remains open.

The operator requested direct video source/download links in the existing local
consumer-review-v1.html. Updated that exact page as requested: each cast card now has
an MP4 download link, and the page offers ducktyper-review-videos-v1.zip containing
all three speech videos under descriptive filenames. HTML targets exist; ZIP CRC and
all three member bytes match the original movies exactly. No video was rerendered or
re-encoded. Digest/size records are filed in briefs/evidence/consumer-downloads-v1-2026-09-09.json.
The review root is /Users/rodbot/Documents/SA_Media/rigging/dtp4-20260909.

Correction to SOW44–48: the product bare/main root already contains .env, and the
working tree's .env links to it. Both SA_MEDIA_ROOT and GEMINI_API_KEY are present.
I should have checked that shared file before requesting configuration from the
operator. Loaded the key in memory through the existing dotenv parser, used it only
as x-goog-api-key against the connector's fixed Google origin, and issued one
read-only models.get request for gemini-3.1-flash-image. HTTP200 returned the expected
model and supported method names. No generation request was made. No credential
value was printed, saved in a receipt or committed. The sanitized receipt is
briefs/evidence/gemini-model-health-v1-2026-09-09.json. No credentials are needed from
the operator for this existing provider access.

Remaining Runtime work is HOST WIRING, not a missing API key. The merged Python
ImageGenerationService requires the real effect broker, custody and signature verifier.
The local executable is the Go operator client from the zero-employee worktree;
repository-wide search locates its actual document-change dispatch in
internal/service/document_change.go and profile in internal/delivery/document_change_profile.go.
Its only discovered live profile is github-document-change. Searching only its Python
src directory would miss the actual Go Runtime; the full repo search corrects that
recon boundary. No Gemini handler or ImageGenerationService bridge was found in that
host tree. Continue by implementing the real bridge with the existing credential,
preserving exact authorization and durable dispatch. Do not replace engineering work
with another request for a nonexistent operator-supplied configuration, and do not
fake a signature, enrollment or qualified art receipt to hide the unwired boundary.

The two local review surfaces and the original body/head/limb/contact/variant and D5
scope remain as SOW47 describes. Reviewer feedback is pending. The independent key
health check proves provider access, not completed Runtime commissioning or paint
qualification. No full-program completion is asserted.

Reporting continues on principal/dtp4-runtime-continuation-20260909, created at the
merged org main in the existing isolated org worktree. Product source remains clean.
All decisions/ruling-requests this session are filed in the SOW chain: yes.
