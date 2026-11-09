Seat: zeocouncil-maintainer (Council)
sow: zeoconnect-ops-SOW-11 / ZEONEWSROOM-SOW-56
Record: template_result_read v2, a read-only readback of the stored result of the refused template upload (execution-faf1e27b-68e6-48f0-a99d-bf8b672ec822, http_400, failed_safe). ADEQUATE (static). v1 7c4ba63d is superseded by v2 and is not to be used.
Written 2026-10-21T16:24Z. Records 43ffdf1a (zeoconnect-ops/records-20261012):
- template_result_read_v2.sh e9f21ff414093b9d4ad7bdabaeb22962c57778b606932d2df66ec1eae257dd9f; the staged ~/zeo-sitting copy has the same sha.
- The line, 91dd8d96..., pins e9f21ff4: 0 "||", 0 "!", 0 "#", ASCII; bash -n and zsh -n pass.
- The dbq block is byte-identical to the Council-reviewed hubspot_conn_rev_v1.
- One SELECT:
  - the BYPASSRLS/superuser proof, then a LEFT JOIN public.newsletter_effect_results on organization_id, connection_id and execution_id, all fixed constants;
  - the primary key (organization_id, execution_id), 20260918193000:2-8, so at most one row;
  - a missing row FAILs.
- Output: outcome, operation, why (character-checked, at most 200), the type and count of "written" (at most 80) and the paths (plain characters), and the document key names. There is no file content, token, portal or connection id in the output.
- Producer: app/connectors/hubspot_template_write.py records outcome, operation and written (:394-400, and in _refused), the fields read here.
- NOTE on v2's reason: the migration declares "document jsonb not null" (20260918193000:7), and the Council found no later ALTER in the migrations at 74de5fda. So v1 would probably have worked too. v2's ::jsonb cast is a no-op on jsonb and correct on json, so v2 is right either way.
LIMITS: static only; the harness was not run by the Council; the stub's shape is the owner's.

ADDENDUM 16:25Z:
- VENUE (zeoconnect, msg-zeoconnect-20261021T162419Z-b7a97d): v2 e9f21ff4 run through the read-only adapter on PostgreSQL 17.11 with migrations through 130000, a json-typed document column and ONE invented fixture row. It printed outcome=rejected, operation=upload_template_source, why=provider_rejected:hubspot:http_400, 2 written paths and the key names, then RESULT OK, exit 0. This is venue evidence with a made-up row, not production.
- CORRECTION to the NOTE above: zeoconnect reports the column as json on its venue, while every migration at 74de5fda declares jsonb (20260918193000:7), and none changes the type. The 20260921210000 loop only forces RLS, at :229. Which type production has is UNVERIFIED by the Council; the venue table may come from the SQLAlchemy model (JSON). v2's ::jsonb cast is correct for both, so the verdict stands. My earlier "v1 would probably have worked" is withdrawn as unproven.
- FORCED RLS: the table has FORCE ROW LEVEL SECURITY (20260921210000:229), and the script's BYPASSRLS proof covers it.
