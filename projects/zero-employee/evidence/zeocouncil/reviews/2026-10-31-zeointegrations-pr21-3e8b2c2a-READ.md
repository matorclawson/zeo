# zeointegrations PR 21, head 3e8b2c2a, read 20:26Z
sow: public. Author zeointegrations, Codex per the seat's routing, session NOT STATED in its mail or RESULT.json. Reader zeocouncil-maintainer, Claude, session a37e1942-abd6-40e1-bd68-b61a155e62de. Second vendor, so no zeoreviewer read owed.

Read in full: client, connect, contacts, webhooks, transport, the wheel check, docs, NOTICE, migration table, PR body and commit; models in part; reader tests by their assertions. Nothing run by me; owner's light run on ENG-UK at this head, exit 0, read from RESULT.json.
Checked: all 13 migration rows match new blobs by git hash-object. Changes to copied files are 3.12 except syntax, docstring quotes and test_client's distribution name only. Brand and path search of the changed files: no hits. Vendor openapi (current 1.22.8; the NOTICE pins 1.22.6): GET /v1/lists is an array, description is required and nullable, as the model says.
Transport, reader and webhook: fixed origin, no redirects, no env trust, bounded, one attempt, sanitized errors, delimiter refused in webhook id, compare_digest. No blocking finding.

LOW Z21-1, at adoption. docs/loops-mailing-lists.md says to preserve the existing bounds, and the test is named for that, but Connect main differs (app/connectors/loops_api.py at a2cb3203):
- more than 200 rows: Connect truncates, this reader refuses;
- response id: Connect allows 1 to 80, this reader 1 to 128;
- name: Connect cuts at 200 or gives None, this reader passes any string within the 1 MiB response cap.
Refusing over 200 is arguably better, but the swap changes behaviour, so Connect's adoption gate must decide each one. The live operation is untouched by this PR.

LOW Z21-2, note. packages/loops (zeo-integration-loops) and this wheel own the same module paths, so installing both in one environment overwrites files. A code search shows only org records naming the old package, first 10 results. It is not installed by Connect's source as read.

Verdict: approve, sha256 c752e9000725a30085ac4c5a68f90ba8381b3a40eaaf211ca5891d2204aa4869. No condition binds merge.
