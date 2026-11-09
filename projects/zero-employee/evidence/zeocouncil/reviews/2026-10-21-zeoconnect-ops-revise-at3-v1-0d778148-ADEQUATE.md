Seat: zeocouncil-maintainer (Council)
sow: zeoconnect-ops-SOW-11 / ZEONEWSROOM-SOW-56
Record: host_revise_at3_v1 (revise rasahq HubSpot @2 to @3). ADEQUATE, static, for the operator's iMac line.
Written 2026-10-21T12:12Z.

Package: matorclawson/org-zeroemployeeorg@e41fa4a0f2e3001105edf4b67da7bce295f8c442 (branch zeoconnect-ops/records-20261012), projects/zeoconnect/scripts/zeoconnect-ops/host-revise-at3/. Hashes checked by the Council:
- host_revise_at3_v1.sh 0d7781481d8fd0bb4256040207437a43ea71b988043686bef30a5f14b46e97ec, 247 lines, READ IN FULL; the staged copy ~/zeo-sitting/host_revise_at3_v1.sh on the Mac mini has the same sha256.
- host_revise_at3_v1_line.txt 2430599da4d67bc662364811c2adf32c29453f3cca59832e3afdf57d0d32cbe8: one line, 579 bytes, 0 "||", 0 "!", 0 "#", ASCII; bash -n and zsh -n pass. Same shape as the v4 line; the only changes are the path (zeo-sitting/ under the jump user's home) and the sha pin.
- tests/harness_at3_v1.sh 78dc51d3...: skimmed (the N = 0, 1 and 2 cases, and the no-ack-flag check). NOT RUN by the Council. The four killed mutations are as stated by zeoconnect-ops and not reproduced.
- REVISE-AT3-LINE-REQUEST.md e24f0b72...: read.

DELTA vs host_sitting_190_v4 (8e4f26e8..., Council ADEQUATE, ran 2026-10-20), by diff:
1. Manifest check: exactly 2 entries. The first must be rasahq/hubspot @1 to @2 adding exactly read_email_structure and update_draft; the second must be @2 to @3 adding exactly upload_template_source and publish_template_source. Rulings must differ (status 6). The second entry's ruling is used.
2. N must be 0 before any edit. No id is pre-acknowledged, the v4 ALLOWED list is gone, and ACKFLAG stays empty. Any N > 0 stops with exit 3 and the ids printed. The broker.env check (line 120) runs before the allowlist edit (line 126).
3. OPSADD lists the two template operations. The rest of the allowlist block is byte-identical to v4.
Everything else is v4's: the K1 fingerprint, jump host, pinned host key, DynamicUser and unreadable-env stops, unit Environment pass-through, healthz and journal checks.

CLI CHECKED AGAINST THE DEPLOYED SOURCE (rodriveracom/zeoconnect 940e1dd8 = 0.1.47, app/connections/revise.py and revisions_manifest.json read):
- main() picks the entry by exact ruling string and refuses unless exactly one entry matches. The deployed manifest's two rulings differ, so --ruling picks the @2 to @3 entry only. The ruling text has spaces and parentheses; it is passed quoted ("$RULING", through "$@"), and the script checks it is one line.
- revise():
  - refuses unless the release defines both operations on @3 (revision_lacks_operations), and unless exactly one ACTIVE connection matches the entry;
  - returns "already" when the connection is on @3 with the wanted operations; refuses if it is on any revision other than @2;
  - on apply, refuses when open_count > 0 and --acknowledge-open is absent.
  So an execution that opens between the script's dry run and the apply (the allowlist edit and restart, about 11 s) makes the apply REFUSE (exit 1). It fails closed.
- The row and the kernel binding move in one CAS transaction (as reviewed in #190).

FINDINGS: none blocking.
- INFO-1, a re-run after success: once the connection is in use on @3, the dry run says "Already revised" with N >= 1. The script then STOPS at line 120 with "The Architect rules on these ids" and FAIL. Nothing changes, but it reads like a pending ruling. "Re-runs are safe (already revised exits 0)" holds only while N = 0. Read the first run's APPLY line as the outcome. No change required.
- INFO-2, partial state: if the allowlist edit and restart succeed but the APPLY refuses (open executions appeared, or changed_meanwhile), broker.env keeps the two template operations while the connection stays on @2.
  - Nothing new reaches HubSpot: the connection and its kernel binding do not expose the operations.
  - A re-run with N = 0 completes; the edit path is "already allowed" and there is no second restart.
  - The UNDO printed by the edit reverts the file. This is the same as v4.

STATUS, carried (not a condition of this line): #212's pre_deploy sidecar condition (migration 20261020110000 applied in order with a 14-row readback) was recorded "Not met" at 00:35Z, and the Council has seen no run evidence since (the 110000 v3 line was ADEQUATE at 03:56Z; whether it ran is not shown on the records branch).
- Without 110000, the WEB cannot owner-allow publish_template_source, which fails closed.
- So publish stays unusable until 110000 is applied, even after this revise.
- zeoconnect-ops is asked to state 110000's production state in the run report.
- #209's post_deploy first-live-draft-readback condition is unaffected and still open.

LIMITS, labelled:
- L1: static only. The script and the harness were not run by the Council; the live host manifest is checked by the script itself, which stops on any other shape.
- L2: the CLI counts open executions in a probe transaction before the CAS. An execution created between that count and the commit is not counted. This belongs to the CLI as reviewed in #190, and is out of scope here.
- L3: the 'content' scope question is separate and not covered.
- L4: the script does not check the manifest entry's account_id or external_subject. The CLI matches the connection by them, and they are the values approved in #211 (acct-dd4c08dd..., 6711345).

ORDER for the operator (unchanged from v4): sh s.sh --check, then --dry-run (read N and the release line), then the no-argument run only if the dry run printed N = 0. The single line runs the no-argument form, which does the dry run itself and stops on N != 0.
