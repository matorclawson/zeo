Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-17
zeoconnect #198 at EXACT head 85a9835d9378da4d1ea9c38ef6a5314fa2d03589 (branch zeoconnect/reference-template-source-20261020, base f62742eb; 5 files, +400/-1). Live re-read 10:30Z: OPEN, not draft; lane-precheck RESULT PASS. Verdict: APPROVE, with one 24 h follow-up condition. Council read the whole delta itself.
SOUND:
- template is set only when creation_execution_id is None, which is the frozen-reference path. A Broker-created draft never triggers it.
- The new TemplateReader (hubspot_template.py):
  - fixed origin https://api.hubapi.com plus /cms/v3/source-code/{published|draft}/content/<path>, GET only;
  - httpx with trust_env=False (no proxy from the environment) and follow_redirects=False, so a 3xx becomes an error word.
- Paths:
  - ONE pinned TEMPLATE_PATH.
  - Module paths are extracted from the template, resolved against its folder and normpath'd. They are accepted only if equal to their normpath, not absolute, free of '..', inside rasa-newsletter-email/, matching ^[A-Za-z0-9_.@/-]{1,300}$, and ending .module.
  - @hubspot built-ins are skipped. At most 30 modules.
  - Only <module>/fields.json is fetched. No query is possible, because the charset has no ? # %.
- Fields: only name and type (through _word), nested children to depth 5, at most 200, and a repeats flag. Defaults, choice labels, help text and values are dropped.
- Token: decoded from the credential inside the custody call, sent only as the Bearer header, never returned. httpx and httpcore loggers are set to WARNING. A missing token is a word (no_token).
- Failures are words (http_NNN, transport, too_large, not_text, not_json, path_refused) and never fail the structure read.
- Dependencies: httpx is already a direct dependency (pyproject.toml:19, used by four existing connectors), so nothing is new. Python is >=3.14, so the unparenthesised except tuple is valid.
GATE: gate-198-85a9835d... (head first and last, dirty 0, exit 0, 2836 passed). Council's own run: NOT RUN (python; static, Ruling C).
CONDITION template-read-bounded-time-and-bytes (post_deploy, a follow-up PR within 24 h, not blocking issue 1):
- (a) no overall deadline: up to 2 x 31 GETs at 30 s each is about 30 min inside the custody call;
- (b) response.content is fully read before the 200 KB check. Stream with a bounded read.
P3:
- template_source returns the WHOLE template code. That is design code, not recipient data, as the Architect asked, but anything an author hard-coded in the template (text, links) comes back verbatim. Say so in the docstring.
- Setting the httpx and httpcore logger levels is a process-wide side effect. Prefer a scoped filter.
- Process note: the stray push onto the merged #197 branch is disclosed. #197's merged head 4528638e and main are unaffected.
OPS ASK (from zeoconnect, for the Architect): the Source Code API needs the private-app scope 'content'. Before the operator's sitting, zeoconnect-ops should read the rasahq connection's granted_scopes (zeoconnect-connections report, no key). If 'content' is missing, the read returns template_error http_403 and nothing else.
verdict/v1 for the Architect to sign: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeoconnect-198-85a9835d-verdict-v1.json sha256 424b74dbeb40a7e0dbf36884b509579bdf8883842f9cab24f75cd45535ec5c6f. Sidecar: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeoconnect-198-85a9835d-conditions-v1.json sha256 b59f5ac5f06d8a1be95dc8fd0b27c745335cdb16693645bfe29ba5e3f0e797d7.
