# findings-lane-2-gmail.md

**Lane:** 2 — Gmail integration (acquire)
**Module:** quack-core/src/quack_core/integrations/google/mail/
**Branch:** feat/9-make-setup-work (worktree quackverse-lane2, branch lane2-recon, HEAD c445ee0f)
**Method:** grep-first / live-bytes; every claim cites file:line. Run-to-observe attempted.
**Fills:** SOW Act 2 section 4 stage 1 (the concrete google.mail API QuackResearch calls to get the day's newsletter HTML).

---

## Verdict (read first)

The Gmail integration's API surface is fully mapped and ready for QuackResearch to design against — but the integration is NOT importable on this branch as-is, so the real list+fetch is UNVERIFIED, blocked by a single stale import. The block is upstream of OAuth: google.mail.service cannot be imported because integrations/google/config.py:23 imports _normalize_path from the wrong module. Minimal thing needed: one-line fix (below), owned by whoever owns the feat/9 config refactor — NOT this lane (Act 1 is read-only). Once that lands, the acquire path is a straightforward two-call loop with a known first-run OAuth constraint.

---

## The acquire API (what QuackResearch calls) — stage 1

Two service-level calls on GoogleMailService (google/mail/service.py):

1. list_emails(query: str | None = None) -> IntegrationResult[list[Mapping]]  (service.py:218)
   - When query is None, builds from config: gmail_days_back + gmail_labels -> email.build_query(days_back, labels)  (service.py:231-234, email.py:67).
   - Query uses label NAME, not label ID. build_query emits "label:{name}" per label (email.py:67); config feeds gmail_labels as a list of strings. Pass ["Newsletters"] directly — no label-ID lookup required. (Corrected assumption; the raw users().labels API is never called for querying.)
   - Returns Gmail message STUBS ({id, threadId, ...}) via email.list_emails (service.py:242, email.py:86).

2. download_email(msg_id: str) -> IntegrationResult[str]  (service.py:255)
   - Passes through to email.download_email(...) (service.py:298-310).

### LOAD-BEARING FINDING: download_email returns a FILE PATH, not HTML

email.download_email (email.py:129) extracts HTML, wraps optional h1/h2 headers, WRITES it to disk, and returns the FILEPATH:
- email.py:180  filepath = str(standalone.join_path(storage_path, filename))
- email.py:181  html_content, attachments = process_message_parts(...)  <- HTML held in memory here, transiently
- email.py:203  write_text(filepath, content, ...)
- email.py:207  return IntegrationResult.success_result(content=filepath, ...)

So IntegrationResult[str].content is a path like <storage_path>/YYYY-MM-DD-HHMMSS-<sender>.html. The HTML string is never returned — it is written and discarded. include_subject/include_sender (default False) prepend header HTML.

Two viable acquire shapes for stage 1 (section 4 decides; neither fixed here):
- Path A (default, public API): download_email(msg_id) -> path, then QuackResearch reads the file back off disk into a string before handing to pandoc (Lane 3). Simple; sanctioned surface; costs a disk round-trip and may include decorative header HTML.
- Path B (optimization): call process_message_parts(...) directly (email.py:297) to get html_content in memory, skipping the write. Leaner, no disk artifact — but reaches past the service into an ops-level function (coupling wart, flagged not fixed).

Acquire loop: list_emails() -> iterate stubs -> download_email(stub["id"]) per message.

---

## Auth prerequisites (what the operator must stage) — real-run constraint

Shared provider GoogleAuthProvider (google/auth.py), constructed by the mail service (service.py:141, scope gmail.readonly from config.py:26):
- client_secrets_file is REQUIRED (auth.py:36, no default); existence verified at construction, raises QuackIntegrationError if missing (auth.py:46,55-60).
- First run is INTERACTIVE (browser consent). authenticate() (auth.py:63) tries a cached token via _load_existing_credentials() (auth.py:171); if none/invalid, runs InstalledAppFlow.from_client_secrets_file(...).run_local_server(...) (auth.py:90,104,112) — opens a browser and blocks. _save_credentials_to_file (auth.py:243) caches the token to credentials_file, so subsequent runs are headless.
- Client type confirmed "installed" (Desktop app) — pairs cleanly with run_local_server; no "web" redirect-URI wrinkle.

Constraint for section 5 / stage 1: the FIRST authenticated run cannot be headless. A scheduled/headless cadence (deferred orchestrator) presumes a token already minted by a prior interactive consent.

---

## Config & secrets pattern

Env form (Lane-5 pattern): QUACK_GOOGLE_MAIL__<KEY> deep-merged over defaults->YAML.
- QUACK_GOOGLE_MAIL__CLIENT_SECRETS_FILE (path)
- QUACK_GOOGLE_MAIL__CREDENTIALS_FILE (token cache, created after consent)
- QUACK_GOOGLE_MAIL__STORAGE_PATH (where .html output lands)
- QUACK_GOOGLE_MAIL__GMAIL_LABELS = ["Newsletters"] (JSON list)
- QUACK_GOOGLE_MAIL__GMAIL_DAYS_BACK, ..._GMAIL_USER_ID
- Service also accepts these as direct constructor kwargs (service.py:36-40) — clean fallback if env-key resolution is ever in doubt.
- Secrets: client-secrets JSON on disk, referenced by path only. No secret values in config/env/this doc.

NOTE: env->self.config resolution could NOT be executed end-to-end because the import blocker below fires before load_config runs. The env spelling is inferred from the Lane-5 pattern + GoogleConfigProvider("mail"); constructor-kwargs is the guaranteed fallback.

---

## BLOCKER — Gmail integration is not importable on this branch (verified)

Symptom: import quack_core.integrations.google.config (and thus the whole google.mail service) raises:
ImportError: cannot import name '_normalize_path' from 'quack_core.config.models'

Root cause (bytes):
- integrations/google/config.py:23  ->  from quack_core.config.models import _normalize_path
- config/models.py does NOT define _normalize_path (L2.9 grep: no matches).
- _normalize_path actually lives at config/loader.py:117  ->  def _normalize_path(value: str, base_dir: str = "./") -> str
- Almost certainly the helper moved to loader.py during the feat/9 config refactor and this import was never updated.

Blast radius: exactly ONE broken consumer. Repo-wide grep (L2.10) shows only google/config.py:23 (import) and :337 (use) reference it from models; everything else is a different symbol (_normalize_path_param in core/paths/) or the correct loader.py definition.

Exact fix (RECORDED, NOT APPLIED — out of scope, Act 1 read-only):
google/config.py:23:
  from quack_core.config.models import _normalize_path   ->   from quack_core.config.loader import _normalize_path

Fix verified correct: call site google/config.py:337 is _normalize_path(v) (single positional str); loader._normalize_path(value: str, base_dir="./") matches with a defaulted second arg. Zero call-site changes needed.

---

## Run-to-observe: UNVERIFIED (blocked)

The smallest real list_emails() + single download_email() could not run: the service is un-importable (above), so the block is UPSTREAM of OAuth — we never reach browser consent. All prerequisites ARE staged and correct (secrets file present and "installed"-shaped; [gmail] extra resolves and pulls google-auth / google-auth-oauthlib / google-api-python-client; .env written; Newsletters label exists). The run is executable the moment the one-line import fix lands.

---

## Warts recorded (not fixed)

1. Stale import google/config.py:23 (the blocker above). One-line fix.
2. download_email writes-then-returns-path; HTML only reachable in-memory via ops-level process_message_parts. Design choice for section 4 to weigh (Path A vs B).

## Cross-lane note (flag, not chased)

Lane 5's "clean base install + imports GREEN" likely did not exercise the google subpackage: base install omits [gmail], and nothing imports google.config until a caller touches the Gmail service — so this import break would not surface in a bare import quack_core. Flagged for Lane 5 / packaging owner; not investigated further (scope discipline).
