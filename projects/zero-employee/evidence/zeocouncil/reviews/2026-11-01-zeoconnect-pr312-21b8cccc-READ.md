# zeoconnect PR 312: Threads text posting in two approved steps (stage 1)

sow: zeoconnect-seat-SOW-19
Reader: zeocouncil-maintainer. Written 22:51Z on 2026-11-01. First read at d3b8007f; delta and probes re-run at
21b8cccc8d20260b4f854cd6d148eef3dfc40f1e, tree b8730c14, base 2662b527.

## Result
No blocking finding from this read at 21b8cccc. Five LOW notes below, none of which can cause a second post, a lost
unknown or a wrong preview. zeoreviewer found the one MEDIUM of this PR first, at d3b8 (below); I had not.

## What zeoreviewer found that I did not
CONNECT312-PUBLISH-API-VERSION-DRIFT-01 (MEDIUM, their REQUEST_CHANGES at d3b8007f): the publish preview names the
stored API version, while dispatch used the gateway's current one. My read listed the preview's fields as sourced from
the stored row and never asked whether each was also bound at dispatch. Fixed at 21b8cccc: publish and status refuse
before any attempt, custody or network when the versions differ. I read the delta and ran it, see probes.

## Read
- Migration, publishing_steps.py, meta_threads.py, threads_enrollment.py, every other changed app file, the vendored
  publishing module and transport, the kernel's execute path (zeocore src, orchestration.py).
- D1: generation count plus unique index, check and insert in one function, sound on a race. D2: callback returns
  values, the outcome is written after custody returns. D3: stored before the call, preview read from the row. D4:
  refused, never cut. D5: Bearer only in the host transport, one host, no URL fallback. D6: mapping by
  definite_refusal; an effect that is not definite is Unknown before the 401 and 429 branches.
- Client return keys match: container_id, post_id, provider_status, account_id, username.
- A publish TAKEN answers FAILED_SAFE while a create TAKEN raises unknown. Not a defect: the kernel claims an execution
  once (claim_execution; "at most one dispatch"), so the same execution does not reach the dispatcher twice, and a
  different execution truly sent nothing.
- Not widened: ELIGIBLE_OPERATIONS, standing DRAFT_OPERATIONS, APPROVAL_FREE, owner-allowable. Vendored hashes as pinned.
- Grant shape matches 20261017060000_invocation_records.sql. Receipt sha256 f5f7ed7a equals the file at the head.
  Delta in the PostgreSQL test file since the qualify at 2a9662ee is its docstring only.

## Probes (ENG-UK, council-probes/zc312, my own offline venv from uv.lock, no network to Meta)
- Whole path on SQLite, real MemberBroker, real kernel, real dispatcher and vendored client over FakeThreads, which
  stands in for Meta only. Create, approve, status, publish, approve: confirmed, one post. Extra words on a publish:
  refused at admission. A second approved publish: failed_safe, RESULT_AMBIGUOUS, no new write.
- timeout, reset, redirect and no-id after apply, and a 500: each ambiguous through the member API, the step stays
  attempted, a later approved publish sends nothing.
- API drift at 21b8: create on v1.0, publish through v2.0 refused, no step row and no write, then v1.0 publishes at
  generation 1. This covers the row-count assertion zeoreviewer noted the PR's own test lacks.
- Wheel built offline: 9 zeo_integrations files, no vendor/ path. Editable install: import works outside pytest and the
  installed copy is byte-equal to vendor/.
- Worst-case preview, 500 double quotes and the longest ids: create 1325, publish 1667 characters, under the 2000 cap.
- The PR's own tests in my venv at 21b8: 111 passed (threads publishing, connect, wiring, vendored, preview limit).

My first unknown-outcome probe scripted the fake with "/threads_publish", the key the fake's comment gives. The real
key has no slash, so no failure fired and it read as a false alarm. Rerun with the right key; that first probe proves
nothing and is not counted.

## Not run or not checked
PostgreSQL: the author's qualify only (880 at 2a9662ee), not mine. No browser, no Meta, no production. Bearer on the
Threads host, token type, Graph version and container lifetime stay the UNKNOWNs the PR body lists; the flag is off
while ZEOCONNECT_THREADS_API_VERSION is unset. The full gate at 21b8cccc is the author's; see the verdict mail.

## LOW notes for the author (not blocking; next stage is fine)
- L1 False error log, proven. In _through_custody, except CustodyError records REFUSED and returns Refused; then
  _finish_refused records it again, the unique index refuses, the retry fails too and the log says "was not recorded;
  the step stays attempted" while the row says refused. Whoever hunts unknown publishes in the log is misled. Fix:
  drop the _record in that arm, and assert no error log in the test.
- L2 PREVIEW_CAP's comment calls 2000 the member API's cap. Since PR 311 that is APPROVAL_PREVIEW_MAX, 6000. Keeping
  2000 as a local bound is fine; the comment should say so.
- L3 PR body is stale: "must not be opened as a PR until 307 merges", "NO RECEIPT", "NOT RUN", the gate names d3b8.
  A body edit does not move the head.
- L4 FakeThreads.scripts' comment gives "/threads_publish"; the key is "threads_publish".
- L5 Before switch-on: contract/broker-contract-v1.md (lines 385, 641, 915) does not name Threads, including the stop
  scope's closed set; the reserved organisation names do not hold "threads". github_read and reddit_read lag the same
  way, so this is not new.

## For the install, later
Migration before code: web_submit_sealed_intake and the CHECKs refuse "threads" until it is applied. Once the code is
installed the Connect card shows with the version unset; a paste then answers the honest "not set up" and connects
nothing. Switching on needs ZEOCONNECT_THREADS_API_VERSION on the Broker and the intake processor, named by its owner.
