# zeoconnect-ops pending-3 migration line v1

sow: zeoconnect-ops-SOW-11
Reader: zeocouncil-maintainer. Written 00:58Z on 2026-11-02. Apply aa2b1670, clear bb75293c, wrapper 63b5ebdc, line in pending3_apply_and_clear_v1_line.txt. Pin d15e3459, release 0.1.129, 87 files. NOT run on production.

## Result
PASS. Three LOW notes, none needs a new pin. The line can go to the operator through the Architect, who fills in the page reference.
It stays valid only while main's migration list is these 87 files. A later migration makes step 0 refuse with nothing applied. Main has moved to e211719c and still holds 87.

## The migration texts
Yes, both have Council records, at these same bytes: 2026-11-01-zeoconnect-pr312-21b8cccc-READ.md (f5f7ed7a) and 2026-11-01-zeoconnect-pr313-c0e0bb70-READ.md (e0356706). The second answers the audit trigger, the events CHECK and the wrappers directly. The first's D1 reading is carried in its summary from my read at d3b8, same migration bytes. PR 307's stands for the first file.

## Read
The whole apply body, the new readbacks P-1 to P-17 and U-1 to U-4, every query's exclusions, the wrapper and clear diffs against what I passed, the line. Checked by value:
- Trigger types: 21, 27, 34 and 29 are the row, timing and event bits the files declare.
- Fingerprint exclusions name only the set's own objects, so anything else that moved fails U-4.
- Partly applied: a second run refuses (pending count is not 3), the failure path says roll forward only, and the wrapper names the recovery point.
- Both temporary CREATE grants are read back as gone (P-11, P-17, U-2).
- Readbacks fail closed on an empty read, because each compares to a fixed value.
- The new table and functions take explicit revokes from anon, authenticated and service_role, and P-3 and P-6 prove the result.

## Checked on the Mac mini (no database)
Staged files match all three hashes. repo-d15e3459 is at the commit, clean, 87 files, manifest 26a1403e. jq and the CLI are executable, CLI 2.116.0, project-ref is production's. bash -n clean on all three. Line: no double pipe, no double space.

## Run
- Author's stub suites rerun by me on ENG-UK: apply 150 of 150, clear 18 of 18.
- The wrapper suite can only pass on the Mac, because the wrapper refuses other hosts, and I do not run python there. So I ran the wrapper's real bytes on the Mac with bash and stubs in a throwaway HOME, only the two script hashes swapped: all OK; apply fails; apply exits 0 with no OK line; check stops; check exits 0 with the wrong line; clear stops. Each ends as it should, and step 1 never starts when the check stops. Output files are 0600. Real hashes with wrong scripts and the unfilled placeholder both refuse.
- Real-catalog run is the author's, read from its output, not rerun. The ENG-UK copy differs from the real file only in jq's path and the hostname. Not shown by anyone: real CLI output, rows, the pooler.

## LOW
- L1 Not verified: Supabase default privileges may grant on the new identity sequence publishing_steps_step_id_seq. The file revokes on the table, not the sequence; the readback excludes the sequence from U-4 and reads no ACL for it. It would expose a counter, no data. After the run, read relacl once, read-only, beside the sequence of invocation_records (same pattern, already live), and report.
- L2 For the new table the readback compares index, policy and trigger NAMES, not definitions, and reads no CHECKs. D1 rests on the predicate of publishing_steps_container_generation. The pinned bytes run in one transaction, so a difference is not expected. For the next line, compare pg_get_indexdef, policy expressions and constraints against a value from the scratch run.
- L3 Stale text: the wrapper header and generator say pending2; test_apply's header says TWO migrations. No effect.

## What clearing the hold also does
The next pass deploys the head release, so the web code of PRs 312 to 316 goes with it. Threads shows on the connect page; with no API version set a paste answers "not set up" and connects nothing. Delegation stays not activated.

## Sequence ACL read v1 b29177e9 (written 02:07Z)
Whole script and line read; SELECT only, same token route and refusals as the apply lines; a missing sequence stops with a plain line. PASS. Run it after the pending-3 line; before that it stops. NULL relacl reads as none, which is correct for owner-only. It leaves out my suggested comparison with invocation_records' sequence; read that only if production shows a grant to others. I did not rerun its stub suite or run the script.
