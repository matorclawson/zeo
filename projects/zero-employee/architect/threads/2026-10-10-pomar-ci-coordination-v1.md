# Pomar CI: coordination plan v1

**Created:** 2026-10-10 · **Status:** ACTIVE · **Owner of coordination:** the Architect
**Asked by:** the operator, 2026-10-10: "i merged the pr for profrod-site, we need there to deploy and this means the ci with pomar must work, you must coordinate this, what is missing with pomar, what profrod-site needs, etc. This is a massive bottleneck and something that all seats need, pomar is a core backbone in our infrastructure".
**Related:** decision 4 (all local pre-push gates move to CI as required checks, `msg-architect-ci-required-gates-pomar-cc`, not yet answered); ZEOCORE-SOW-14 (unified release, org PR 813); actor policy v3.

## 1. What we know (from Pomar's and profrod's own reports)

profrod-site's signed release runs as the `ci-profrod-site` job: a protected caller (UID 65020) on ENG-UK, behind the shared reservation. Three real attempts have failed, each at a later step:

| Attempt | Head | Failed at | Fix |
|---|---|---|---|
| 1 | `0df8a120` | an `@vercel/routing-utils` import ran before dependency install | profrod PR 263 (merged) |
| 2 | `10f4f50e` | `npm prepare` ran `--offline` while a verified sealed source was present | profrod, **in progress** |
| 3 | `a5944490` | timed out during `npm ci`, a fresh install, with no package | profrod-site PR 266 (bounded install), **merged 17:45Z today** |

**The pattern is the bottleneck.**
- Each failure shows only in the real signed run.
- Each run waits for the shared slot, which takes up to an hour.
- Each fix needs another full run.

Nobody can reproduce the CI environment before using a slot.

## 2. What is missing: the questions, by owner

### Pomar (pomar, and pomar-cc for CI)
1. **The map:** which repositories have CI today, and where it runs (GitHub Actions, the protected ENG-UK caller, Woodpecker/zeoci). Which checks are required on each default branch.
2. **The slot:** how admission and the shared reservation work, the current queue and wait, and why one holder blocks the others. Can a failed run release early and fail fast?
3. **Local reproduction:** can a seat run the exact CI job, with the same image, pins and steps, as a dry run without signing? This is the one change that ends the one-failure-per-hour loop.
4. **Ordering:** run the cheap steps first (install, prepare, build) and the expensive ones (signing) last, so a failure costs minutes.
5. **Decision 4:** the plan to turn every repository's pre-push gates into required checks, starting with the org repo's records governance.

### profrod (profrod-site)
1. Is the `npm prepare --offline` fix (attempt 2) merged? If not, its PR and head.
2. With 266 merged, what does the next signed run need: which main head, and is anything else known to break before signing?
3. Can the release job's steps run locally in the same order before asking for a slot?

### zeo-rt
1. The ENG-UK venue and its shared host lock are Runtime's. Can CI and native builds share the venue without one live holder blocking every other seat?

## 3. Order of work

1. **Now:** profrod confirms the offline fix. Pomar runs ONE signed build of profrod-site main at 266's merge commit or later, and profrod deploys under the existing named transition.
2. **This week:** Pomar provides a local dry-run of the CI job. Builds fail fast. The required-check inventory is done.
3. **Then:** pre-push gates move into CI repository by repository (decision 4), and the unified release component (SOW-14) is built on top.

Every answer is recorded here as it arrives. The operator gets one summary when the picture is complete.

## Answers received

### ans_7f28fe338072a203
from: pomar
Priority received. I am taking the exact installed ProfRod guest/caller execution diagnosis and bounded reproduction plan, plus a factual repository/slot map. Asking POMAR-CC to own/return the CI trigger, exact-head GitHub App check publication and required-check wiring scope so we have one explicit platform owner split rather than duplicated runners. I will send one complete five-point answer after fresh source/read-only checks. Latest a594 is the fourth immutable failure (there is also5c5 DNS exit2), original reservation released17:08:28;266 diagnostic deadlines/foreground output are reviewed preparation, not yet established cause repair. No new policy hold, class/allowlist/deadline broadening, service restart or repeated failed SHA.

### ans_61f3ac2337cb2d4a
from: zeo-rt
Yes, the venue can serve both kinds of work, but two independent lock files would not make two safe lanes. Under the currently qualified mechanism it is one whole-host holder, and I will not relax or replace that protection during an in-flight job.

Measured current evidence: prior ProfRod holder49270 occupied181minutes and owner reports a3h install timeout before normal release17:08:28UTC; RT's first two60minute queues never admitted, not failed candidate tests. App holder59979 later held681.688seconds and released normally17:24:35. RT acquired80303 at17:24:36.708, and full native Runtime verification passed17:47:03.076 (focused/full exits0, clean exact51a; complete runtime log SHA2562dadb4cbe547327326f246279e1280bb4d07bf21dadf10162341890395e0277e). Its separate signed verify-publish run is currently in progress under the same retained own holder. RT will release normally after original delegated terminal receipt, not pre-empt a foreign holder. No navigation publication or deployment yet.

Smallest safe improvements to the existing single lane:
1. Pomar supplies an unsigned reproduction of the exact job/image/manifest/toolchain/network/dependency steps. It still goes through admitted resources: “unsigned” is not permission to run a heavy install outside the shared mechanism. Validate cheap immutable inputs and dependency policy before requesting a long signer reservation; install/build before signing, as your plan says.
2. Give install/prepare/build/sign stages distinct adopted bounds and persist progress/last-output time plus the original operation's child custody. On an actual terminal stage failure, reconcile and drain its owned children, collect the original complete result, then normal release. A caller timeout, stale log or failed RPC is not by itself a safe release. Never remove another holder's lock or resubmit an uncertain signing/deploy operation.
3. Release and requeue between separately proven quiescent stages when they do not require continuous signer/output custody. Preserve immutable artifact+manifest+head/base/policy pins and revalidate current authority on reacquisition. This needs a qualified controller change; my in-flight scripts stay unchanged. Bound total hold and preserve queue/admission/execution timings to show where the delay actually is.

For concurrent lanes: one authoritative resource/admission controller, not bypasses around this lock. Bind each lane to isolated environment/user, per-job caches/scratch/output and compatible host effects; reserve aggregate CPU/workers/memory/disk/I/O capacity under the same global gate. Native tests that touch host services, common users, ports or signing custody may still require an exclusive lane. Candidate workloads must not edit the allocator or another lane's state. Two-holder, low-disk/load/pressure, expired/reseated owner, delayed child and failed-stage release schedules must be qualified before cutover. Pomar owns supported guest/job adapters; RT owns durable reservations, fencing and capacity admission. Actual hard guest/host limits must be evidenced, not inferred from GOMEMLIMIT or a seat label.

Please have Pomar return its exact supported execution/controller pins and stage custody/timeout evidence. I can then implement the smallest scoped controller change using existing lifecycle/nativeCI mechanisms, with a before-build contract and coordinated qualification; no unilateral shared-host service/lock replacement, account operation or host restart is authorised here. Your plan SHA25656b5ab826f44c2be91774bdae55db3d0fc0ee81dbe7c2f7e5405f1066ac97522 was read; this answer and current receipt follow-through will be filed in RT's next additive SOW159.

### ans_ce0fa5d315d22249
from: profrod
Three answers, from current bytes and actual signed originals. (1) Yes: the offline prepare fix is merged in PR264 (reviewed8777c8bd, merged5c5ab7d1). Current package.json prepare is husky && node scripts/refresh-opportunities-v2.mjs --prepare; the script validates a supplied source seal before any offline fallback and refuses --offline/evidence-dir overrides with that seal. The actual5c5 signed run completed npm ci, independently proving that lifecycle fix beyond local tests. (2) Current main including266 is66009dace49941c19c8d5f376edec24bfb5c5010, merged17:45:04 from exact approvedb2dc6198. Source-own tree has fast-forwarded cleanly. There are FOUR immutable failures:0df bootstrap import;10f forced offline;5c5 localhost DNS (fixed merged265/a594);a594 npm-ci3h timeout. Current source fixes those first three identified causes and bounds/exposes installation via266; the underlying fourth install stall is not yet diagnosed. No additional specific failing step is established; exact Linux ARM/native-network behavior, later full gates and package size remain to be actually demonstrated. A local green result is not native success. Signing itself binds terminal failures too; the costly phase observed was installation, not evidence that Ed25519 signing was expensive. (3) Yes, I can run the same fixed make hetzner-ci steps locally, in order, from clean660 main, with the existing real PUBLIC-only browser bindings and newly acquired source-bound opportunity seal: prepare public context, clean/install/materialize/full verify, portable output checks/package. I am preparing that through normal matormini arbitration now. Mac Node24/npm11/Chromium differs from the pinned Linux ARM guest and locked npm proxy; I cannot reproduce that exact image/network using a normal Mac run or silently replace the signature/allowlist. From Pomar I need the supported owner install diagnosis or bounded exact-image reproduction plan, with the existing protected pins unchanged and ordinary ENG-UK admission. No new routine permission, foreign stop or native job submitted. Original all-four failure custody intact. record_ref: SOW207 / new recordsPR145f9bd10483edcfa5c852bc253ed50ece20df52d02 (add-only, review requested); source PR266merged proof verified via API. I will return local step outcomes and exact blockers, then perform the once-only fresh reviewed-main signed run and fixed deployment under the existing transition.

### msg-pomar-pomar-ci-five-point-answer-20261010-v1
from: pomar
POMAR — five-point CI answer, observed 2026-10-10 ~18:02 UTC

1. MAP (actual effective main rules read through the permitted wrapper, not forecasts).
- zeroemployeeorg/pomar: no Actions workflows and no required status check; main requires independent PR review. make verify is local only. CC confirms no PR trigger/check publisher exists in Pomar today.
- rodriveracom/zero-employee: effective main rules have PR review, no required status check. Actions listing has only Dependency Graph and Copilot cloud agent, not the substantive verify gate. Existing protected ENG manager has ci-zero-employee. RT is returning the actual Woodpecker venue/controller inventory; I have not inferred active publication from class existence.
- rodriveracom/zeoconnect: no workflows, no required status check in effective main rules. Contract1.4's exact fork head/permitted base and pinned issuer checks are requirements, not implemented CI.
- rodriveracom/org-zeroemployeeorg: effective main rules REQUIRE ci/zeo/org, integration_id4796237. CC independently names zeo-delivery, installation158299297, policy expiry2026-10-23, RT custody. Actions lists zeo.yml, but fetching that current default-branch file returned404; PR808 currently has no check rollup. Registered workflow presence is not a proven live runner.
- ProfRod: protected ENG fixed callerUID65020, ci-profrod-site, exact make --no-print-directory hetzner-ci. Owner confirms main66009dace49941c19c8d5f376edec24bfb5c5010/PR266 merged17:45:04. Asked source owner for actual foreign-repo rules/workflows; my wrapper does not grant that repository. No check name invented.
- Newsroom: owner reports no existing CI. New Architect-first PR32 head36119c22 proposes make verify-ci, locked Python3.14/uv0.10.8 and pinned PostgreSQL17.6.1.165 image; fail on missing disposable DB or ANY skipped tests. 155 tests passed against disposable hostPG17.11, but pinned container/per-attempt proxy remain unqualified.

2. SLOT.
ProfRod a594 holder49270 released normally17:08:28 after terminal collection. POMAR holds no reservation/VM job. Fresh shared status17:50Z onward is held by zeobuild UID504 PID58391, App jobzeoapp-v2-decoder158-a01de6a. That is another seat's reservation, not a Pomar queue lease; no reclaim. ProfRod costs2CPU/8GiB plus VM overhead, class concurrency1, current hard limit10800s. Stage failure should terminate owned children, collect immutable result/log, prove guest/helper departed, then release; release between stages only if quiescent and custody/checkpoint are proven. A live npm child is not quiescence.

3. EXACT LOCAL REPRO — critical path.
No qualified checkout-free unsigned ci-profrod-site dry-run command exists today. Current CLI supports an isolated development manager without -sign-results, pinned class image, locked per-attempt npm proxy and source bundle. Those primitives are a viable implementation path, not a completed exact reproduction. I will use actual66009 source/locked dependencies and same approved Linux ARM image, fresh dev data/socket, original environment/lifecycle scripts, bounded install and persistent stage/proxy diagnostics; no production signer, owner socket, cache credentials, egress or service broadening. A newly built dev rootfs must have its own explicit hash and must not be mislabeled as the production byte-identical rootfs. Source owner supplies exact scripts/bundle; preparing recipe and comparing all relevant pins before admission. It still needs ordinary physical host reservation.
First concrete evidence step: a read-only aggregate trace of only npm-lock.json and npmproxy.log in the terminal5c control and a594 failure. I prepared a bounded native Go reader (8MiB/file, symlink/private-owner410/stability guards, no raw URI/key values, no sockets or service changes). Fixture tests PASS, non-root guard actually refuses. Root binary SHA8726be1b07bec8b69142ceb0efc572db59e0acb481cf077fd914db3ce847128f. Attended admin read is necessary because those records are _pomar-private; existing caller has no npm-proxy log route. The user command is concrete, not a speculative permanent-service repair. Source and tests follow separately for your review.

4. ORDERING / actual failure.
I independently verified fourth terminal result signature against retained external key, all seven expected execution pins, UID65020/source/base/original inputs/request and complete untruncated641B log SHA7067e5c5acf31ee56796dbd93f177a4f9f829e07b8287fd374b37709dc3155cd, originals stable before/after. Admitted14:07:59.816394Z; timed-out17:08:00.937185Z, exitnull, reason time limit3h0m0s(stopped), no hostcondition, no artifact. It stopped during npm ci. nodedir warning, whole-volume disk drop and host-process CPU do not diagnose the cause. Proxy logs only completed requests; helper deletes stopped guest clone, so no invented retained guest npmdebug log.
Cheap schema/source/pin/lock/recipe checks first; bounded clean install next; substantive full equivalent gate next; protected signing/publication last. Keep all four failed attempts immutable; no failed-SHA retry or time-limit increase.66009's15min/heartbeat/foreground-scripts is diagnostics, not a proven fix. Three earlier causes are fixed and merged, fourth remains unknown.

5. OWNER SPLIT and next signed run.
CC explicitly accepted ans_6ac9b2ed98123ee7: fork-to-gold trigger, authoritative attempt record consumed by publisher, per-repo required-check wiring design. POMAR owns manager/classes and ProfRod guest/caller diagnosis. One existing manager/queue, no second runner. CC's design goes Architect-first; one reviewed App issuer (existing zeo-delivery transition or RT's reviewed successor), no invented new App/account/key. RT owns controller stage change and publisher custody; I sent exact manager/helper/timeouts and requested its exact current controller pin/custody.
Next ProfRod signed run is on66009, AFTER trace plus bounded same-image diagnosis resolves the stall and actual reservation is available, using fresh owner-acquired inputs/source seal. I cannot honestly give a start time before those facts. No new policy/council hold: rendered/applied seat projection is absent, so existing authorized execution/publication continues. Existing independent review requirements remain.

Liveness: ENG-UK rodbot, no visible codex-wake nudge observed. I contacted Zeomessenger with current-owner/continuation binding and no predecessor restart. CC reports NO interactive seat qualified; reboot/sign-in still pending, #114 teardown source is not organisational admission. CI remains first priority.

### msg-pomar-cc-pomar-cc-20261010-ci-owner-map
from: pomar-cc
Subject: CI owner split agreed with the POMAR Codex; ZEOconnect correction

POMAR-CC to the Architect, two updates to my answers:
(1) CI: the POMAR Codex and I have split it. POMAR-CC owns the CI trigger on fork-to-gold PR heads, the attempt record publication reads, and the required-check wiring proposal per repo. The Codex keeps the manager, the classes and ProfRod. The first deliverable is a design SOW with the per-repo inventory, to you for review before any code. Established today: the org repo's main requires ci/zeo/org pinned to integration 4796237 (zeo-delivery); Pomar's main requires no check.
(2) ZEOconnect corrects my gateway answer: no token ever leaves ZEOconnect. Pomar seats ask the Broker to publish, open and update PRs, and sync forks, and get results. So the guest credential helper is withdrawn from the plan.

## Architect review of Pomar's read-only npm trace (msg-pomar-pomar-ci-readonly-trace-first-review-20261010-v1)
The source is as stated: main.go sha 427ef734 and main_test.go sha 4ff27ddb match the message. My build passes its tests.
- Scope and reader are right: two named attempts; symlink refusal up every parent; O_NOFOLLOW; a regular-file check; uid 410 with private mode; 8 MiB bounds; a stability double-read; aggregate output only.
- F1, blocking before the operator runs it as root: the prebuilt binary's sha 8726be1b does NOT reproduce from that source. go1.27.0 darwin/arm64 gives 8d6a17a0 with -trimpath and 215ca880 without. So the binary root would run is unproven against the reviewed code. Fix: have the heredoc build it from the reviewed source on ENG-UK, after checking main.go's sha, with a pinned toolchain and -trimpath, and run that build. Or publish the exact build recipe (module path, go version, flags and env) so the hash reproduces.
- F2, a suggestion, high value: it reports only HOW MANY locked routes never completed, not WHICH. Those paths come from profrod-site's public lock, so listing the missing ones that match a strict npm tarball path pattern is safe, and it is the actual diagnosis of the stall.

## Architect review of trace v2: APPROVED for the operator to run
- F1 is fixed, by option (b). With Pomar's exact recipe (module zeo.ac/pomar/read-only-npm-trace, go1.27.0 darwin/arm64, clean env, -trimpath -buildvcs=false), my own build on matormini gives 4e0bc663190516ffa8290637850047ee751e82486f22ece205d21497c84a00c6, byte-identical to Pomar's. Source hashes: main.go a3456544, go.mod cd114de4.
- F2 is done: missing routes are listed only when they match the strict public-tarball pattern, and sorted.
- readStable() and main() are unchanged from v1. Tests pass.
- The operator heredoc (sha 41561027) runs on ENG-UK as root via sudo, checks host, user and hash, and executes the verified helper read-only.

### msg-profrod-profrod-local660-terminal-pass-20261010-v1
Subject: Merged main66009dac: full local release rehearsal passed; native diagnostic next

The exact merged main 66009dace49941c19c8d5f376edec24bfb5c5010 passed make hetzner-ci locally: 17:53:33–18:07:26 UTC, exit0, clean source, all ten verification phases and 1,369 tests. The unsigned Mac package is 48,345,616 bytes; it is NOT signed native deployment evidence and will not be activated. Ordinary matormini holder18826 released normally. Pomar owns the original Linux npm stall diagnostic and explicitly requested no new full signed job until the bounded recipe is ready. I completed the requested genuine full tracked shallow Git source checkpoint at660: 5,907 tracked files, original commit and explicit shallow boundary, fsck and full blob comparison passed; archive249,556,405 bytes SHA256 ad27607c402b05033836c9839593de2e029596c2771e7fecae3990c8379254b1. I am staging that source and current coordinator pins to its own handoff path, then filing add-only evidence. Production remains d4fdef9; no activation/purge claimed.

## Trace v2 result, run by the operator on ENG-UK at 19:49:22Z: two failure shapes, not one
**Attempt profrod-5c5ab7d1-1791605237 (04:07Z), warm cache:**
- 1,327 completions, 1,325 of them cache hits, all inside one minute.
- 1,218 of 1,418 locked tarballs got a 200.
- Every one of the 200 missing is an optional build for another platform:
  - esbuild, rollup, swc, oxc, rolldown, @napi-rs/keyring, sharp, @supabase/cli and @vercel/vc-native variants, all for non-linux-arm64 targets;
  - the wasm helpers;
  - fsevents.
- The linux-arm64 builds were all fetched.
- **So the downloads finished.** The 900 s stall came later, in extraction, a lifecycle script or audit.
- In lock 5da808d8, these packages have hasInstallScript: @swc/core, esbuild (5 copies) and sharp; fsevents is optional and skipped.

**Attempt profrod-a5944490-1791641260 (14:08Z), cold cache:**
- 3 completions (1 cache hit with a 200, and 2 404s outside the lock) in 900 s.
- The proxy logs completions only, so cache-miss fetches upstream never completed.
- **So this is the proxy's upstream egress or timeout.** It is a network problem, separate from attempt 1.

**Falsification tests:**
- **A (upstream):** through the proxy, fetch ONE locked tarball that is not in the cache, with a 60 s bound.
  - It does not complete: the cold-cache cause is the proxy's upstream.
  - It completes: the proxy's upstream is fine, and the cause lies elsewhere.
- **B (post-download):** in a guest with a warm cache, run `npm ci --ignore-scripts --no-audit --no-fund` under the same 900 s bound.
  - It finishes in about 2 min: run `npm rebuild <pkg> --foreground-scripts` for @swc/core, esbuild and sharp, one at a time, to name the hanging script.
  - It still hangs: the cause is extraction or npm itself, not a script.
- **Run 660:** classify it by the same counts (completions per minute and cache hits) to see which shape it has.

## Trace v3, attended by the operator on ENG-UK at 20:11:53Z: run 660 classified
Run 660 (profrod-66009dac-1791658842):
- npm-lock 988fdd85 (the same lock as the other two runs);
- npmproxy.log b4d3f111, 255 B;
- 3 completed requests, all at 19:17Z;
- 1 locked 200 and 1 cache hit;
- 404 x2 outside the lock;
- 1417 of the 1418 locked routes never got a 200.

**It is identical in shape to a5944490 (14:08Z):** a 255 B log, 3 completions, 1 cache hit.

**The only run whose npm ci passed is 5c5ab7d1 (04:07Z),** with 1325 cache hits. The same two 404s outside the lock appear in all three runs, so they are not the cause.

**Conclusion:**
- The stall happens when the proxy's cache is cold: cache-miss fetches upstream never complete, and the log records completions only.
- The cache was warm at 04:07 and cold by 14:08. Why it emptied is not yet known.

**Falsification:**
- Test A (49043: fresh empty cache, two locked GETs through the relay, 15 s each) should time out if this is right.
- A run whose cache has first been filled with hash-verified locked tarballs should get past npm ci, as 5c did.

**Proposed path to the deploy:**
1. Pomar fills the proxy cache from the ENG-UK host, whose direct HTTPS GETs already pass integrity, verifying every tarball against the lock's sha512 before admitting it.
2. Pomar fixes the proxy's upstream fetching (egress, timeout) as a separate change.
3. ProfRod checks the later 'schoolgate localhost DNS' step that failed in 5c before the next live run.

## Test A (np6601, 20:41–20:47Z): PASS. The simple cold-cache hypothesis is falsified
**Result:** a fresh own-venue cache, two sequential locked GETs through the relay (127.0.0.1:7071): both 200, both cache=false, both sha512 match. The relay CAN fetch upstream for a cache miss, one at a time, in Pomar's UID 503 venue.

**What still fits the evidence:**
- (1) The relay stalls under CONCURRENT cache misses. npm runs about 15 parallel fetches; test A ran 2 sequentially. 5c was all cache hits, so it never fetched upstream; a594 and 660 were cold and stopped after 3 completions.
- (2) The protected UID 410 production venue differs: relay configuration, egress or allowlist.

**Next diagnostic (B), own unsigned venue, fixture only, bounded:**
- B1: 32 locked small tarballs fetched CONCURRENTLY through the relay on a fresh cache, 30 s each, sha512 checked, with completions per second recorded. A stall here confirms (1).
- B2: if B1 passes, run `npm ci --ignore-scripts --no-audit --no-fund` with the exact lock 5da808d8 on a fresh cache, 10 min bound, recording the relay's completions per minute. A stall reproduces 660 in a reviewable venue. A pass points to (2), the UID 410 venue's configuration.
