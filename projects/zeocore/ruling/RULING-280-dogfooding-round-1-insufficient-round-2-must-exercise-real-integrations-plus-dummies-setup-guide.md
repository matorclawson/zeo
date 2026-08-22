---
ruling: "280"
title: "Round 1 of zeocore dogfooding (RULING-279, quackverse-dogfooding-SOW-02) shipped
  and was independently re-verified working -- but the operator's own direct review
  judged it insufficient: both rebuilt apps (data_cleaning over local CSV/polars,
  metrics_tracker over local DuckDB) touch NONE of zeocore's real integration surface
  (zeo_core.integrations.google.drive/mail/calendar, github, llms, notion, pandoc) and
  therefore do not showcase what makes zeocore worth adopting over writing the same
  logic as plain functions. Operator's own words: 'What we have is extremely basic and
  does not really showcase anything that zeocore can do.' Separately, the operator named
  a second, real gap: no setup guide exists for a first-time user (where to put
  credentials, how to install, how to run) -- confirmed true by direct inspection, the
  current README/.env.example assume a reader who already knows the shape of a Google
  OAuth flow. RULING (this filing): round 1's work is NOT reverted or discarded -- it
  remains real, verified, working code and a real, useful teaching artifact for
  zeocore's basic tool-authoring pattern -- but round 2 is chartered as ADDITIVE
  scope, not a fix to round 1: at least one real external-integration-backed capability
  (Google Drive file download/upload confirmed as a real, existing zeo_core surface;
  Google Sheets confirmed NOT to have a dedicated zeo_core API today, a real finding
  named explicitly, not assumed) plus a genuine beginner setup guide, both owed before
  this dogfooding initiative can be considered representative of zeocore's real value."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "operator directive, 2026-08-17, direct to Master, immediately after
  RULING-279/quackverse-dogfooding-SOW-02's own independently-verified closeout: the
  apps must use real zeocore integration features (named examples: download a
  spreadsheet from Google Drive or Google Sheets, manipulate it), and a dummies-level
  setup guide is owed (where to put keys, how to install, how to run) -- operator is
  ending this session, instructed Master to file the SOWs/rulings a successor session
  needs to continue cold, without re-deriving this context."
created: 2026-08-17
updated: 2026-08-17
landing_commit: self
binds: [quackverse-dogfooding]
genre: ruling
conformance: "quackverse-dogfooding-CHARTER-02 exists, assigns round 2's concrete scope
  (a real Drive-backed tool wired into one of the two existing apps or a new third app,
  plus a GETTING-STARTED.md/SETUP.md walking a first-time user through Google Cloud
  OAuth client setup end to end); round 1's own two design forks (DESIGN-01 repo
  structure, DESIGN-02 secrets/config pattern) are re-read and explicitly re-scoped in
  the charter given round 2's real OAuth-credential surface, since DESIGN-02 in
  particular was reasoned against round 1's own placeholder-only secrets surface and
  that reasoning's premise changes once real OAuth credentials are genuinely needed."
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other
  project's counter."
---

# RULING-280 — dogfooding round 1 insufficient; round 2 must exercise real integrations plus a dummies setup guide

## 0 — what prompted this, read in order by a successor session

1. `RULING-279` chartered dogfooding round 1: rebuild `agency-data-onboarding-kit` and
   `business-transformation-tracker` as zeocore-powered apps in
   `zeroemployeeorg/zeocore-examples`.
2. `quackverse-dogfooding-SOW-02` recorded round 1 shipped — Master independently
   re-verified the highest-stakes claims personally (fresh clone, fresh venv, real PyPI
   `zeocore` dependency confirmed via `zeo_core.__file__` resolving into the fresh
   venv's own site-packages; the original `business-transformation-tracker` bug
   independently reproduced against the real live source of that repo via `WebFetch`,
   then confirmed genuinely closed by writing and running an independent pydantic
   validation test, not trusting the stream's own demo script). **This verification was
   real and the code genuinely works** — round 1 is not being reverted or judged
   dishonest.
3. The operator reviewed round 1 directly and judged it insufficient on two counts,
   **both confirmed true by Master before this ruling, not merely relayed**:
   - **No real zeocore integration is exercised.** `apps/data_cleaning` reads/writes
     local CSV via `polars`; `apps/metrics_tracker` reads/writes a local DuckDB file.
     Neither touches `zeo_core.integrations.*` at all — confirmed via
     `grep -rn "zeo_core.integrations" apps/` in the round-1 repo returning zero hits.
     A reader evaluating "why would I use zeocore instead of writing this as plain
     Python functions" gets no answer from either app, because neither app's own
     REASON for existing (typed request/response, validated boundary) required
     zeocore's integrations layer at all — the round-1 apps prove zeocore's
     `BaseZeoTool`/`CapabilityResult` pattern works, but not that zeocore's actual
     integration surface (the thing that differentiates it from "just use pydantic
     directly") works or is pleasant to use.
   - **No beginner setup guide exists.** Confirmed by direct inspection: the round-1
     `README.md` and `.env.example` both assume a reader who already understands the
     shape of a Google OAuth installed-app flow (`client_secrets_file`,
     `credentials_file`, a Google Cloud Console project) — reasonable for round 1,
     since neither app actually needed real credentials for its own dummy-data demo
     path, but genuinely insufficient once round 2 adds a real integration that DOES
     need them.

## 1 — verified before ruling: what zeocore's real integration surface actually offers

Read directly against live `zeocore` source (not assumed from the package name or
README prose alone), so a successor session inherits an accurate starting point rather
than a guess:

- **Google Drive: real, substantial API surface exists.**
  `zeo_core.integrations.google.drive.service.GoogleDriveService` has real, callable
  methods: `download_file`, `upload_file`, `list_files`, `create_folder`,
  `set_file_permissions`, `get_sharing_link`, `delete_file`, `get_file_info` (confirmed
  via direct read of `service.py`'s own method list, `src/zeo_core/integrations/google/
  drive/service.py`). Auth is a real Google OAuth installed-app flow
  (`GoogleAuthProvider`, `client_secrets_file` + `credentials_file`, standard
  `https://www.googleapis.com/auth/drive*` scopes) — NOT a simple API key. A successor
  session's setup guide must walk through actual Google Cloud Console OAuth client
  creation, not gloss over it as "paste a key here."
- **Google Sheets: NO dedicated `zeo_core` API exists today.** Confirmed via
  `grep -rl "sheets\|Sheets" src/zeo_core/integrations/google/` returning zero hits —
  the operator's own example ("download a spreadsheet from Google Drive or from Google
  Sheets") is only half-supported by zeocore as it stands: a spreadsheet FILE (e.g. an
  `.xlsx`/Google-Sheets-exported-as-CSV) can be downloaded via `GoogleDriveService.
  download_file` today, but manipulating a LIVE Google Sheet via the Sheets API
  (reading/writing specific cell ranges without a full file download/upload round-trip)
  has no existing zeocore wrapper. **This is itself a real finding, not a gap to paper
  over** — named explicitly here so round 2 either (a) builds the dogfood app around
  Drive's real file-download/upload capability (fully supported today, no new zeocore
  code needed), or (b) treats "does zeocore need a Sheets integration" as its own
  genuine question, worth a `design/` filing before deciding to build one inside this
  dogfooding initiative versus treating it as separate zeocore-library feature work.
- **Other real integration surfaces exist** (confirmed present, not exhaustively read
  this session): `zeo_core.integrations.google.mail`, `.calendar`, `.github`, `.llms`,
  `.notion`, `.pandoc` — any of these are equally valid round-2 candidates if a
  successor session judges one a better fit than Drive; this ruling does not mandate
  Drive specifically, only that SOME real integration gets exercised.

## 2 — the ruling: round 2 is additive, not corrective; scope named below

**Round 1's own work stands, unmodified.** It is a real, verified, working
demonstration of zeocore's core tool-authoring pattern (`BaseZeoTool`, typed pydantic
requests, `CapabilityResult`) and a real, concrete proof that typed validation prevents
a real bug class (the `business-transformation-tracker` division-by-zero/unchecked-ratio
bug, independently reproduced against the live original source and independently
confirmed closed). It remains valuable as-is. Round 2 does not replace it; round 2 adds
what round 1 was correctly scoped NOT to include (per `quackverse-dogfooding-
CHARTER-01`'s own minimum-scope framing — CSV/DuckDB only, no storage-layer
integrations).

**Round 2, chartered via `quackverse-dogfooding-CHARTER-02` (filed alongside this
ruling), must ship:**

1. **At least one real tool backed by a real zeocore integration**, exercised against a
   real (test/dummy) Google Drive file — not mocked, not stubbed. The operator's own
   example is Drive-hosted spreadsheet download/manipulation; per §1's own finding,
   `GoogleDriveService.download_file` genuinely supports this today. Whether this lands
   inside `apps/data_cleaning` (a natural fit: download a messy contact/account
   spreadsheet FROM Drive instead of reading a local CSV, then run the existing
   cleaning tools on it) or as a new third app is the executing stream's own call,
   informed by real implementation experience, same discipline round 1 applied to its
   own two design forks.
2. **A genuine beginner setup guide** (`SETUP.md` or `GETTING-STARTED.md`, executing
   stream's own naming call) covering, at minimum: how to install (`pip install`, the
   real published package, matching round 1's own real-dependency discipline), where
   real credentials go (a real walkthrough of creating a Google Cloud Console project,
   enabling the Drive API, generating OAuth client credentials — not a one-line
   "get your API key" gloss, since §1 above confirms this is a real multi-step OAuth
   flow, not a simple key), and how to actually run each app's demo end to end. Written
   for a reader with zero prior context on this repo, this project, or zeocore itself —
   the operator's own word was "dummies," taken literally: assume nothing.
3. **Both `DESIGN-01` and `DESIGN-02` re-read and explicitly re-scoped** by the
   executing stream given round 2's real OAuth-credential surface — `DESIGN-02`
   specifically was reasoned, correctly, against round 1's own placeholder-only secrets
   surface ("neither app's dummy-data demo path needs any... configuration at all");
   that premise no longer holds once round 2 needs a real (if test-account) Google OAuth
   credential to demonstrate the Drive integration working. The executing stream should
   read both design forks fresh, decide whether round 1's own provisional choices still
   hold or need revisiting, and record that reasoning — not silently inherit round 1's
   choices without re-checking them against the new scope.
4. **The same secret-discipline as round 1, held to an even higher bar given real OAuth
   credentials are now genuinely in play**: `client_secrets_file`/`credentials_file`
   paths are never committed, a `.env.example`/setup-guide equivalent documents the
   SHAPE of what's needed without ever containing a real value, and the demo path for
   anyone cloning the repo without their own Google Cloud project must still work
   somehow (e.g. against pre-generated dummy/test data committed to the repo, with the
   real-Drive-integration path clearly marked as "optional, needs your own credentials"
   rather than a hard requirement to see the repo work at all) — a repo that only
   demonstrates its own value to someone who has already done a 20-minute OAuth setup
   is a worse teaching example than one with both an instant dummy-data path AND a
   real-integration path, clearly distinguished.

## 3 — what this ruling does NOT do

- Does not revert, delete, or diminish round 1's own shipped work — it remains real,
  correct, and independently verified.
- Does not mandate Google Drive specifically over another integration surface — names
  it as the best-evidenced candidate (real API exists, matches the operator's own
  example) but leaves the final choice to the executing stream's own judgment once it
  has read the fuller integration surface.
- Does not decide whether zeocore itself needs a NEW Google Sheets API — names this as
  a real, separate question (possibly its own `design/` filing, possibly out of this
  dogfooding initiative's own scope entirely and better raised against the `zeocore`
  repo directly) rather than deciding it here.
- Does not re-open or re-litigate `DESIGN-01`/`DESIGN-02` itself — instructs the
  executing stream to re-read and explicitly re-confirm-or-revise them, which is
  different from this ruling deciding them.

## 4 — reception, and the next act

1. `quackverse-dogfooding-CHARTER-02` (filed alongside this ruling) assigns round 2's
   concrete scope per §2 above.
2. A successor session (per the operator's own explicit instruction — this session is
   ending) spawns the executing stream against that charter, same discipline as round 1:
   read the charter and this ruling in full before writing code, verify zeocore's real
   current API against live source rather than trusting this ruling's own citations as
   exhaustive, independently re-verify every claim before calling anything shipped.
3. Master (whichever session picks this up) re-verifies round 2's own claims personally,
   the same way round 1's claims were independently re-verified this session — a
   stream's own "done" report is never the check.

— MASTER (quackverse), 2026-08-17
