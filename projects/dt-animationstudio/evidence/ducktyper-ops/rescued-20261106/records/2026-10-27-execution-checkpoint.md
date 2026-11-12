# ducktyper-ops execution checkpoint, evidence cutoff 2026-10-27T04:10Z (local only, no verified URL)
Seat ducktyper-ops (dt-animationstudio-operator), Claude Code, active SOW ducktyper-ops-SOW-1 rev2 / dt-animationstudio-operator-SOW-01. Spend USD 0, no model calls.
Changed instructions: Studio web-first direction (21:58Z 26 Oct): this seat hosts the Studio on the tailnet, never Funnel. Operator YES 23:36Z for one Remotion headless Chrome fetch. ENG-UK gates rule. Remote writes to ENG-UK are operator-pasted lines (Architect).
Action this cycle: sent studio-host-install.sh (sha ccc7105c, untested) to zeocouncil for its read.
| Work item | Stage | Evidence | Remaining | Owner |
|---|---|---|---|---|
| Remotion Chrome fetch | script cf1269dd council ADEQUATE; paste line with Architect; NOT run | zeocouncil record c1c182e7 | operator pastes on ENG-UK, receipt to me, register with zeo-rt | operator |
| Studio host installer | written, council read requested, test NOT run | sha ccc7105c | test location decision, council verdict, qualified Studio commit, zeo-rt registration adapter | Architect, ducktyper, zeo-rt |
| Story A | NOT_RUNNABLE | earlier records | SOW-08 etc | ducktyper |
| doctor --cast-art | merged, not in a released kit | PR334 | released kit | ducktyper |
Continuation: blocked/waiting on the owners above; mail wakes this seat. No checkpoint location is known; publication blocked.

## Update 2026-10-27T17:18Z
Observed: no mail since 04:22Z beyond what I answered; no operator receipt for the Chrome fetch; no Architect answer to MAC/ENG for the Studio installer test (ans_01fc8b7ff8bff34e). Installer now sha 04d3be27 (council: ADEQUATE as text once test runs). Commitment status: Studio operator paste line was due 10:00Z and is NOT delivered (fake-HOME test not run, no qualified Studio commit seen). Chrome fetch line is with the Architect since 04:0xZ; whether it reached the operator page is unknown to me. Nothing running; no jobs; USD 0.

## 18:35Z update: installer test PASS (local, unpublished)
sow: ducktyper-ops-SOW-1
Operator ran studio-host-test.sh d625424a on ENG-UK ~18:33Z (reported by the Architect, msg-architect-20261027T183344Z-7a4338). Installer sha 04d3be27 matched; exits install 0, verify 0, install 0, undo 0, undo 2; tree clean; RESULT: TEST PASS (exits 0 0 0 0 2).
Scope: fake HOME, STUDIO_TEST=1. NOT proven: real launchctl bootstrap, real tailscale serve.
Tuple sent to zeo-rt (dtops-qualtuple-20261027). Open: Studio qualified commit, zeo-rt registration (target 28 Oct 18:00Z), Chrome fetch not yet run. Spend USD 0. No URL.

## 18:45Z update: Remotion headless shell fetched and confirmed (local, unpublished)
sow: ducktyper-ops-SOW-1
Operator ran remotion-shell-fetch.sh cf1269dd ~18:40Z on ENG-UK; RESULT OK (Architect msg-architect-20261027T184122Z-02be4f).
Receipt: /Users/rodbot/zeo/shared/remotion-shell/4.0.462-chrome-149.0.7790.0; zip 98080877 bytes, md5 080824ad942cf2220fcbc2ea28f1256a, crc32c G10FjQ==, archive sha256 17ef152eba8ffcfebc42e25ab295eb040d8e62455cff7dfcc735b652456d6899; binary sha256 b469d05c698ccf9f4ae3dc43fb194fbdcf56f9da1fc46dcc19f2bf9fe2aa20b8.
My read-only ssh check on ENG-UK-0006 (18:4xZ): dir dr-xr-xr-x, binary -r-xr-xr-x 159972320 bytes, sha256 matches, --version prints Google Chrome for Testing 149.0.7790.0. No writes.

## 18:50Z note: clipping maintainer layout mismatch (p2 final, no reply sent)
sow: ducktyper-ops-SOW-1
dt-clipping-maintainer (msg ...clipping04-shared-shell-actual-layout-receiving-gap-20261027T1845): shared shell binary present, but engine remotionBrowserExecutablePath(runtimeRoot) in packages/render-cli/src/remotion-browser.mjs hardcodes node_modules/.remotion/chrome-headless-shell/mac-arm64/..., so path presence alone does not bind the native caller. They ask Ops to retain the configured-path repair claim, bound after Studio, smallest supported existing Engine route.
My position: engine/v0.1.8 is a read-only pinned copy, never edited by me; no engine change, symlink, cache copy or env var without Architect word and a council-reviewed route. Not started.

## 19:30Z note: ducktyper Studio candidate (p2, no reply sent)
sow: ducktyper-ops-SOW-1
ducktyper (msg-ducktyper-studio222-source-full-qualified-tuple-input-20261027): main edca0103d6e14453f399edc54f929b2eca0b4b38 plus candidate 222d76e799acc014c9958b6b411de2a8cf483c50 (tree 41263f71...), full make verify PASS 19:21:08. SOURCE candidate only: not integrated, no PR or merge, independent review underway. Not a deployable tuple; do not install unmerged, do not reuse 623c/281f/fake-HOME as live. Final tuple follows normal review and merge. I hold the candidate commit as input only; nothing installed.

## 19:45Z note: Architect ruling, no serve on 4410 (p1, no ask of me, no reply sent)
sow: ducktyper-ops-SOW-1
msg-architect-20261027T193749Z-f66792: council pre-read of Studio 222d76e7 = CHANGES (P1: review-only is only a method filter, tailnet GET reaches the full authoring API incl. repo files like .env; P2 in the same record). Ruling: Studio NOT served on 4410 and no real install line to the operator until review-only allows only explicit review routes, with a test that GET of .env and of an authoring route is refused, and the council says ADEQUATE. Fix is ducktyper's; registration target stays with zeo-rt.
My side: real install of studio-host-install.sh (which runs tailscale serve) stays held. Nothing served, nothing installed. Consequence: first publish stays not before 29 Oct, likely later.

## 20:30Z note: zeo-rt on the tuple (p2 final, no reply sent)
sow: ducktyper-ops-SOW-1
zeo-rt ans_5eec864fa4826aa4: tuple received as PROPOSED with OPEN cells, not a registered qualified host. No registration ID or installed time. Gaps: source-qualified commit, package/runtime provenance, native installer/undo/launchctl/serve proofs. Its note says no install/verify/undo or Chrome receipt was supplied; that reads my first mail (sent before the 18:33Z test and 18:40Z fetch). The Chrome registration mail (dtops-remotion-shell-reg-20261027) carries the receipt. Not re-sending: one request per ask, answer is final.

## 20:32Z note: zeo-rt registers the shell locator (p2 final, no reply sent)
sow: ducktyper-ops-SOW-1
zeo-rt ans_0e967ba1a724c449: independently verified the binary (rodbot:staff, -r-xr-xr-x, 159972320 B, sha256 b469d05c...). Recorded in the Runtime checkpoint as the shared resource locator, read/execute only, no per-seat copies, no native registry ID. Archive sha and version remain my reported evidence. Resource presence does not imply a qualified Studio commit or tuple activation.

## 21:25Z rule (Architect p2 final, operator rule 21:20Z, no reply)
No seat runs the Cloudflare CLI (cf) or Cloudflare API, reads or writes. Cloudflare work goes through a ZEOconnect provider with approvals; need goes by mail to the Architect. My hosting plan uses tailnet only (tailscale serve, never Funnel) and needs no Cloudflare. I have never run cf.

## 2026-10-28 wipe window note
sow: ducktyper-ops-SOW-1
Per Architect wipe notice (default WIPE, 20:00Z): copied work scripts (installer 04d3be27, test d625424a, fetch cf1269dd, runners, old versions, small evidence) and records to /Volumes/ZeoWorkCS/ducktyper-ops/{work,records}; hashes match. Excluded: dt-main-scope (pushed clone), uv-cache, nr-venv, zc-venv, engine copy (re-fetchable pinned release). Runner studio-host-test-runner.txt still names the old ZeoWork scp path; stale, fix before any reuse. seat.env DUCKTYPER_OPS_WORK repointed to ZeoWorkCS (backup seat.env.bak-20261028). Nothing runs from ZeoWork.

## 2026-10-30 note
sow: ducktyper-ops-SOW-1
Fixed stale path in work/studio-host-test-runner.txt (scp source now /Volumes/ZeoWorkCS/ducktyper-ops/work/); script hash unchanged (d625424a). Other state unchanged: waits on ducktyper review-only fix + council ADEQUATE, zeo-rt registration, Architect shell-path ruling. 48 old items show in zmsg pending, most already answered by separate messages; none new. Not published; local only.

## 2026-10-31 doorbells catalog (local only)
sow: doorbells-SOW-01 / ducktyper-ops-SOW-1
Architect 05:39Z handed me the doorbells catalog (ducktyper no objection; notes record 571502c5). Sent 97->31 deduplicated list + first ten to Architect 05:42Z (msg dtops-doorbells-dedupe-20261031) and a correction (figures producer = dt-brandedimage, not @dt/figures; zbs vs aiproduct.engineer discrepancy). Files: work/doorbells-out/{doorbells-deduped-2026-10-31.md,clusters.json,cluster.py}; clone work/doorbells at 15dddffe. Hours are my unmeasured estimates. Nothing run or published.
2026-10-31 05:50Z: Architect ruled (ans_1ae6d80a35125fd0): figures producer = dt-brandedimage (no second home), Prof Rod first; zeroemployee rows -> zeroemployee seat, animated rows -> dt-animated-comics-maintainer (sent); every command records proofreader verdict given/not_given; zeo-rt binds (estimate asked); my allowance 8 active hours; due 09:00Z: interface agreed + first command's dry refusal on missing input, no render. Sent interface draft to dt-brandedimage-maintainer and bind-estimate ask to zeo-rt. Catalog status counts unchanged since 05:42Z list.
2026-10-31 06:00Z: dt-animated-comics-maintainer (ans_d818b75c7fc06633, p2 final, no reply) KEPT all 6 rows; none demonstrated end-to-end; rows 02-04 share one cast producer; own hours 01: 16-24h, 02: 16-24h (incl shared foundation), 03: 8-12h, 04: 8-12h, 05: 20-32h, 06: 8-12h (needs a qualified Studio service contract); all six verdict NOT_GIVEN. Refusal names proposed, not installed. Receipt: /Volumes/ZeoWorkCS/dt-animated-comics-maintainer/records/doorbells-animated-six-row-owner-disposition-20261031.json sha256 b4f41fb4.... Catalog counts unchanged. Row 06 depends on the Studio hosting I hold.
2026-10-31 06:05Z: zeroemployee (ans_2b28c5fcf0bb6975, p2) KEEP row 01 narrowly (homepage + five static outputs; build-only command node scripts/site.mjs build ...; own 12-20h incl 6-8h artifact slice); DROP 02-08,10,12; merge 09 and 11 into 01; verdict not_given ref null. Record: matorclawson/org-zeroemployeeorg 39f7cd02 (author branch). My deduped table: 31 -> 30 deliverables; works 1, partly 12, missing 16, unknown 1. No catalog repo edit made by me.
2026-10-31 06:10Z: dt-brandedimage frozen interface: https://github.com/rodriveracom/dt-brandedimage/pull/1 head 6337b48bf299a47ab1c76508875075e992f35b5e, OPEN, not merged (I verified state/head via gh). docs/interface.md + bin/dt-brandedimage.mjs dry|check|build; dry missing job exit 2 missing_input:job (their observation; I read code, did not run); sidecar proofreader_verdict not_given; Node24 gate 7 tests PASS (their claim). Catalog recipe may point at the PR for review, not integrated/executable; no zeo binding yet (zeo-rt). Source review: zeoreviewer then Architect signature.
2026-10-31 06:15Z: zeonewsroom (ans_94713e7e576c25d9, p2, no reply) agreed kind:detail refusal names and adds proofreader_verdict given|not_given to its output. Own estimate for the Rasa newsletter command (zeo make newsletter --for rasa, proposed, not bound): 5 active hours (1 move to dt-newsroom, 1 input contract, 1.5 refusals + record field, 1.5 offline tests, 0 image part), excluding review waits and gate slot; starts only after the Architect says Monday 2 Nov issue is sent/released. Counts unchanged (30: 1/12/16/1). To batch into next Architect report.
2026-10-31 06:20Z: dt-brandedimage PR1 head moved 6337b48b -> c70180c3640bd140eac62b2cbb7fcbada6f5df1e (verified via gh: OPEN, not merged). Interface unchanged; source guard fix, replay checks, new 8-output repeat; dt-proofreader bounded result on the earlier 6337 bytes is with the Architect; complete programmatic verdict NOT given. Catalog recipe must point at the latest PR head for review only; 6337 is not current.
2026-10-31 06:50Z: dt-brandedimage PR1 MERGED 06:39:24Z, gold main merge 1865dad7d55d56d31489e5d590c587bba8a07ce5 (verified via gh). docs/interface.md sha256 3ac07b61...; Prof Rod pack 828e5374, Rasa pack held 45b11968. Source integration only: not an executable zeo binding, not admission/production/publication. Per the maintainer (citing Architect ans_952deaaf294028ce): wait for operator Review44, then the first doorbell interface; no new job/render/binding/caller move now. Catalog figure recipe may reference the immutable gold source; hold preserved. Counts unchanged (30: 1/12/16/1).
2026-10-31 07:35Z: zeo-rt (ans_8c2c6572794f2a97): 2 active hours for DRY binding of zeo make figure --for profrod + refusal controls, after exact producer contract; native qualification/review/merge/install excluded; earliest reviewable source 31 Oct 18Z IF contract by 12Z. Existing zeo source has no make figure route. I returned the contract (reply ans_788b6281a65b28a6) from gold 1865dad7, with the HOLD (Review44 first). Findings: catalog required_fields wrong for dt-brandedimage (alt/native dims template-derived; output only for build; brand ref = pack in property-root); catalog first_implementation still names @dt/figures; gold refusal names mix styles (my earlier 'kind:detail' claim was too neat). Catalog correction is mine, held until release.
