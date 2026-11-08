---
genre: checkpoint
created: "2026-10-26"
updated: "2026-10-26"
seat: dt-x-capture-maintainer
sow: dt-x-capture-SOW-01
sow_rev: 8
status: HELD
---

# Capture Council205 repair — signed framing and cancellation controls

**Created:**2026-10-26 · **Last-updated:**2026-10-26 · **Status:** HELD for independent receiving and main reconciliation.
Evidence cutoff: 2026-10-26T00:58:58Z. Actor/provider Codex, native01a16bcb-8a35-7e91-a238-48549b340cc9,
sole dt-x-capture-maintainer under capture01rev8 and the existing source-only phase.
[Previous checkpoint](https://github.com/matorclawson/org-zeroemployeeorg/blob/5ca1eb04826698a1f3c00441221a4e3a709c84b5/projects/dt-fetch/evidence/dt-x-capture/EXECUTION-CHECKPOINT-20261025T220509Z.md)
preserves the earlier product, records and dependency context.

## Executed change

Council's exact090f7e75 review found no blocking source defect, but P2 tests failed
to kill guards: unsigned bad-frame fixtures always refused downstream, and
cancellation could pass through the15second timeout. Actual worker mutation of
the sole post-TENTATIVE Stop/Erase guard still passed43tests. This was a real
validation gap, not accepted evidence of safe guard coverage.

Implemented [7c10ca652ac53b214a14fb53e04c29c4f410f27d](https://github.com/matorclawson/dt-x-capture/commit/7c10ca652ac53b214a14fb53e04c29c4f410f27d),
parent090f7e75, tree8a672411774431488ead0fe2af5b09dd4f76f5a0. Six existing paths
within client11 changed: README, model/transport and their three existing test
files. Worker production code is byte-identical to090f. Changes add validly
signed bad-frame cases, observable pre-read/stream bounds, deterministic durable
write and crypto pauses, prompt abort-before-late-delivery assertions, current
credential/nonce/result fences and single-field claim/header/freshness vectors.
Every existing test remains;60 tests now pass.

Production delta is exactly two TextDecoder options: ignoreBOM:true preserves a
leading BOM so canonical JSON/base64url parsing refuses it. Tests sign actual
BOM-prefixed protected header/payload bytes and provide a BOM-prefixed wire body.
No worker guards, retry policy, permissions, owner configuration or endpoints
were loosened. No live key, pairing, source/DT admission or network acquisition.

README now explicitly states the40distinct-post LOCAL-STORAGE-LIFETIME cap,
parent-era post-time skew refusing the queue until erasure, and the inability
to learn a different later refusal by replacing an immutable held result.
P3 popup comparison remains a usability receiving item: local pin/challenge must
be displayed by protocol, while confirmation must come from the independently
trusted management surface. Documentation does not prove where the operator read.
No actual management/live adoption is supplied.

## Verification and limits

Observed full make verify at exact7c10ca6: HOST Mac-mini.local, Nodev26.7.0,
HEAD/TREE unchanged, DIRTY0 before/after, EXIT0,60tests and5syntax checks. Log SHA256
338fd81e4dd1c326e7e13482a0c82c765bbc69450213e365737f29652b5bfc27.
One at a time,28 syntax-valid guard/BOM mutants were applied and restored; all28
failed intended assertions, not syntax/setup errors. Each diff and complete
output is embedded below; display blocks normalize trailing whitespace, while
the final JSON appendix preserves exact original UTF8 strings for hash checking. These bounded offline runs took seconds; no installs
or external network. Mutation manifest SHA256
fc71aa3da2a37dd5593f61fc4ecaa1aa3a8f20377af847709799b049d4b93d90,
bound to the exact committed baseline source pins.

The current head needs Council re-receiving; this report does not self-approve
P2 closure or transfer earlier wire/Chrome receiving to a changed head. Zeofetch's
bounded offline wire receipt was for090f. Actual native Chrome still awaits the
Pomar-supported localhost profile following the ENG sandbox failure. The shipping
worker policy remains null and cannot pair/send; actual iMac observations and
full Chrome-to-DT/Newsroom consumer acceptance remain absent.

Operator00:08 priority now allows one OPEN PR including drafts: PR2 retained,
PR3 closed with pointer, branches preserved. This source-only branch has no PR.
Actual parent main integration, rebase and fresh final gate still precede one
normal next PR; independent security/wire/DT and live-use conditions remain.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Council205 P2 controls | Implemented/tested; submitted for re-receiving |7c10ca6;60+5PASS;28/28 assertion kills | Council independent check/current-head disposition | Maintainer / Council |
| BOM and documented limits | Two-line source fix plus docs/tests | Signed BOM header/payload and wire-body negatives | Independent review; popup usability remains explicit | Maintainer / Council / management owner |
| Parent and retained privacy | PR2 open at last read; PR3 closed by one-open rule |8281 fresh verdict;5e7 accepted branch | Signature/check/normal merge, then reconcile successors | Architect / Council / merger / maintainer |
| Native Chrome and full outcome | Not qualified/accepted | Prior ENG failure; local trial release only | Actual permitted profile/run, operator result, DT owner proofs | Pomar / Zeofetch / Root / Architect / DT |

Next concrete action: Council reviews this exact-head repair and returns any
remaining actionable findings; maintain the source-only branch until parent main
reconciliation. No new source PR or standalone deployment. Existing Messenger
wake registration and named receiving completion events provide continuation;
no unattended background gate/browser job. Report is records-branch publication
pending normal carry, separate from source/product acceptance.

## Exact-head full gate

```text
HEAD 7c10ca652ac53b214a14fb53e04c29c4f410f27d
TREE 8a672411774431488ead0fe2af5b09dd4f76f5a0
HOST Mac-mini.local
NODE v26.7.0
DIRTY 0
ARGV make verify
node --check model.mjs
node --check extractor.mjs
node --check transport.mjs
node --check worker.mjs
node --check popup.mjs
node --test test/*.test.mjs
✔ serialized isolated function extracts actual rendered author, URL, text and time (1.592458ms)
✔ private, clipped, offscreen, line-clamped and foreign identity posts are not captured (1.65475ms)
✔ wrong host, login/messages and hidden documents refuse without navigation or network (2.24775ms)
✔ only the current status post is selectable; author icons refuse across languages (0.8855ms)
✔ action popup taking page focus does not prevent active visible-tab capture (0.2745ms)
✔ rendered quotation is distinct; partial quotation is explicit and never fetched (0.344959ms)
✔ capture preserves exact text, explicit context and byte provenance (3.8685ms)
✔ untrusted identities, hidden text, dates, media and extra fields refuse (0.430792ms)
✔ total payload cap and wrong source page refuse (0.41375ms)
✔ local reservation is held, deduplicated, bounded, stopped and clock guarded (2.647125ms)
✔ unsigned historical claims never make current UI say Saved (0.728833ms)
✔ expiry and erasure remove bodies without resetting quota or enabling replay (1.169125ms)
✔ independent PyCA public golden verifies with built-in WebCrypto; corrupt/truncated refuse (2.375792ms)
✔ every signed action binding, stage, time, pin, algorithm and canonical encoding is enforced (9.409792ms)
✔ pairing validates locally computed whole raw-key pin and every claim binding (0.770209ms)
✔ source timestamp plus one second refuses; exact captured time is valid (0.16225ms)
✔ each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (3.003792ms)
✔ pairing start independently binds nonce, actual extension origin and device (0.333583ms)
✔ a correctly signed BOM-prefixed protected header or payload is noncanonical and refuses (1.232625ms)
✔ shipping manifest grants only the explicitly approved capabilities (3.670291ms)
✔ v7 transport fixes HTTPS and all fetch options, original body and nonce (18.295084ms)
✔ missing pairing and mismatched pin refuse without HTTP; lost requests never retry or echo secrets (1.17025ms)
✔ signed refused200 verifies; unsigned error statuses, redirects, cache, lengths and streams remain UNKNOWN (4.660833ms)
✔ 15s bound settles even a fetch that ignores abort; no delayed dispatch/retry (0.195958ms)
✔ only empty202 claim can continue; start202 or nonempty202 refuses (0.237292ms)
✔ valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (3.020208ms)
✔ declared response cap is enforced before acquiring or reading a valid signed body (0.770625ms)
✔ streamed response cap cancels at the first over-cap chunk before any extra read (1.174208ms)
✔ an outer UTF8 BOM cannot be stripped to turn a malformed response into valid JOSE (1.007875ms)
✔ real worker plumbing: held by default, exact retry receipt, storage failure and stop (23.939542ms)
✔ expired local bodies are purged after suspension and never submitted after pairing (1.611583ms)
✔ erase aborts UNKNOWN submission, clears bodies and preview, and preserves replay refusal after restart (2.136833ms)
✔ legacy queues use original capture age and admitted records migrate without bodies (0.885125ms)
✔ failed erasure is not acknowledged and duplicate/status clocks survive restart (1.441875ms)
✔ lost response remains UNKNOWN across restart and explicit retry keeps original bytes and identity (3.718666ms)
✔ a late admitted response after erase was requested cannot restore a body or say Saved (1.039333ms)
✔ time advancing during storage reads is not mistaken for clock rollback (0.393625ms)
✔ rollback cannot prevent body erasure or forgetting the receiver (1.224459ms)
✔ corrupt data is erasable; partial identity recovery stays locked across restart (1.071ms)
✔ rejected storage protection blocks capture without an unhandled rejection, but privacy cleanup works (0.477792ms)
✔ old held page paths retire before pairing or replay without changing quota (2.578709ms)
✔ shipping worker has no adopted config: paste and pairing refuse with zero network (0.372083ms)
✔ lost first POST plus re-pair preserves original tentative generation and never redispatches (1.871084ms)
✔ same immutable result accepts fresh status nonce once; replayed wrapper remains UNKNOWN (5.70425ms)
✔ forget aborts a pending request and prevents late acceptance or restored credentials (1.535041ms)
✔ pairing binds real extension origin, full local fingerprint, explicit bounded polls and single claim (1.266167ms)
✔ two concurrent clicks consume one request and cannot create a second POST (1.458625ms)
✔ clock rollback during HTTP cannot yield an accepted response (1.670875ms)
✔ lost claim and wrong fingerprint erase pending secrets without a recovery or retry (0.328ms)
✔ legacy UNKNOWN without original generation never inherits today's pair or re-POSTs (1.002666ms)
✔ Stop Erase Forget and pair-start during the TENTATIVE write send zero capture POSTs (2.705709ms)
✔ all four cancellation actions settle promptly before a valid signed late fetch ignoring abort is delivered (4.77525ms)
✔ cancellation during signature verification prevents even the post-submit credential read (1.252792ms)
✔ current credential drift after submit cannot accept the old-generation signed response (1.249791ms)
✔ a changed durable request nonce after submit cannot be consumed by an older response (1.477541ms)
✔ Stop during the final durable acceptance write suppresses the accepted UI result (1.846709ms)
✔ a different validly signed immutable result for the same capture remains UNKNOWN (3.1825ms)
✔ an invalid actual extension origin refuses pairing before the network (0.153459ms)
✔ forget at claim transport completion cannot restore pending secrets from an empty202 (0.251958ms)
✔ forget during claimed key validation cannot persist or expose a new credential (0.503208ms)
ℹ tests 60
ℹ suites 0
ℹ pass 60
ℹ fail 0
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 119.542541

HEAD_AFTER 7c10ca652ac53b214a14fb53e04c29c4f410f27d
TREE_AFTER 8a672411774431488ead0fe2af5b09dd4f76f5a0
DIRTY_AFTER 0
EXIT 0
```

## Mutation diffs and complete intended failures

All public signing uses the explicitly insecure test scalar1 fixture. No service
key or credential is present. Cap tests additionally assert bounded reader work,
so downstream parser refusal cannot hide a removed transport bound.

### tentative-stop-erase-epoch

Intended test: during the TENTATIVE write. EXIT 1; assertion kill: true.

```diff
--- worker.mjs
+++ worker.mjs.mutant
@@ -131,7 +131,6 @@
   tx.request = {nonce, path, response_generation: pair.credential_generation};
   entry.state = "unknown"; entry.receipt = null;
   await saveState(reserved.state); // TENTATIVE + outstanding nonce are durable BEFORE fetch.
-  if (epoch !== started || stopRequested) return uiResult(entry, reserved.duplicate);
   if (Date.now() >= entry.expires_at) {
     await saveState(expireBodies(reserved.state, Date.now())); refuse("capture-retired");
   }
```

```text
✖ Stop Erase Forget and pair-start during the TENTATIVE write send zero capture POSTs (17.869458ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 62.193375

✖ failing tests:

test at test/worker.test.mjs:528:1
✖ Stop Erase Forget and pair-start during the TENTATIVE write send zero capture POSTs (17.869458ms)
  AssertionError [ERR_ASSERTION]: stop

  1 !== 0

      at file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:544:65
      at async withWorker (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:148:5)
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:530:5)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: false,
    code: 'ERR_ASSERTION',
    actual: 1,
    expected: 0,
    operator: 'strictEqual',
    diff: 'simple'
  }
```

### listener-abort

Intended test: all four cancellation actions settle promptly. EXIT 1; assertion kill: true.

```diff
--- worker.mjs
+++ worker.mjs.mutant
@@ -260,7 +260,7 @@
   if (sender.id !== chrome.runtime.id || sender.url !== chrome.runtime.getURL("popup.html") ||
       !message || typeof message.type !== "string") return false;
   if (["stop", "erase-bodies", "forget-receiver", "pair-start"].includes(message.type)) {
-    epoch++; selection = null; controller?.abort();
+    epoch++; selection = null;
     if (message.type === "stop" || message.type === "erase-bodies") stopRequested = true;
   }
   const run = tail.then(() => handle(message));
```

```text
✖ all four cancellation actions settle promptly before a valid signed late fetch ignoring abort is delivered (1023.591791ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 1075.9315

✖ failing tests:

test at test/worker.test.mjs:550:1
✖ all four cancellation actions settle promptly before a valid signed late fetch ignoring abort is delivered (1023.591791ms)
  AssertionError [ERR_ASSERTION]: cancellation must settle before the 15-second HTTP timeout
      at Timeout._onTimeout (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:510:44)
      at listOnTimeout (node:internal/timers:685:17)
      at process.processTimers (node:internal/timers:618:7) {
    generatedMessage: false,
    code: 'ERR_ASSERTION',
    actual: undefined,
    expected: undefined,
    operator: 'fail',
    diff: 'simple'
  }
```

### post-submit-epoch

Intended test: cancellation during signature verification. EXIT 1; assertion kill: true.

```diff
--- worker.mjs
+++ worker.mjs.mutant
@@ -138,7 +138,6 @@
   controller = new AbortController();
   try {
     const receipt = await submit(entry, pair, {policy, nonce, status, fetcher, signal: controller.signal});
-    if (epoch !== started || stopRequested) return uiResult({...entry, state: "unknown"}, reserved.duplicate);
     const currentPair = await checkedPair((await chrome.storage.local.get("receiver_auth")).receiver_auth,
       policy, Math.floor(Date.now() / 1000));
     if (epoch !== started || currentPair.token !== pair.token || currentPair.credential_generation !== pair.credential_generation ||
```

```text
✖ cancellation during signature verification prevents even the post-submit credential read (18.028709ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 62.221208

✖ failing tests:

test at test/worker.test.mjs:573:1
✖ cancellation during signature verification prevents even the post-submit credential read (18.028709ms)
  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:

  1 !== 0

      at file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:585:94
      at async withWorker (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:148:5)
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:574:3)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: true,
    code: 'ERR_ASSERTION',
    actual: 1,
    expected: 0,
    operator: 'strictEqual',
    diff: 'simple'
  }
```

### current-credential-recheck

Intended test: current credential drift after submit. EXIT 1; assertion kill: true.

```diff
--- worker.mjs
+++ worker.mjs.mutant
@@ -141,8 +141,7 @@
     if (epoch !== started || stopRequested) return uiResult({...entry, state: "unknown"}, reserved.duplicate);
     const currentPair = await checkedPair((await chrome.storage.local.get("receiver_auth")).receiver_auth,
       policy, Math.floor(Date.now() / 1000));
-    if (epoch !== started || currentPair.token !== pair.token || currentPair.credential_generation !== pair.credential_generation ||
-        tx.request?.nonce !== nonce) refuse("receipt-unavailable");
+
     const latest = await readState();
     const live = latest.entries.find(e => e.post_key === entry.post_key);
     if (epoch !== started || latest.stopped || !live?.transaction || live.state === "retired" ||
```

```text
✖ current credential drift after submit cannot accept the old-generation signed response (18.198917ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 63.108958

✖ failing tests:

test at test/worker.test.mjs:590:1
✖ current credential drift after submit cannot accept the old-generation signed response (18.198917ms)
  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:

  'held' !== 'unknown'

      at file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:597:12
      at async withWorker (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:148:5)
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:591:3)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: true,
    code: 'ERR_ASSERTION',
    actual: 'held',
    expected: 'unknown',
    operator: 'strictEqual',
    diff: 'simple'
  }
```

### durable-current-nonce

Intended test: changed durable request nonce. EXIT 1; assertion kill: true.

```diff
--- worker.mjs
+++ worker.mjs.mutant
@@ -145,8 +145,7 @@
         tx.request?.nonce !== nonce) refuse("receipt-unavailable");
     const latest = await readState();
     const live = latest.entries.find(e => e.post_key === entry.post_key);
-    if (epoch !== started || latest.stopped || !live?.transaction || live.state === "retired" ||
-        live.transaction.request?.nonce !== nonce || live.sha256 !== entry.sha256) refuse("receipt-unavailable");
+
     const result = immutableResult(receipt);
     if (live.transaction.result !== null && live.transaction.result !== result) refuse("receipt-unavailable");
     live.transaction.confirmed = true; live.transaction.result = result; live.transaction.request = null;
```

```text
✖ a changed durable request nonce after submit cannot be consumed by an older response (18.879667ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 62.961625

✖ failing tests:

test at test/worker.test.mjs:602:1
✖ a changed durable request nonce after submit cannot be consumed by an older response (18.879667ms)
  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:

  'held' !== 'unknown'

      at file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:609:12
      at async withWorker (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:148:5)
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:603:3)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: true,
    code: 'ERR_ASSERTION',
    actual: 'held',
    expected: 'unknown',
    operator: 'strictEqual',
    diff: 'simple'
  }
```

### post-write-ui-epoch

Intended test: Stop during the final durable acceptance write. EXIT 1; assertion kill: true.

```diff
--- worker.mjs
+++ worker.mjs.mutant
@@ -155,7 +155,6 @@
     live.state = "held";
     if (receipt.stage === "refused") latest.entries = latest.entries.map(e => e === live ? retire(e) : e);
     await saveState(latest);
-    if (epoch !== started || stopRequested) return uiResult({...entry, state: "unknown"}, reserved.duplicate);
     return {...uiResult(live, reserved.duplicate), message: receipt.stage === "refused"
       ? "Refused by the verified receiver; not saved. This post cannot be replayed." : "Held, not saved"};
   } catch {
```

```text
✖ Stop during the final durable acceptance write suppresses the accepted UI result (18.163833ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 61.677667

✖ failing tests:

test at test/worker.test.mjs:615:1
✖ Stop during the final durable acceptance write suppresses the accepted UI result (18.163833ms)
  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:

  'held' !== 'unknown'

      at file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:628:14
      at async withWorker (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:148:5)
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:616:3)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: true,
    code: 'ERR_ASSERTION',
    actual: 'held',
    expected: 'unknown',
    operator: 'strictEqual',
    diff: 'simple'
  }
```

### immutable-result-conflict

Intended test: different validly signed immutable result. EXIT 1; assertion kill: true.

```diff
--- worker.mjs
+++ worker.mjs.mutant
@@ -148,7 +148,7 @@
     if (epoch !== started || latest.stopped || !live?.transaction || live.state === "retired" ||
         live.transaction.request?.nonce !== nonce || live.sha256 !== entry.sha256) refuse("receipt-unavailable");
     const result = immutableResult(receipt);
-    if (live.transaction.result !== null && live.transaction.result !== result) refuse("receipt-unavailable");
+
     live.transaction.confirmed = true; live.transaction.result = result; live.transaction.request = null;
     // Single-worker queue + one capture_state write consumes the retained nonce
     // together with the result. No UI acceptance before durable write succeeds.
```

```text
✖ a different validly signed immutable result for the same capture remains UNKNOWN (20.152959ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 64.287333

✖ failing tests:

test at test/worker.test.mjs:634:1
✖ a different validly signed immutable result for the same capture remains UNKNOWN (20.152959ms)
  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:

  'held' !== 'unknown'

      at file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:643:12
      at async withWorker (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:148:5)
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:635:3)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: true,
    code: 'ERR_ASSERTION',
    actual: 'held',
    expected: 'unknown',
    operator: 'strictEqual',
    diff: 'simple'
  }
```

### actual-extension-origin

Intended test: invalid actual extension origin. EXIT 1; assertion kill: true.

```diff
--- worker.mjs
+++ worker.mjs.mutant
@@ -177,7 +177,7 @@
       device_ref: policy.device_ref};
     // Chrome extension URL .origin can be "null" in generic URL implementations.
     action.extension_origin = chrome.runtime.getURL("").replace(/\/$/, "");
-    if (!/^chrome-extension:\/\/[a-p]{32}$/.test(action.extension_origin)) refuse("pairing-unavailable");
+
     controller = new AbortController();
     try {
       const pending = await pairingPending(await exchange(PAIRINGS, encode(action),
```

```text
✖ an invalid actual extension origin refuses pairing before the network (3.179417ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 51.825167

✖ failing tests:

test at test/worker.test.mjs:650:1
✖ an invalid actual extension origin refuses pairing before the network (3.179417ms)
  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:
  + actual - expected

  + 'receipt-unavailable'
  - 'pairing-unavailable'

      at withWorker.extensionId (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:653:12)
      at async withWorker (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:148:5)
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:651:3)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: true,
    code: 'ERR_ASSERTION',
    actual: 'receipt-unavailable',
    expected: 'pairing-unavailable',
    operator: 'strictEqual',
    diff: 'simple'
  }
```

### claim-transport-epoch

Intended test: forget at claim transport completion. EXIT 1; assertion kill: true.

```diff
--- worker.mjs
+++ worker.mjs.mutant
@@ -208,7 +208,6 @@
         challenge: pending.challenge, client_nonce: pending.client_nonce,
         extension_origin: pending.extension_origin, device_ref: pending.device_ref}),
       {pairing: true, authorization: "Pairing " + pending.poll_secret, fetcher, signal: controller.signal});
-      if (epoch !== started) refuse("pairing-unavailable");
       if (value === null) {
         if (Math.floor(Date.now() / 1000) >= pending.expires_at) refuse("pairing-unavailable");
         pending.next_poll_at = Math.floor(Date.now() / 1000) + 5;
```

```text
✖ forget at claim transport completion cannot restore pending secrets from an empty202 (10.539166ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 95.384416

✖ failing tests:

test at test/worker.test.mjs:657:1
✖ forget at claim transport completion cannot restore pending secrets from an empty202 (10.539166ms)
  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:

  true !== false

      at file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:667:14
      at async withWorker (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:148:5)
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:658:3)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: true,
    code: 'ERR_ASSERTION',
    actual: true,
    expected: false,
    operator: 'strictEqual',
    diff: 'simple'
  }
```

### claim-key-validation-epoch

Intended test: forget during claimed key validation. EXIT 1; assertion kill: true.

```diff
--- worker.mjs
+++ worker.mjs.mutant
@@ -216,7 +216,6 @@
         return {message: "Approval pending. You may explicitly check again after five seconds; no background poll runs."};
       }
       const pair = await pairingClaimed(value, pending, policy, Math.floor(Date.now() / 1000));
-      if (epoch !== started) refuse("pairing-unavailable");
       await chrome.storage.local.set({receiver_auth: pair});
       return {message: "Receiver paired for this single operator. Source and DT admission remain unavailable."};
     } catch {
```

```text
✖ forget during claimed key validation cannot persist or expose a new credential (13.802667ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 60.112416

✖ failing tests:

test at test/worker.test.mjs:673:1
✖ forget during claimed key validation cannot persist or expose a new credential (13.802667ms)
  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:

  true !== false

      at file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:686:14
      at async withWorker (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:148:5)
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:674:3)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: true,
    code: 'ERR_ASSERTION',
    actual: true,
    expected: false,
    operator: 'strictEqual',
    diff: 'simple'
  }
```

### start-client-nonce

Intended test: pairing start independently binds. EXIT 1; assertion kill: true.

```diff
--- model.mjs
+++ model.mjs.mutant
@@ -306,8 +306,7 @@
 export async function pairingPending(value, action, now) {
   try {
     exactKeys(value, ["schema", "pairing_id", "challenge", "client_nonce", "extension_origin", "device_ref", "kid", "public_key", "expires_at", "poll_secret"]);
-    if (value.schema !== "dt-x-pairing-pending/v1" || value.client_nonce !== action.client_nonce ||
-        value.extension_origin !== action.extension_origin || value.device_ref !== action.device_ref ||
+    if (value.schema !== "dt-x-pairing-pending/v1" || value.extension_origin !== action.extension_origin || value.device_ref !== action.device_ref ||
         typeof value.kid !== "string" || !REF.test(value.kid) || !Number.isSafeInteger(value.expires_at) ||
         value.expires_at <= now || value.expires_at > now + 300) refuse();
     unbase64(value.pairing_id, 16); unbase64(value.challenge, 16); unbase64(value.poll_secret, 32); unbase64(value.client_nonce, 32);
```

```text
✖ pairing start independently binds nonce, actual extension origin and device (2.7855ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 46.293792

✖ failing tests:

test at test/model.test.mjs:201:1
✖ pairing start independently binds nonce, actual extension origin and device (2.7855ms)
  AssertionError [ERR_ASSERTION]: Missing expected rejection.
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/model.test.mjs:208:5)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: false,
    code: 'ERR_ASSERTION',
    actual: undefined,
    expected: undefined,
    operator: 'rejects',
    diff: 'simple'
  }
```

### start-extension-origin

Intended test: pairing start independently binds. EXIT 1; assertion kill: true.

```diff
--- model.mjs
+++ model.mjs.mutant
@@ -307,7 +307,7 @@
   try {
     exactKeys(value, ["schema", "pairing_id", "challenge", "client_nonce", "extension_origin", "device_ref", "kid", "public_key", "expires_at", "poll_secret"]);
     if (value.schema !== "dt-x-pairing-pending/v1" || value.client_nonce !== action.client_nonce ||
-        value.extension_origin !== action.extension_origin || value.device_ref !== action.device_ref ||
+        value.device_ref !== action.device_ref ||
         typeof value.kid !== "string" || !REF.test(value.kid) || !Number.isSafeInteger(value.expires_at) ||
         value.expires_at <= now || value.expires_at > now + 300) refuse();
     unbase64(value.pairing_id, 16); unbase64(value.challenge, 16); unbase64(value.poll_secret, 32); unbase64(value.client_nonce, 32);
```

```text
✖ pairing start independently binds nonce, actual extension origin and device (3.058458ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 47.84625

✖ failing tests:

test at test/model.test.mjs:201:1
✖ pairing start independently binds nonce, actual extension origin and device (3.058458ms)
  AssertionError [ERR_ASSERTION]: Missing expected rejection.
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/model.test.mjs:208:5)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: false,
    code: 'ERR_ASSERTION',
    actual: undefined,
    expected: undefined,
    operator: 'rejects',
    diff: 'simple'
  }
```

### start-device-ref

Intended test: pairing start independently binds. EXIT 1; assertion kill: true.

```diff
--- model.mjs
+++ model.mjs.mutant
@@ -307,8 +307,7 @@
   try {
     exactKeys(value, ["schema", "pairing_id", "challenge", "client_nonce", "extension_origin", "device_ref", "kid", "public_key", "expires_at", "poll_secret"]);
     if (value.schema !== "dt-x-pairing-pending/v1" || value.client_nonce !== action.client_nonce ||
-        value.extension_origin !== action.extension_origin || value.device_ref !== action.device_ref ||
-        typeof value.kid !== "string" || !REF.test(value.kid) || !Number.isSafeInteger(value.expires_at) ||
+        value.extension_origin !== action.extension_origin || typeof value.kid !== "string" || !REF.test(value.kid) || !Number.isSafeInteger(value.expires_at) ||
         value.expires_at <= now || value.expires_at > now + 300) refuse();
     unbase64(value.pairing_id, 16); unbase64(value.challenge, 16); unbase64(value.poll_secret, 32); unbase64(value.client_nonce, 32);
     return {...value, fingerprint: await keyFingerprint(value.public_key)};
```

```text
✖ pairing start independently binds nonce, actual extension origin and device (3.240708ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 49.341125

✖ failing tests:

test at test/model.test.mjs:201:1
✖ pairing start independently binds nonce, actual extension origin and device (3.240708ms)
  AssertionError [ERR_ASSERTION]: Missing expected rejection.
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/model.test.mjs:208:5)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: false,
    code: 'ERR_ASSERTION',
    actual: undefined,
    expected: undefined,
    operator: 'rejects',
    diff: 'simple'
  }
```

### protected-typ

Intended test: each independent header typ. EXIT 1; assertion kill: true.

```diff
--- model.mjs
+++ model.mjs.mutant
@@ -363,7 +363,7 @@
     const decode = s => new TextDecoder("utf-8", {fatal: true, ignoreBOM: true}).decode(unbase64(s));
     const header = strictJSON(decode(segments[0])), value = strictJSON(decode(segments[1]));
     exactKeys(header, ["alg", "typ", "kid"]);
-    if (header.alg !== "ES256" || header.typ !== "dt-x-capture-receipt+jws" || header.kid !== pair.kid) refuse();
+    if (header.alg !== "ES256" || header.kid !== pair.kid) refuse();
     const keys = ["schema", "issuer", "audience", "method", "path", "caller_ref", "device_ref", "reservation_generation", "response_generation",
       "nonce", "capture_id", "post_url", "payload_sha256", "payload_length", "receipt_id", "stage", "issued_at", "expires_at"];
     // No adopted DT/source proof port exists. A valid signature alone can never
```

```text
✖ each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (5.440916ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 69.335042

✖ failing tests:

test at test/model.test.mjs:185:1
✖ each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (5.440916ms)
  AssertionError [ERR_ASSERTION]: Missing expected rejection.
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/model.test.mjs:189:3)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: false,
    code: 'ERR_ASSERTION',
    actual: undefined,
    expected: undefined,
    operator: 'rejects',
    diff: 'simple'
  }
```

### issued-freshness

Intended test: each independent header typ. EXIT 1; assertion kill: true.

```diff
--- model.mjs
+++ model.mjs.mutant
@@ -385,7 +385,7 @@
         (value.stage === "refused" && (!/^xref_[a-f0-9]{32}$/.test(value.receipt_id) ||
           !["policy_denied", "source_withdrawn", "retention_expired", "invalid_source"].includes(value.reason))) ||
         value.expires_at <= value.issued_at || value.expires_at - value.issued_at > 300 ||
-        value.issued_at > now + 60 || value.expires_at < now - 60) refuse();
+        value.expires_at < now - 60) refuse();
     if (await keyFingerprint(pair.public_key) !== pair.fingerprint) refuse();
     const key = await crypto.subtle.importKey("raw", unbase64(pair.public_key, 65), {name: "ECDSA", namedCurve: "P-256"}, false, ["verify"]);
     if (!await crypto.subtle.verify({name: "ECDSA", hash: "SHA-256"}, key, unbase64(segments[2], 64),
```

```text
✖ each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (7.850125ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 55.258458

✖ failing tests:

test at test/model.test.mjs:185:1
✖ each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (7.850125ms)
  AssertionError [ERR_ASSERTION]: Missing expected rejection.
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/model.test.mjs:192:5)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: false,
    code: 'ERR_ASSERTION',
    actual: undefined,
    expected: undefined,
    operator: 'rejects',
    diff: 'simple'
  }
```

### expiry-freshness

Intended test: each independent header typ. EXIT 1; assertion kill: true.

```diff
--- model.mjs
+++ model.mjs.mutant
@@ -385,7 +385,7 @@
         (value.stage === "refused" && (!/^xref_[a-f0-9]{32}$/.test(value.receipt_id) ||
           !["policy_denied", "source_withdrawn", "retention_expired", "invalid_source"].includes(value.reason))) ||
         value.expires_at <= value.issued_at || value.expires_at - value.issued_at > 300 ||
-        value.issued_at > now + 60 || value.expires_at < now - 60) refuse();
+        value.issued_at > now + 60) refuse();
     if (await keyFingerprint(pair.public_key) !== pair.fingerprint) refuse();
     const key = await crypto.subtle.importKey("raw", unbase64(pair.public_key, 65), {name: "ECDSA", namedCurve: "P-256"}, false, ["verify"]);
     if (!await crypto.subtle.verify({name: "ECDSA", hash: "SHA-256"}, key, unbase64(segments[2], 64),
```

```text
✖ each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (5.860958ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 53.838959

✖ failing tests:

test at test/model.test.mjs:185:1
✖ each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (5.860958ms)
  AssertionError [ERR_ASSERTION]: Missing expected rejection.
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/model.test.mjs:192:5)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: false,
    code: 'ERR_ASSERTION',
    actual: undefined,
    expected: undefined,
    operator: 'rejects',
    diff: 'simple'
  }
```

### refused-reason-enum

Intended test: each independent header typ. EXIT 1; assertion kill: true.

```diff
--- model.mjs
+++ model.mjs.mutant
@@ -382,8 +382,7 @@
       if (!Number.isSafeInteger(value[key]) || value[key] < 0) refuse();
     }
     if (typeof value.receipt_id !== "string" || !REF.test(value.receipt_id) ||
-        (value.stage === "refused" && (!/^xref_[a-f0-9]{32}$/.test(value.receipt_id) ||
-          !["policy_denied", "source_withdrawn", "retention_expired", "invalid_source"].includes(value.reason))) ||
+        (value.stage === "refused" && (!/^xref_[a-f0-9]{32}$/.test(value.receipt_id))) ||
         value.expires_at <= value.issued_at || value.expires_at - value.issued_at > 300 ||
         value.issued_at > now + 60 || value.expires_at < now - 60) refuse();
     if (await keyFingerprint(pair.public_key) !== pair.fingerprint) refuse();
```

```text
✖ each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (6.765292ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 51.045167

✖ failing tests:

test at test/model.test.mjs:185:1
✖ each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (6.765292ms)
  AssertionError [ERR_ASSERTION]: Missing expected rejection.
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/model.test.mjs:197:5)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: false,
    code: 'ERR_ASSERTION',
    actual: undefined,
    expected: undefined,
    operator: 'rejects',
    diff: 'simple'
  }
```

### refused-xref-format

Intended test: each independent header typ. EXIT 1; assertion kill: true.

```diff
--- model.mjs
+++ model.mjs.mutant
@@ -382,8 +382,7 @@
       if (!Number.isSafeInteger(value[key]) || value[key] < 0) refuse();
     }
     if (typeof value.receipt_id !== "string" || !REF.test(value.receipt_id) ||
-        (value.stage === "refused" && (!/^xref_[a-f0-9]{32}$/.test(value.receipt_id) ||
-          !["policy_denied", "source_withdrawn", "retention_expired", "invalid_source"].includes(value.reason))) ||
+        (value.stage === "refused" && (!["policy_denied", "source_withdrawn", "retention_expired", "invalid_source"].includes(value.reason))) ||
         value.expires_at <= value.issued_at || value.expires_at - value.issued_at > 300 ||
         value.issued_at > now + 60 || value.expires_at < now - 60) refuse();
     if (await keyFingerprint(pair.public_key) !== pair.fingerprint) refuse();
```

```text
✖ each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (6.649542ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 52.669041

✖ failing tests:

test at test/model.test.mjs:185:1
✖ each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (6.649542ms)
  AssertionError [ERR_ASSERTION]: Missing expected rejection.
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/model.test.mjs:197:5)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: false,
    code: 'ERR_ASSERTION',
    actual: undefined,
    expected: undefined,
    operator: 'rejects',
    diff: 'simple'
  }
```

### http-redirect

Intended test: valid signed receipts cannot mask. EXIT 1; assertion kill: true.

```diff
--- transport.mjs
+++ transport.mjs.mutant
@@ -32,7 +32,7 @@
     if (captureId) headers["Idempotency-Key"] = captureId;
     const response = await fetcher(url, {method: "POST", credentials: "omit", redirect: "error",
       referrerPolicy: "no-referrer", cache: "no-store", signal: controller.signal, headers, body});
-    if (response.redirected || response.url !== url || response.headers.get("cache-control") !== "no-store") refuse("receipt-unavailable");
+    if (response.url !== url || response.headers.get("cache-control") !== "no-store") refuse("receipt-unavailable");
     if (pairing && response.status === 202 && path.endsWith("/claim")) {
       // A bounded empty 202 is the sole continuation case. It does not issue a token.
       const reader = response.body?.getReader();
```

```text
✖ valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (22.128333ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 66.619542

✖ failing tests:

test at test/transport.test.mjs:90:1
✖ valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (22.128333ms)
  AssertionError [ERR_ASSERTION]: Missing expected rejection.
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/transport.test.mjs:103:31)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: false,
    code: 'ERR_ASSERTION',
    actual: undefined,
    expected: /receipt-unavailable/,
    operator: 'rejects',
    diff: 'simple'
  }
```

### http-final-url

Intended test: valid signed receipts cannot mask. EXIT 1; assertion kill: true.

```diff
--- transport.mjs
+++ transport.mjs.mutant
@@ -32,7 +32,7 @@
     if (captureId) headers["Idempotency-Key"] = captureId;
     const response = await fetcher(url, {method: "POST", credentials: "omit", redirect: "error",
       referrerPolicy: "no-referrer", cache: "no-store", signal: controller.signal, headers, body});
-    if (response.redirected || response.url !== url || response.headers.get("cache-control") !== "no-store") refuse("receipt-unavailable");
+    if (response.redirected || response.headers.get("cache-control") !== "no-store") refuse("receipt-unavailable");
     if (pairing && response.status === 202 && path.endsWith("/claim")) {
       // A bounded empty 202 is the sole continuation case. It does not issue a token.
       const reader = response.body?.getReader();
```

```text
✖ valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (21.512458ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 67.847792

✖ failing tests:

test at test/transport.test.mjs:90:1
✖ valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (21.512458ms)
  AssertionError [ERR_ASSERTION]: Missing expected rejection.
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/transport.test.mjs:103:31)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: false,
    code: 'ERR_ASSERTION',
    actual: undefined,
    expected: /receipt-unavailable/,
    operator: 'rejects',
    diff: 'simple'
  }
```

### http-no-store

Intended test: valid signed receipts cannot mask. EXIT 1; assertion kill: true.

```diff
--- transport.mjs
+++ transport.mjs.mutant
@@ -32,7 +32,7 @@
     if (captureId) headers["Idempotency-Key"] = captureId;
     const response = await fetcher(url, {method: "POST", credentials: "omit", redirect: "error",
       referrerPolicy: "no-referrer", cache: "no-store", signal: controller.signal, headers, body});
-    if (response.redirected || response.url !== url || response.headers.get("cache-control") !== "no-store") refuse("receipt-unavailable");
+    if (response.redirected || response.url !== url) refuse("receipt-unavailable");
     if (pairing && response.status === 202 && path.endsWith("/claim")) {
       // A bounded empty 202 is the sole continuation case. It does not issue a token.
       const reader = response.body?.getReader();
```

```text
✖ valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (20.763208ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 64.956125

✖ failing tests:

test at test/transport.test.mjs:90:1
✖ valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (20.763208ms)
  AssertionError [ERR_ASSERTION]: Missing expected rejection.
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/transport.test.mjs:103:31)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: false,
    code: 'ERR_ASSERTION',
    actual: undefined,
    expected: /receipt-unavailable/,
    operator: 'rejects',
    diff: 'simple'
  }
```

### http-status

Intended test: valid signed receipts cannot mask. EXIT 1; assertion kill: true.

```diff
--- transport.mjs
+++ transport.mjs.mutant
@@ -39,8 +39,7 @@
       if (reader) { try { const x = await reader.read(); if (!x.done) refuse(); } finally { await reader.cancel().catch(() => {}); reader.releaseLock(); } }
       return null;
     }
-    if (response.status !== (pairing && path === PAIRINGS ? 201 : 200) ||
-        response.headers.get("content-type")?.split(";")[0].trim().toLowerCase() !== (pairing ? "application/json" : "application/jose")) refuse("receipt-unavailable");
+    if (response.headers.get("content-type")?.split(";")[0].trim().toLowerCase() !== (pairing ? "application/json" : "application/jose")) refuse("receipt-unavailable");
     const max = pairing ? 4096 : 8192, length = response.headers.get("content-length");
     if (length !== null && (!/^[0-9]{1,5}$/.test(length) || Number(length) > max)) refuse("receipt-unavailable");
     const reader = response.body?.getReader(); if (!reader) refuse("receipt-unavailable");
```

```text
✖ valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (19.852708ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 62.974708

✖ failing tests:

test at test/transport.test.mjs:90:1
✖ valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (19.852708ms)
  AssertionError [ERR_ASSERTION]: Missing expected rejection.
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/transport.test.mjs:103:31)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: false,
    code: 'ERR_ASSERTION',
    actual: undefined,
    expected: /receipt-unavailable/,
    operator: 'rejects',
    diff: 'simple'
  }
```

### http-content-type

Intended test: valid signed receipts cannot mask. EXIT 1; assertion kill: true.

```diff
--- transport.mjs
+++ transport.mjs.mutant
@@ -39,8 +39,7 @@
       if (reader) { try { const x = await reader.read(); if (!x.done) refuse(); } finally { await reader.cancel().catch(() => {}); reader.releaseLock(); } }
       return null;
     }
-    if (response.status !== (pairing && path === PAIRINGS ? 201 : 200) ||
-        response.headers.get("content-type")?.split(";")[0].trim().toLowerCase() !== (pairing ? "application/json" : "application/jose")) refuse("receipt-unavailable");
+    if (response.status !== (pairing && path === PAIRINGS ? 201 : 200)) refuse("receipt-unavailable");
     const max = pairing ? 4096 : 8192, length = response.headers.get("content-length");
     if (length !== null && (!/^[0-9]{1,5}$/.test(length) || Number(length) > max)) refuse("receipt-unavailable");
     const reader = response.body?.getReader(); if (!reader) refuse("receipt-unavailable");
```

```text
✖ valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (20.155ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 61.497625

✖ failing tests:

test at test/transport.test.mjs:90:1
✖ valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (20.155ms)
  AssertionError [ERR_ASSERTION]: Missing expected rejection.
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/transport.test.mjs:103:31)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: false,
    code: 'ERR_ASSERTION',
    actual: undefined,
    expected: /receipt-unavailable/,
    operator: 'rejects',
    diff: 'simple'
  }
```

### declared-length-cap

Intended test: declared response cap is enforced. EXIT 1; assertion kill: true.

```diff
--- transport.mjs
+++ transport.mjs.mutant
@@ -42,7 +42,7 @@
     if (response.status !== (pairing && path === PAIRINGS ? 201 : 200) ||
         response.headers.get("content-type")?.split(";")[0].trim().toLowerCase() !== (pairing ? "application/json" : "application/jose")) refuse("receipt-unavailable");
     const max = pairing ? 4096 : 8192, length = response.headers.get("content-length");
-    if (length !== null && (!/^[0-9]{1,5}$/.test(length) || Number(length) > max)) refuse("receipt-unavailable");
+
     const reader = response.body?.getReader(); if (!reader) refuse("receipt-unavailable");
     const cancel = () => { void reader.cancel().catch(() => {}); };
     controller.signal.addEventListener("abort", cancel, {once: true});
```

```text
✖ declared response cap is enforced before acquiring or reading a valid signed body (15.976584ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 57.629

✖ failing tests:

test at test/transport.test.mjs:106:1
✖ declared response cap is enforced before acquiring or reading a valid signed body (15.976584ms)
  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:

  1 !== 0

      at TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/transport.test.mjs:116:10)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: true,
    code: 'ERR_ASSERTION',
    actual: 1,
    expected: 0,
    operator: 'strictEqual',
    diff: 'simple'
  }
```

### stream-length-cap

Intended test: streamed response cap cancels. EXIT 1; assertion kill: true.

```diff
--- transport.mjs
+++ transport.mjs.mutant
@@ -50,7 +50,7 @@
     try {
       for (;;) {
         const {done, value} = await reader.read(); if (done) break;
-        size += value.length; if (size > max) refuse("receipt-unavailable"); chunks.push(value);
+        size += value.length; chunks.push(value);
       }
     } finally { controller.signal.removeEventListener("abort", cancel); await reader.cancel().catch(() => {}); reader.releaseLock(); }
     if (length !== null && Number(length) !== size) refuse("receipt-unavailable");
```

```text
✖ streamed response cap cancels at the first over-cap chunk before any extra read (14.851084ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 56.056584

✖ failing tests:

test at test/transport.test.mjs:119:1
✖ streamed response cap cancels at the first over-cap chunk before any extra read (14.851084ms)
  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:

  2 !== 1

      at TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/transport.test.mjs:130:10)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: true,
    code: 'ERR_ASSERTION',
    actual: 2,
    expected: 1,
    operator: 'strictEqual',
    diff: 'simple'
  }
```

### content-length-equality

Intended test: valid signed receipts cannot mask. EXIT 1; assertion kill: true.

```diff
--- transport.mjs
+++ transport.mjs.mutant
@@ -53,7 +53,7 @@
         size += value.length; if (size > max) refuse("receipt-unavailable"); chunks.push(value);
       }
     } finally { controller.signal.removeEventListener("abort", cancel); await reader.cancel().catch(() => {}); reader.releaseLock(); }
-    if (length !== null && Number(length) !== size) refuse("receipt-unavailable");
+
     const bytes = new Uint8Array(size); let offset = 0;
     for (const c of chunks) { bytes.set(c, offset); offset += c.length; }
     const text = new TextDecoder("utf-8", {fatal: true, ignoreBOM: true}).decode(bytes);
```

```text
✖ valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (21.672083ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 89.167583

✖ failing tests:

test at test/transport.test.mjs:90:1
✖ valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (21.672083ms)
  AssertionError [ERR_ASSERTION]: Missing expected rejection.
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/transport.test.mjs:103:31)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: false,
    code: 'ERR_ASSERTION',
    actual: undefined,
    expected: /receipt-unavailable/,
    operator: 'rejects',
    diff: 'simple'
  }
```

### bom-model

Intended test: correctly signed BOM-prefixed. EXIT 1; assertion kill: true.

```diff
--- model.mjs
+++ model.mjs.mutant
@@ -360,7 +360,7 @@
   try {
     if (typeof compact !== "string" || compact.length > 8192 || !Number.isSafeInteger(now) || now < 0) refuse();
     const segments = compact.split("."); if (segments.length !== 3) refuse();
-    const decode = s => new TextDecoder("utf-8", {fatal: true, ignoreBOM: true}).decode(unbase64(s));
+    const decode = s => new TextDecoder("utf-8", {fatal: true}).decode(unbase64(s));
     const header = strictJSON(decode(segments[0])), value = strictJSON(decode(segments[1]));
     exactKeys(header, ["alg", "typ", "kid"]);
     if (header.alg !== "ES256" || header.typ !== "dt-x-capture-receipt+jws" || header.kid !== pair.kid) refuse();
```

```text
✖ a correctly signed BOM-prefixed protected header or payload is noncanonical and refuses (4.775167ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 47.744209

✖ failing tests:

test at test/model.test.mjs:212:1
✖ a correctly signed BOM-prefixed protected header or payload is noncanonical and refuses (4.775167ms)
  AssertionError [ERR_ASSERTION]: Missing expected rejection.
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/model.test.mjs:217:3)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: false,
    code: 'ERR_ASSERTION',
    actual: undefined,
    expected: undefined,
    operator: 'rejects',
    diff: 'simple'
  }
```

### bom-transport

Intended test: outer UTF8 BOM. EXIT 1; assertion kill: true.

```diff
--- transport.mjs
+++ transport.mjs.mutant
@@ -56,7 +56,7 @@
     if (length !== null && Number(length) !== size) refuse("receipt-unavailable");
     const bytes = new Uint8Array(size); let offset = 0;
     for (const c of chunks) { bytes.set(c, offset); offset += c.length; }
-    const text = new TextDecoder("utf-8", {fatal: true, ignoreBOM: true}).decode(bytes);
+    const text = new TextDecoder("utf-8", {fatal: true}).decode(bytes);
     return pairing ? strictJSON(text) : text;
   };
   try { return await Promise.race([operation(), interrupted]); }
```

```text
✖ an outer UTF8 BOM cannot be stripped to turn a malformed response into valid JOSE (17.264875ms)
ℹ tests 1
ℹ suites 0
ℹ pass 0
ℹ fail 1
ℹ cancelled 0
ℹ skipped 0
ℹ todo 0
ℹ duration_ms 66.453583

✖ failing tests:

test at test/transport.test.mjs:133:1
✖ an outer UTF8 BOM cannot be stripped to turn a malformed response into valid JOSE (17.264875ms)
  AssertionError [ERR_ASSERTION]: Missing expected rejection.
      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/transport.test.mjs:137:3)
      at async Test.run (node:internal/test_runner/test:1404:7)
      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {
    generatedMessage: false,
    code: 'ERR_ASSERTION',
    actual: undefined,
    expected: undefined,
    operator: 'rejects',
    diff: 'simple'
  }
```

## Exact raw evidence strings

Decode these JSON strings as UTF8 to reproduce the exact recorded artifact hashes.

```json
{"gate_utf8":"HEAD 7c10ca652ac53b214a14fb53e04c29c4f410f27d\nTREE 8a672411774431488ead0fe2af5b09dd4f76f5a0\nHOST Mac-mini.local\nNODE v26.7.0\nDIRTY 0\nARGV make verify\nnode --check model.mjs\nnode --check extractor.mjs\nnode --check transport.mjs\nnode --check worker.mjs\nnode --check popup.mjs\nnode --test test/*.test.mjs\n\u2714 serialized isolated function extracts actual rendered author, URL, text and time (1.592458ms)\n\u2714 private, clipped, offscreen, line-clamped and foreign identity posts are not captured (1.65475ms)\n\u2714 wrong host, login/messages and hidden documents refuse without navigation or network (2.24775ms)\n\u2714 only the current status post is selectable; author icons refuse across languages (0.8855ms)\n\u2714 action popup taking page focus does not prevent active visible-tab capture (0.2745ms)\n\u2714 rendered quotation is distinct; partial quotation is explicit and never fetched (0.344959ms)\n\u2714 capture preserves exact text, explicit context and byte provenance (3.8685ms)\n\u2714 untrusted identities, hidden text, dates, media and extra fields refuse (0.430792ms)\n\u2714 total payload cap and wrong source page refuse (0.41375ms)\n\u2714 local reservation is held, deduplicated, bounded, stopped and clock guarded (2.647125ms)\n\u2714 unsigned historical claims never make current UI say Saved (0.728833ms)\n\u2714 expiry and erasure remove bodies without resetting quota or enabling replay (1.169125ms)\n\u2714 independent PyCA public golden verifies with built-in WebCrypto; corrupt/truncated refuse (2.375792ms)\n\u2714 every signed action binding, stage, time, pin, algorithm and canonical encoding is enforced (9.409792ms)\n\u2714 pairing validates locally computed whole raw-key pin and every claim binding (0.770209ms)\n\u2714 source timestamp plus one second refuses; exact captured time is valid (0.16225ms)\n\u2714 each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (3.003792ms)\n\u2714 pairing start independently binds nonce, actual extension origin and device (0.333583ms)\n\u2714 a correctly signed BOM-prefixed protected header or payload is noncanonical and refuses (1.232625ms)\n\u2714 shipping manifest grants only the explicitly approved capabilities (3.670291ms)\n\u2714 v7 transport fixes HTTPS and all fetch options, original body and nonce (18.295084ms)\n\u2714 missing pairing and mismatched pin refuse without HTTP; lost requests never retry or echo secrets (1.17025ms)\n\u2714 signed refused200 verifies; unsigned error statuses, redirects, cache, lengths and streams remain UNKNOWN (4.660833ms)\n\u2714 15s bound settles even a fetch that ignores abort; no delayed dispatch/retry (0.195958ms)\n\u2714 only empty202 claim can continue; start202 or nonempty202 refuses (0.237292ms)\n\u2714 valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (3.020208ms)\n\u2714 declared response cap is enforced before acquiring or reading a valid signed body (0.770625ms)\n\u2714 streamed response cap cancels at the first over-cap chunk before any extra read (1.174208ms)\n\u2714 an outer UTF8 BOM cannot be stripped to turn a malformed response into valid JOSE (1.007875ms)\n\u2714 real worker plumbing: held by default, exact retry receipt, storage failure and stop (23.939542ms)\n\u2714 expired local bodies are purged after suspension and never submitted after pairing (1.611583ms)\n\u2714 erase aborts UNKNOWN submission, clears bodies and preview, and preserves replay refusal after restart (2.136833ms)\n\u2714 legacy queues use original capture age and admitted records migrate without bodies (0.885125ms)\n\u2714 failed erasure is not acknowledged and duplicate/status clocks survive restart (1.441875ms)\n\u2714 lost response remains UNKNOWN across restart and explicit retry keeps original bytes and identity (3.718666ms)\n\u2714 a late admitted response after erase was requested cannot restore a body or say Saved (1.039333ms)\n\u2714 time advancing during storage reads is not mistaken for clock rollback (0.393625ms)\n\u2714 rollback cannot prevent body erasure or forgetting the receiver (1.224459ms)\n\u2714 corrupt data is erasable; partial identity recovery stays locked across restart (1.071ms)\n\u2714 rejected storage protection blocks capture without an unhandled rejection, but privacy cleanup works (0.477792ms)\n\u2714 old held page paths retire before pairing or replay without changing quota (2.578709ms)\n\u2714 shipping worker has no adopted config: paste and pairing refuse with zero network (0.372083ms)\n\u2714 lost first POST plus re-pair preserves original tentative generation and never redispatches (1.871084ms)\n\u2714 same immutable result accepts fresh status nonce once; replayed wrapper remains UNKNOWN (5.70425ms)\n\u2714 forget aborts a pending request and prevents late acceptance or restored credentials (1.535041ms)\n\u2714 pairing binds real extension origin, full local fingerprint, explicit bounded polls and single claim (1.266167ms)\n\u2714 two concurrent clicks consume one request and cannot create a second POST (1.458625ms)\n\u2714 clock rollback during HTTP cannot yield an accepted response (1.670875ms)\n\u2714 lost claim and wrong fingerprint erase pending secrets without a recovery or retry (0.328ms)\n\u2714 legacy UNKNOWN without original generation never inherits today's pair or re-POSTs (1.002666ms)\n\u2714 Stop Erase Forget and pair-start during the TENTATIVE write send zero capture POSTs (2.705709ms)\n\u2714 all four cancellation actions settle promptly before a valid signed late fetch ignoring abort is delivered (4.77525ms)\n\u2714 cancellation during signature verification prevents even the post-submit credential read (1.252792ms)\n\u2714 current credential drift after submit cannot accept the old-generation signed response (1.249791ms)\n\u2714 a changed durable request nonce after submit cannot be consumed by an older response (1.477541ms)\n\u2714 Stop during the final durable acceptance write suppresses the accepted UI result (1.846709ms)\n\u2714 a different validly signed immutable result for the same capture remains UNKNOWN (3.1825ms)\n\u2714 an invalid actual extension origin refuses pairing before the network (0.153459ms)\n\u2714 forget at claim transport completion cannot restore pending secrets from an empty202 (0.251958ms)\n\u2714 forget during claimed key validation cannot persist or expose a new credential (0.503208ms)\n\u2139 tests 60\n\u2139 suites 0\n\u2139 pass 60\n\u2139 fail 0\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 119.542541\n\nHEAD_AFTER 7c10ca652ac53b214a14fb53e04c29c4f410f27d\nTREE_AFTER 8a672411774431488ead0fe2af5b09dd4f76f5a0\nDIRTY_AFTER 0\nEXIT 0\n","mutation_manifest_utf8":"{\n  \"sow\": \"dt-x-capture-SOW-01 rev8\",\n  \"at\": \"2026-10-26T00:56:01.008895+00:00\",\n  \"baseline\": \"Exact committed source60tests+5syntaxPASS; allmutations restored\",\n  \"results\": [\n    {\n      \"name\": \"tentative-stop-erase-epoch\",\n      \"file\": \"worker.mjs\",\n      \"test_pattern\": \"during the TENTATIVE write\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.121,\n      \"log_sha256\": \"46c6946a79c864c203c41ae03008b207d59d43b9bf541dee9f80e8568e763f7b\",\n      \"diff_sha256\": \"80dc2a2c0d888a17e23eca3efee5f898d5bcf47d8c76120428654e0d29200be0\"\n    },\n    {\n      \"name\": \"listener-abort\",\n      \"file\": \"worker.mjs\",\n      \"test_pattern\": \"all four cancellation actions settle promptly\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 1.139,\n      \"log_sha256\": \"1a78504902e0596d7341b9aec37e7799f2cf6e5308563a3ff31cec7da7fd4b5b\",\n      \"diff_sha256\": \"0b489c24370928cdf810576eeffa8dbe90ddf2915257f617b349e1e7880682e0\"\n    },\n    {\n      \"name\": \"post-submit-epoch\",\n      \"file\": \"worker.mjs\",\n      \"test_pattern\": \"cancellation during signature verification\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.12,\n      \"log_sha256\": \"c2135d82742eb8ace8ff56031c6bbea325c8337e5b2232db32d32febe75753a8\",\n      \"diff_sha256\": \"5e78f1ae4376ba9518d4c55e6998d9bbea842bdcf8217062b38e49a686d8072f\"\n    },\n    {\n      \"name\": \"current-credential-recheck\",\n      \"file\": \"worker.mjs\",\n      \"test_pattern\": \"current credential drift after submit\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.12,\n      \"log_sha256\": \"1627958b137142b1bcaa5108d3e18c298ea5f1335254216cc77dca822e212b3d\",\n      \"diff_sha256\": \"43c5cd31283ed63c4f7c248dd7b424ba1c37f656612656bbc616650b32ba67b5\"\n    },\n    {\n      \"name\": \"durable-current-nonce\",\n      \"file\": \"worker.mjs\",\n      \"test_pattern\": \"changed durable request nonce\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.121,\n      \"log_sha256\": \"554aa90abd5cd440d0f4914d0092a06f44fb32ad464f6791c5efd89ee2bdf31e\",\n      \"diff_sha256\": \"66ec0e826146f5de5b43e512018ccb9f06fa3be9db765f057b4b8a6705dcf8e7\"\n    },\n    {\n      \"name\": \"post-write-ui-epoch\",\n      \"file\": \"worker.mjs\",\n      \"test_pattern\": \"Stop during the final durable acceptance write\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.12,\n      \"log_sha256\": \"8a8dee0b9ec2231f1a174919534c7416df556b8930c77473fd561e65192d1d5f\",\n      \"diff_sha256\": \"bea9cd59f38af04f16fedd96432083f9fc8ddd1ae5abeb843e60b825d56d3787\"\n    },\n    {\n      \"name\": \"immutable-result-conflict\",\n      \"file\": \"worker.mjs\",\n      \"test_pattern\": \"different validly signed immutable result\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.122,\n      \"log_sha256\": \"90a351e3d6e8ae6e802a124f7fcc98a6597fe3084a3476e9a515f557ae66e9af\",\n      \"diff_sha256\": \"b227e2c543c645d22cf0864fcfaefdd3fd7c567917974877bd62f6810867dd1f\"\n    },\n    {\n      \"name\": \"actual-extension-origin\",\n      \"file\": \"worker.mjs\",\n      \"test_pattern\": \"invalid actual extension origin\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.113,\n      \"log_sha256\": \"3467797e90a06ba788e7aa468501ad3a7c219187ab68e0a1c8743cd45da591c2\",\n      \"diff_sha256\": \"64ee398c31f379d4196b1cff29dc27c91bcccbafd0039986def89f6f2fc01840\"\n    },\n    {\n      \"name\": \"claim-transport-epoch\",\n      \"file\": \"worker.mjs\",\n      \"test_pattern\": \"forget at claim transport completion\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.182,\n      \"log_sha256\": \"d98c186c9bb62e5eec75501677b569e6dfce39c53ea7147eb94127ec41ee27f2\",\n      \"diff_sha256\": \"41ee08875fabe360c7b424ef73f2f623d367de380f57b1f340077056477b41f6\"\n    },\n    {\n      \"name\": \"claim-key-validation-epoch\",\n      \"file\": \"worker.mjs\",\n      \"test_pattern\": \"forget during claimed key validation\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.135,\n      \"log_sha256\": \"f14f6d2b6503fe6d72cb4f5e3551b9c0b5ba974e9f43b44ef531579079670ad7\",\n      \"diff_sha256\": \"f19054c36cd470b954e0695b04622765385edf03cbb0ee534fec5db7b9e71051\"\n    },\n    {\n      \"name\": \"start-client-nonce\",\n      \"file\": \"model.mjs\",\n      \"test_pattern\": \"pairing start independently binds\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.109,\n      \"log_sha256\": \"61ddf63f3867d4903f3de80561f29a7b74229b11f5d462cffedc12587b9045bf\",\n      \"diff_sha256\": \"091d15719bbad963b6e0eafb40d87e88956a529edbe09763c914d5f6160aa96b\"\n    },\n    {\n      \"name\": \"start-extension-origin\",\n      \"file\": \"model.mjs\",\n      \"test_pattern\": \"pairing start independently binds\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.109,\n      \"log_sha256\": \"7ec070f593c902e3abb563f96d168bb81b091acc3032f91f4472e8d9bf8ac116\",\n      \"diff_sha256\": \"b7486421da5d6d3f2ca1a71b9ef4cc8f3113424882d034c64a7660baa2fc7693\"\n    },\n    {\n      \"name\": \"start-device-ref\",\n      \"file\": \"model.mjs\",\n      \"test_pattern\": \"pairing start independently binds\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.109,\n      \"log_sha256\": \"c74e3e67ce19893b820320148c49baee69ee6a7760686d14e452416db58c897d\",\n      \"diff_sha256\": \"75d9ad7a199dc380ecbb0bd76893f4c34f864e2abf8296d47e6ed354992d50a2\"\n    },\n    {\n      \"name\": \"protected-typ\",\n      \"file\": \"model.mjs\",\n      \"test_pattern\": \"each independent header typ\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.145,\n      \"log_sha256\": \"ed6b80c80eccc7cba4587d6ce3b9c94c685317ab2d6742a07ace1082b8db3ef1\",\n      \"diff_sha256\": \"88f468b2b4045ece5aef2e1b21a0ac473b1640cd1cf09d0fe42d1f55456db675\"\n    },\n    {\n      \"name\": \"issued-freshness\",\n      \"file\": \"model.mjs\",\n      \"test_pattern\": \"each independent header typ\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.155,\n      \"log_sha256\": \"cfb6ca7917652fca1ece6d7658379389b113ef05f7d90c4c0307bde369284092\",\n      \"diff_sha256\": \"203c1fa144e86a0a382939063c138b0c89cdbc9b7e4c7142b1d0db1388723f27\"\n    },\n    {\n      \"name\": \"expiry-freshness\",\n      \"file\": \"model.mjs\",\n      \"test_pattern\": \"each independent header typ\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.124,\n      \"log_sha256\": \"b0592a02f3c0628697f7ffd61f4c7ebc9474790eb3b97ab27fa5b9002e08d400\",\n      \"diff_sha256\": \"6367da3e7c45e1ee9da128bdc90aa5574ab269eda9638433eff1a589b577651c\"\n    },\n    {\n      \"name\": \"refused-reason-enum\",\n      \"file\": \"model.mjs\",\n      \"test_pattern\": \"each independent header typ\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.114,\n      \"log_sha256\": \"2b19fb8998114ab9b29de71f9ceae05a5e7f6a150c6c36b2cf5544e2138f33f2\",\n      \"diff_sha256\": \"7999d339e1d527a0f6df07d5c7e549d6251ad688365481e11bbeed2275b6ee3f\"\n    },\n    {\n      \"name\": \"refused-xref-format\",\n      \"file\": \"model.mjs\",\n      \"test_pattern\": \"each independent header typ\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.115,\n      \"log_sha256\": \"235ed1df4ebea6ae1f53d37499325442c273a60904dc7bbfa9aa9cc6b65f5094\",\n      \"diff_sha256\": \"acb8e51e4a38dbbdf0d1275e7fbcf0fe99fd534e42e5a5a1869e47830283ead5\"\n    },\n    {\n      \"name\": \"http-redirect\",\n      \"file\": \"transport.mjs\",\n      \"test_pattern\": \"valid signed receipts cannot mask\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.131,\n      \"log_sha256\": \"447db163442538ae88bc62d994d1a3df55d52a2cd5ad04d7960b7f8fe3188c68\",\n      \"diff_sha256\": \"95d872c68d9769bcedb11d48844946bd29788184feb63b6fb053e046c8cff0e4\"\n    },\n    {\n      \"name\": \"http-final-url\",\n      \"file\": \"transport.mjs\",\n      \"test_pattern\": \"valid signed receipts cannot mask\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.131,\n      \"log_sha256\": \"197d093b2640e8c6b71677decc2578f14ee0ce4cc6a4892350b734e24cb41493\",\n      \"diff_sha256\": \"273dc839dbe1de911faad5285f67bdf99d1aad84ca7c9ed9ef00ff9c7f3b23ad\"\n    },\n    {\n      \"name\": \"http-no-store\",\n      \"file\": \"transport.mjs\",\n      \"test_pattern\": \"valid signed receipts cannot mask\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.126,\n      \"log_sha256\": \"18bd8d04813e9a16ea0f5dfc8854346b061f11e8afe7bf5ac4977f91a6f19f3e\",\n      \"diff_sha256\": \"8532501753dffd7bf4cc933decdc1c6e740203979f1f5b375a80a199d113ef9a\"\n    },\n    {\n      \"name\": \"http-status\",\n      \"file\": \"transport.mjs\",\n      \"test_pattern\": \"valid signed receipts cannot mask\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.123,\n      \"log_sha256\": \"677e5c2f0a9496d2c6808d0eec19ab96cd029a260bbdcacf77305560cc84aedf\",\n      \"diff_sha256\": \"9e4fe71f54fff7af9edbbbc04c3be381ae365bc15fd5d63217d8850c82a92589\"\n    },\n    {\n      \"name\": \"http-content-type\",\n      \"file\": \"transport.mjs\",\n      \"test_pattern\": \"valid signed receipts cannot mask\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.122,\n      \"log_sha256\": \"9728a0c41a969a0c33533aa1ce0631777e71eaf250ad94d782eb6a945bcf741b\",\n      \"diff_sha256\": \"8df7a6165707ca3bec4124716137a58924b6f12c1677eb98511727b990b03d29\"\n    },\n    {\n      \"name\": \"declared-length-cap\",\n      \"file\": \"transport.mjs\",\n      \"test_pattern\": \"declared response cap is enforced\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.117,\n      \"log_sha256\": \"cf2024becf7d933c64d2db55b26eee7facd4e38ad13f28848f3012defaefd474\",\n      \"diff_sha256\": \"1e8d3bdfaf9e800739296306030e9eb0c75b734a0f5f8aae80b50057d348a46d\"\n    },\n    {\n      \"name\": \"stream-length-cap\",\n      \"file\": \"transport.mjs\",\n      \"test_pattern\": \"streamed response cap cancels\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.125,\n      \"log_sha256\": \"038096fa6ac3e4a5229713a152c96a080d6e6f5c407c3ab417b9169bfa6f0a0f\",\n      \"diff_sha256\": \"ef69d9b7e08b131d38aad984af5a1903b6239bdf55897def5db843f0fd4eeede\"\n    },\n    {\n      \"name\": \"content-length-equality\",\n      \"file\": \"transport.mjs\",\n      \"test_pattern\": \"valid signed receipts cannot mask\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.152,\n      \"log_sha256\": \"61f5bfce35a01db44055f4a87601514bc071c8077e0efd6be1f7729bbbfcfa28\",\n      \"diff_sha256\": \"e520b69d47421fc4ae6a117550422e671de35b7d61a6107c70942cc343cb48bb\"\n    },\n    {\n      \"name\": \"bom-model\",\n      \"file\": \"model.mjs\",\n      \"test_pattern\": \"correctly signed BOM-prefixed\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.11,\n      \"log_sha256\": \"edd4dcb5271c2978598411a58cce2b5e33349c4f81b1c974c1a0676c3f040dfd\",\n      \"diff_sha256\": \"9c4a006ee97fe92e90faecdf1594c518264b90172d444ccb0077c02f97701fd3\"\n    },\n    {\n      \"name\": \"bom-transport\",\n      \"file\": \"transport.mjs\",\n      \"test_pattern\": \"outer UTF8 BOM\",\n      \"exit\": 1,\n      \"intended_assertion_kill\": true,\n      \"seconds\": 0.141,\n      \"log_sha256\": \"733653dff67da9d26b2510a3508dcf39e53b0e39a079597b0dabe542bff4e6be\",\n      \"diff_sha256\": \"8a089f7d00ffe762a1d34b15cf4234070e21fc316f06dbcd8b23105d46c642c9\"\n    }\n  ],\n  \"baseline_head\": \"7c10ca652ac53b214a14fb53e04c29c4f410f27d\",\n  \"baseline_tree\": \"8a672411774431488ead0fe2af5b09dd4f76f5a0\",\n  \"baseline_source_pins\": {\n    \"model.mjs\": \"1313c30595c8b47cb0bff2838f4a4b65bbef6757c0e8f9eaf72a7979fb840ef4\",\n    \"transport.mjs\": \"a547fbd85d85b169ef3ce4503ae45acaae66832a8fa08bf8e98751a6c87db94d\",\n    \"worker.mjs\": \"11b771e36296defae436e49624c9f41656093f66bf124239e380d3c87c261864\",\n    \"test/model.test.mjs\": \"98f78090f88604e38f913b3fe74062cac52f9880d152998d7465fb6b2ed4ca4e\",\n    \"test/transport.test.mjs\": \"ad598cfcc93e26116bea679ad7eabf1f67f78e21f37a56f1a18ad8097934c783\",\n    \"test/worker.test.mjs\": \"78e54b343e237a5c655030f5fef9ad815a22332112f1ac35b43130e58debf56a\"\n  }\n}\n","cases":{"tentative-stop-erase-epoch":{"diff_utf8":"--- worker.mjs\n+++ worker.mjs.mutant\n@@ -131,7 +131,6 @@\n   tx.request = {nonce, path, response_generation: pair.credential_generation};\n   entry.state = \"unknown\"; entry.receipt = null;\n   await saveState(reserved.state); // TENTATIVE + outstanding nonce are durable BEFORE fetch.\n-  if (epoch !== started || stopRequested) return uiResult(entry, reserved.duplicate);\n   if (Date.now() >= entry.expires_at) {\n     await saveState(expireBodies(reserved.state, Date.now())); refuse(\"capture-retired\");\n   }\n","log_utf8":"\u2716 Stop Erase Forget and pair-start during the TENTATIVE write send zero capture POSTs (17.869458ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 62.193375\n\n\u2716 failing tests:\n\ntest at test/worker.test.mjs:528:1\n\u2716 Stop Erase Forget and pair-start during the TENTATIVE write send zero capture POSTs (17.869458ms)\n  AssertionError [ERR_ASSERTION]: stop\n  \n  1 !== 0\n  \n      at file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:544:65\n      at async withWorker (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:148:5)\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:530:5)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: false,\n    code: 'ERR_ASSERTION',\n    actual: 1,\n    expected: 0,\n    operator: 'strictEqual',\n    diff: 'simple'\n  }\n"},"listener-abort":{"diff_utf8":"--- worker.mjs\n+++ worker.mjs.mutant\n@@ -260,7 +260,7 @@\n   if (sender.id !== chrome.runtime.id || sender.url !== chrome.runtime.getURL(\"popup.html\") ||\n       !message || typeof message.type !== \"string\") return false;\n   if ([\"stop\", \"erase-bodies\", \"forget-receiver\", \"pair-start\"].includes(message.type)) {\n-    epoch++; selection = null; controller?.abort();\n+    epoch++; selection = null;\n     if (message.type === \"stop\" || message.type === \"erase-bodies\") stopRequested = true;\n   }\n   const run = tail.then(() => handle(message));\n","log_utf8":"\u2716 all four cancellation actions settle promptly before a valid signed late fetch ignoring abort is delivered (1023.591791ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 1075.9315\n\n\u2716 failing tests:\n\ntest at test/worker.test.mjs:550:1\n\u2716 all four cancellation actions settle promptly before a valid signed late fetch ignoring abort is delivered (1023.591791ms)\n  AssertionError [ERR_ASSERTION]: cancellation must settle before the 15-second HTTP timeout\n      at Timeout._onTimeout (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:510:44)\n      at listOnTimeout (node:internal/timers:685:17)\n      at process.processTimers (node:internal/timers:618:7) {\n    generatedMessage: false,\n    code: 'ERR_ASSERTION',\n    actual: undefined,\n    expected: undefined,\n    operator: 'fail',\n    diff: 'simple'\n  }\n"},"post-submit-epoch":{"diff_utf8":"--- worker.mjs\n+++ worker.mjs.mutant\n@@ -138,7 +138,6 @@\n   controller = new AbortController();\n   try {\n     const receipt = await submit(entry, pair, {policy, nonce, status, fetcher, signal: controller.signal});\n-    if (epoch !== started || stopRequested) return uiResult({...entry, state: \"unknown\"}, reserved.duplicate);\n     const currentPair = await checkedPair((await chrome.storage.local.get(\"receiver_auth\")).receiver_auth,\n       policy, Math.floor(Date.now() / 1000));\n     if (epoch !== started || currentPair.token !== pair.token || currentPair.credential_generation !== pair.credential_generation ||\n","log_utf8":"\u2716 cancellation during signature verification prevents even the post-submit credential read (18.028709ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 62.221208\n\n\u2716 failing tests:\n\ntest at test/worker.test.mjs:573:1\n\u2716 cancellation during signature verification prevents even the post-submit credential read (18.028709ms)\n  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:\n  \n  1 !== 0\n  \n      at file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:585:94\n      at async withWorker (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:148:5)\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:574:3)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: true,\n    code: 'ERR_ASSERTION',\n    actual: 1,\n    expected: 0,\n    operator: 'strictEqual',\n    diff: 'simple'\n  }\n"},"current-credential-recheck":{"diff_utf8":"--- worker.mjs\n+++ worker.mjs.mutant\n@@ -141,8 +141,7 @@\n     if (epoch !== started || stopRequested) return uiResult({...entry, state: \"unknown\"}, reserved.duplicate);\n     const currentPair = await checkedPair((await chrome.storage.local.get(\"receiver_auth\")).receiver_auth,\n       policy, Math.floor(Date.now() / 1000));\n-    if (epoch !== started || currentPair.token !== pair.token || currentPair.credential_generation !== pair.credential_generation ||\n-        tx.request?.nonce !== nonce) refuse(\"receipt-unavailable\");\n+\n     const latest = await readState();\n     const live = latest.entries.find(e => e.post_key === entry.post_key);\n     if (epoch !== started || latest.stopped || !live?.transaction || live.state === \"retired\" ||\n","log_utf8":"\u2716 current credential drift after submit cannot accept the old-generation signed response (18.198917ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 63.108958\n\n\u2716 failing tests:\n\ntest at test/worker.test.mjs:590:1\n\u2716 current credential drift after submit cannot accept the old-generation signed response (18.198917ms)\n  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:\n  \n  'held' !== 'unknown'\n  \n      at file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:597:12\n      at async withWorker (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:148:5)\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:591:3)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: true,\n    code: 'ERR_ASSERTION',\n    actual: 'held',\n    expected: 'unknown',\n    operator: 'strictEqual',\n    diff: 'simple'\n  }\n"},"durable-current-nonce":{"diff_utf8":"--- worker.mjs\n+++ worker.mjs.mutant\n@@ -145,8 +145,7 @@\n         tx.request?.nonce !== nonce) refuse(\"receipt-unavailable\");\n     const latest = await readState();\n     const live = latest.entries.find(e => e.post_key === entry.post_key);\n-    if (epoch !== started || latest.stopped || !live?.transaction || live.state === \"retired\" ||\n-        live.transaction.request?.nonce !== nonce || live.sha256 !== entry.sha256) refuse(\"receipt-unavailable\");\n+\n     const result = immutableResult(receipt);\n     if (live.transaction.result !== null && live.transaction.result !== result) refuse(\"receipt-unavailable\");\n     live.transaction.confirmed = true; live.transaction.result = result; live.transaction.request = null;\n","log_utf8":"\u2716 a changed durable request nonce after submit cannot be consumed by an older response (18.879667ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 62.961625\n\n\u2716 failing tests:\n\ntest at test/worker.test.mjs:602:1\n\u2716 a changed durable request nonce after submit cannot be consumed by an older response (18.879667ms)\n  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:\n  \n  'held' !== 'unknown'\n  \n      at file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:609:12\n      at async withWorker (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:148:5)\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:603:3)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: true,\n    code: 'ERR_ASSERTION',\n    actual: 'held',\n    expected: 'unknown',\n    operator: 'strictEqual',\n    diff: 'simple'\n  }\n"},"post-write-ui-epoch":{"diff_utf8":"--- worker.mjs\n+++ worker.mjs.mutant\n@@ -155,7 +155,6 @@\n     live.state = \"held\";\n     if (receipt.stage === \"refused\") latest.entries = latest.entries.map(e => e === live ? retire(e) : e);\n     await saveState(latest);\n-    if (epoch !== started || stopRequested) return uiResult({...entry, state: \"unknown\"}, reserved.duplicate);\n     return {...uiResult(live, reserved.duplicate), message: receipt.stage === \"refused\"\n       ? \"Refused by the verified receiver; not saved. This post cannot be replayed.\" : \"Held, not saved\"};\n   } catch {\n","log_utf8":"\u2716 Stop during the final durable acceptance write suppresses the accepted UI result (18.163833ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 61.677667\n\n\u2716 failing tests:\n\ntest at test/worker.test.mjs:615:1\n\u2716 Stop during the final durable acceptance write suppresses the accepted UI result (18.163833ms)\n  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:\n  \n  'held' !== 'unknown'\n  \n      at file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:628:14\n      at async withWorker (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:148:5)\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:616:3)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: true,\n    code: 'ERR_ASSERTION',\n    actual: 'held',\n    expected: 'unknown',\n    operator: 'strictEqual',\n    diff: 'simple'\n  }\n"},"immutable-result-conflict":{"diff_utf8":"--- worker.mjs\n+++ worker.mjs.mutant\n@@ -148,7 +148,7 @@\n     if (epoch !== started || latest.stopped || !live?.transaction || live.state === \"retired\" ||\n         live.transaction.request?.nonce !== nonce || live.sha256 !== entry.sha256) refuse(\"receipt-unavailable\");\n     const result = immutableResult(receipt);\n-    if (live.transaction.result !== null && live.transaction.result !== result) refuse(\"receipt-unavailable\");\n+\n     live.transaction.confirmed = true; live.transaction.result = result; live.transaction.request = null;\n     // Single-worker queue + one capture_state write consumes the retained nonce\n     // together with the result. No UI acceptance before durable write succeeds.\n","log_utf8":"\u2716 a different validly signed immutable result for the same capture remains UNKNOWN (20.152959ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 64.287333\n\n\u2716 failing tests:\n\ntest at test/worker.test.mjs:634:1\n\u2716 a different validly signed immutable result for the same capture remains UNKNOWN (20.152959ms)\n  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:\n  \n  'held' !== 'unknown'\n  \n      at file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:643:12\n      at async withWorker (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:148:5)\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:635:3)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: true,\n    code: 'ERR_ASSERTION',\n    actual: 'held',\n    expected: 'unknown',\n    operator: 'strictEqual',\n    diff: 'simple'\n  }\n"},"actual-extension-origin":{"diff_utf8":"--- worker.mjs\n+++ worker.mjs.mutant\n@@ -177,7 +177,7 @@\n       device_ref: policy.device_ref};\n     // Chrome extension URL .origin can be \"null\" in generic URL implementations.\n     action.extension_origin = chrome.runtime.getURL(\"\").replace(/\\/$/, \"\");\n-    if (!/^chrome-extension:\\/\\/[a-p]{32}$/.test(action.extension_origin)) refuse(\"pairing-unavailable\");\n+\n     controller = new AbortController();\n     try {\n       const pending = await pairingPending(await exchange(PAIRINGS, encode(action),\n","log_utf8":"\u2716 an invalid actual extension origin refuses pairing before the network (3.179417ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 51.825167\n\n\u2716 failing tests:\n\ntest at test/worker.test.mjs:650:1\n\u2716 an invalid actual extension origin refuses pairing before the network (3.179417ms)\n  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:\n  + actual - expected\n  \n  + 'receipt-unavailable'\n  - 'pairing-unavailable'\n  \n      at withWorker.extensionId (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:653:12)\n      at async withWorker (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:148:5)\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:651:3)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: true,\n    code: 'ERR_ASSERTION',\n    actual: 'receipt-unavailable',\n    expected: 'pairing-unavailable',\n    operator: 'strictEqual',\n    diff: 'simple'\n  }\n"},"claim-transport-epoch":{"diff_utf8":"--- worker.mjs\n+++ worker.mjs.mutant\n@@ -208,7 +208,6 @@\n         challenge: pending.challenge, client_nonce: pending.client_nonce,\n         extension_origin: pending.extension_origin, device_ref: pending.device_ref}),\n       {pairing: true, authorization: \"Pairing \" + pending.poll_secret, fetcher, signal: controller.signal});\n-      if (epoch !== started) refuse(\"pairing-unavailable\");\n       if (value === null) {\n         if (Math.floor(Date.now() / 1000) >= pending.expires_at) refuse(\"pairing-unavailable\");\n         pending.next_poll_at = Math.floor(Date.now() / 1000) + 5;\n","log_utf8":"\u2716 forget at claim transport completion cannot restore pending secrets from an empty202 (10.539166ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 95.384416\n\n\u2716 failing tests:\n\ntest at test/worker.test.mjs:657:1\n\u2716 forget at claim transport completion cannot restore pending secrets from an empty202 (10.539166ms)\n  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:\n  \n  true !== false\n  \n      at file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:667:14\n      at async withWorker (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:148:5)\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:658:3)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: true,\n    code: 'ERR_ASSERTION',\n    actual: true,\n    expected: false,\n    operator: 'strictEqual',\n    diff: 'simple'\n  }\n"},"claim-key-validation-epoch":{"diff_utf8":"--- worker.mjs\n+++ worker.mjs.mutant\n@@ -216,7 +216,6 @@\n         return {message: \"Approval pending. You may explicitly check again after five seconds; no background poll runs.\"};\n       }\n       const pair = await pairingClaimed(value, pending, policy, Math.floor(Date.now() / 1000));\n-      if (epoch !== started) refuse(\"pairing-unavailable\");\n       await chrome.storage.local.set({receiver_auth: pair});\n       return {message: \"Receiver paired for this single operator. Source and DT admission remain unavailable.\"};\n     } catch {\n","log_utf8":"\u2716 forget during claimed key validation cannot persist or expose a new credential (13.802667ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 60.112416\n\n\u2716 failing tests:\n\ntest at test/worker.test.mjs:673:1\n\u2716 forget during claimed key validation cannot persist or expose a new credential (13.802667ms)\n  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:\n  \n  true !== false\n  \n      at file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:686:14\n      at async withWorker (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:148:5)\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/worker.test.mjs:674:3)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: true,\n    code: 'ERR_ASSERTION',\n    actual: true,\n    expected: false,\n    operator: 'strictEqual',\n    diff: 'simple'\n  }\n"},"start-client-nonce":{"diff_utf8":"--- model.mjs\n+++ model.mjs.mutant\n@@ -306,8 +306,7 @@\n export async function pairingPending(value, action, now) {\n   try {\n     exactKeys(value, [\"schema\", \"pairing_id\", \"challenge\", \"client_nonce\", \"extension_origin\", \"device_ref\", \"kid\", \"public_key\", \"expires_at\", \"poll_secret\"]);\n-    if (value.schema !== \"dt-x-pairing-pending/v1\" || value.client_nonce !== action.client_nonce ||\n-        value.extension_origin !== action.extension_origin || value.device_ref !== action.device_ref ||\n+    if (value.schema !== \"dt-x-pairing-pending/v1\" || value.extension_origin !== action.extension_origin || value.device_ref !== action.device_ref ||\n         typeof value.kid !== \"string\" || !REF.test(value.kid) || !Number.isSafeInteger(value.expires_at) ||\n         value.expires_at <= now || value.expires_at > now + 300) refuse();\n     unbase64(value.pairing_id, 16); unbase64(value.challenge, 16); unbase64(value.poll_secret, 32); unbase64(value.client_nonce, 32);\n","log_utf8":"\u2716 pairing start independently binds nonce, actual extension origin and device (2.7855ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 46.293792\n\n\u2716 failing tests:\n\ntest at test/model.test.mjs:201:1\n\u2716 pairing start independently binds nonce, actual extension origin and device (2.7855ms)\n  AssertionError [ERR_ASSERTION]: Missing expected rejection.\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/model.test.mjs:208:5)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: false,\n    code: 'ERR_ASSERTION',\n    actual: undefined,\n    expected: undefined,\n    operator: 'rejects',\n    diff: 'simple'\n  }\n"},"start-extension-origin":{"diff_utf8":"--- model.mjs\n+++ model.mjs.mutant\n@@ -307,7 +307,7 @@\n   try {\n     exactKeys(value, [\"schema\", \"pairing_id\", \"challenge\", \"client_nonce\", \"extension_origin\", \"device_ref\", \"kid\", \"public_key\", \"expires_at\", \"poll_secret\"]);\n     if (value.schema !== \"dt-x-pairing-pending/v1\" || value.client_nonce !== action.client_nonce ||\n-        value.extension_origin !== action.extension_origin || value.device_ref !== action.device_ref ||\n+        value.device_ref !== action.device_ref ||\n         typeof value.kid !== \"string\" || !REF.test(value.kid) || !Number.isSafeInteger(value.expires_at) ||\n         value.expires_at <= now || value.expires_at > now + 300) refuse();\n     unbase64(value.pairing_id, 16); unbase64(value.challenge, 16); unbase64(value.poll_secret, 32); unbase64(value.client_nonce, 32);\n","log_utf8":"\u2716 pairing start independently binds nonce, actual extension origin and device (3.058458ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 47.84625\n\n\u2716 failing tests:\n\ntest at test/model.test.mjs:201:1\n\u2716 pairing start independently binds nonce, actual extension origin and device (3.058458ms)\n  AssertionError [ERR_ASSERTION]: Missing expected rejection.\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/model.test.mjs:208:5)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: false,\n    code: 'ERR_ASSERTION',\n    actual: undefined,\n    expected: undefined,\n    operator: 'rejects',\n    diff: 'simple'\n  }\n"},"start-device-ref":{"diff_utf8":"--- model.mjs\n+++ model.mjs.mutant\n@@ -307,8 +307,7 @@\n   try {\n     exactKeys(value, [\"schema\", \"pairing_id\", \"challenge\", \"client_nonce\", \"extension_origin\", \"device_ref\", \"kid\", \"public_key\", \"expires_at\", \"poll_secret\"]);\n     if (value.schema !== \"dt-x-pairing-pending/v1\" || value.client_nonce !== action.client_nonce ||\n-        value.extension_origin !== action.extension_origin || value.device_ref !== action.device_ref ||\n-        typeof value.kid !== \"string\" || !REF.test(value.kid) || !Number.isSafeInteger(value.expires_at) ||\n+        value.extension_origin !== action.extension_origin || typeof value.kid !== \"string\" || !REF.test(value.kid) || !Number.isSafeInteger(value.expires_at) ||\n         value.expires_at <= now || value.expires_at > now + 300) refuse();\n     unbase64(value.pairing_id, 16); unbase64(value.challenge, 16); unbase64(value.poll_secret, 32); unbase64(value.client_nonce, 32);\n     return {...value, fingerprint: await keyFingerprint(value.public_key)};\n","log_utf8":"\u2716 pairing start independently binds nonce, actual extension origin and device (3.240708ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 49.341125\n\n\u2716 failing tests:\n\ntest at test/model.test.mjs:201:1\n\u2716 pairing start independently binds nonce, actual extension origin and device (3.240708ms)\n  AssertionError [ERR_ASSERTION]: Missing expected rejection.\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/model.test.mjs:208:5)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: false,\n    code: 'ERR_ASSERTION',\n    actual: undefined,\n    expected: undefined,\n    operator: 'rejects',\n    diff: 'simple'\n  }\n"},"protected-typ":{"diff_utf8":"--- model.mjs\n+++ model.mjs.mutant\n@@ -363,7 +363,7 @@\n     const decode = s => new TextDecoder(\"utf-8\", {fatal: true, ignoreBOM: true}).decode(unbase64(s));\n     const header = strictJSON(decode(segments[0])), value = strictJSON(decode(segments[1]));\n     exactKeys(header, [\"alg\", \"typ\", \"kid\"]);\n-    if (header.alg !== \"ES256\" || header.typ !== \"dt-x-capture-receipt+jws\" || header.kid !== pair.kid) refuse();\n+    if (header.alg !== \"ES256\" || header.kid !== pair.kid) refuse();\n     const keys = [\"schema\", \"issuer\", \"audience\", \"method\", \"path\", \"caller_ref\", \"device_ref\", \"reservation_generation\", \"response_generation\",\n       \"nonce\", \"capture_id\", \"post_url\", \"payload_sha256\", \"payload_length\", \"receipt_id\", \"stage\", \"issued_at\", \"expires_at\"];\n     // No adopted DT/source proof port exists. A valid signature alone can never\n","log_utf8":"\u2716 each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (5.440916ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 69.335042\n\n\u2716 failing tests:\n\ntest at test/model.test.mjs:185:1\n\u2716 each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (5.440916ms)\n  AssertionError [ERR_ASSERTION]: Missing expected rejection.\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/model.test.mjs:189:3)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: false,\n    code: 'ERR_ASSERTION',\n    actual: undefined,\n    expected: undefined,\n    operator: 'rejects',\n    diff: 'simple'\n  }\n"},"issued-freshness":{"diff_utf8":"--- model.mjs\n+++ model.mjs.mutant\n@@ -385,7 +385,7 @@\n         (value.stage === \"refused\" && (!/^xref_[a-f0-9]{32}$/.test(value.receipt_id) ||\n           ![\"policy_denied\", \"source_withdrawn\", \"retention_expired\", \"invalid_source\"].includes(value.reason))) ||\n         value.expires_at <= value.issued_at || value.expires_at - value.issued_at > 300 ||\n-        value.issued_at > now + 60 || value.expires_at < now - 60) refuse();\n+        value.expires_at < now - 60) refuse();\n     if (await keyFingerprint(pair.public_key) !== pair.fingerprint) refuse();\n     const key = await crypto.subtle.importKey(\"raw\", unbase64(pair.public_key, 65), {name: \"ECDSA\", namedCurve: \"P-256\"}, false, [\"verify\"]);\n     if (!await crypto.subtle.verify({name: \"ECDSA\", hash: \"SHA-256\"}, key, unbase64(segments[2], 64),\n","log_utf8":"\u2716 each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (7.850125ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 55.258458\n\n\u2716 failing tests:\n\ntest at test/model.test.mjs:185:1\n\u2716 each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (7.850125ms)\n  AssertionError [ERR_ASSERTION]: Missing expected rejection.\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/model.test.mjs:192:5)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: false,\n    code: 'ERR_ASSERTION',\n    actual: undefined,\n    expected: undefined,\n    operator: 'rejects',\n    diff: 'simple'\n  }\n"},"expiry-freshness":{"diff_utf8":"--- model.mjs\n+++ model.mjs.mutant\n@@ -385,7 +385,7 @@\n         (value.stage === \"refused\" && (!/^xref_[a-f0-9]{32}$/.test(value.receipt_id) ||\n           ![\"policy_denied\", \"source_withdrawn\", \"retention_expired\", \"invalid_source\"].includes(value.reason))) ||\n         value.expires_at <= value.issued_at || value.expires_at - value.issued_at > 300 ||\n-        value.issued_at > now + 60 || value.expires_at < now - 60) refuse();\n+        value.issued_at > now + 60) refuse();\n     if (await keyFingerprint(pair.public_key) !== pair.fingerprint) refuse();\n     const key = await crypto.subtle.importKey(\"raw\", unbase64(pair.public_key, 65), {name: \"ECDSA\", namedCurve: \"P-256\"}, false, [\"verify\"]);\n     if (!await crypto.subtle.verify({name: \"ECDSA\", hash: \"SHA-256\"}, key, unbase64(segments[2], 64),\n","log_utf8":"\u2716 each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (5.860958ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 53.838959\n\n\u2716 failing tests:\n\ntest at test/model.test.mjs:185:1\n\u2716 each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (5.860958ms)\n  AssertionError [ERR_ASSERTION]: Missing expected rejection.\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/model.test.mjs:192:5)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: false,\n    code: 'ERR_ASSERTION',\n    actual: undefined,\n    expected: undefined,\n    operator: 'rejects',\n    diff: 'simple'\n  }\n"},"refused-reason-enum":{"diff_utf8":"--- model.mjs\n+++ model.mjs.mutant\n@@ -382,8 +382,7 @@\n       if (!Number.isSafeInteger(value[key]) || value[key] < 0) refuse();\n     }\n     if (typeof value.receipt_id !== \"string\" || !REF.test(value.receipt_id) ||\n-        (value.stage === \"refused\" && (!/^xref_[a-f0-9]{32}$/.test(value.receipt_id) ||\n-          ![\"policy_denied\", \"source_withdrawn\", \"retention_expired\", \"invalid_source\"].includes(value.reason))) ||\n+        (value.stage === \"refused\" && (!/^xref_[a-f0-9]{32}$/.test(value.receipt_id))) ||\n         value.expires_at <= value.issued_at || value.expires_at - value.issued_at > 300 ||\n         value.issued_at > now + 60 || value.expires_at < now - 60) refuse();\n     if (await keyFingerprint(pair.public_key) !== pair.fingerprint) refuse();\n","log_utf8":"\u2716 each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (6.765292ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 51.045167\n\n\u2716 failing tests:\n\ntest at test/model.test.mjs:185:1\n\u2716 each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (6.765292ms)\n  AssertionError [ERR_ASSERTION]: Missing expected rejection.\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/model.test.mjs:197:5)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: false,\n    code: 'ERR_ASSERTION',\n    actual: undefined,\n    expected: undefined,\n    operator: 'rejects',\n    diff: 'simple'\n  }\n"},"refused-xref-format":{"diff_utf8":"--- model.mjs\n+++ model.mjs.mutant\n@@ -382,8 +382,7 @@\n       if (!Number.isSafeInteger(value[key]) || value[key] < 0) refuse();\n     }\n     if (typeof value.receipt_id !== \"string\" || !REF.test(value.receipt_id) ||\n-        (value.stage === \"refused\" && (!/^xref_[a-f0-9]{32}$/.test(value.receipt_id) ||\n-          ![\"policy_denied\", \"source_withdrawn\", \"retention_expired\", \"invalid_source\"].includes(value.reason))) ||\n+        (value.stage === \"refused\" && (![\"policy_denied\", \"source_withdrawn\", \"retention_expired\", \"invalid_source\"].includes(value.reason))) ||\n         value.expires_at <= value.issued_at || value.expires_at - value.issued_at > 300 ||\n         value.issued_at > now + 60 || value.expires_at < now - 60) refuse();\n     if (await keyFingerprint(pair.public_key) !== pair.fingerprint) refuse();\n","log_utf8":"\u2716 each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (6.649542ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 52.669041\n\n\u2716 failing tests:\n\ntest at test/model.test.mjs:185:1\n\u2716 each independent header typ, freshness, refusal reason and xref pin rejects an otherwise valid signature (6.649542ms)\n  AssertionError [ERR_ASSERTION]: Missing expected rejection.\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/model.test.mjs:197:5)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: false,\n    code: 'ERR_ASSERTION',\n    actual: undefined,\n    expected: undefined,\n    operator: 'rejects',\n    diff: 'simple'\n  }\n"},"http-redirect":{"diff_utf8":"--- transport.mjs\n+++ transport.mjs.mutant\n@@ -32,7 +32,7 @@\n     if (captureId) headers[\"Idempotency-Key\"] = captureId;\n     const response = await fetcher(url, {method: \"POST\", credentials: \"omit\", redirect: \"error\",\n       referrerPolicy: \"no-referrer\", cache: \"no-store\", signal: controller.signal, headers, body});\n-    if (response.redirected || response.url !== url || response.headers.get(\"cache-control\") !== \"no-store\") refuse(\"receipt-unavailable\");\n+    if (response.url !== url || response.headers.get(\"cache-control\") !== \"no-store\") refuse(\"receipt-unavailable\");\n     if (pairing && response.status === 202 && path.endsWith(\"/claim\")) {\n       // A bounded empty 202 is the sole continuation case. It does not issue a token.\n       const reader = response.body?.getReader();\n","log_utf8":"\u2716 valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (22.128333ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 66.619542\n\n\u2716 failing tests:\n\ntest at test/transport.test.mjs:90:1\n\u2716 valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (22.128333ms)\n  AssertionError [ERR_ASSERTION]: Missing expected rejection.\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/transport.test.mjs:103:31)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: false,\n    code: 'ERR_ASSERTION',\n    actual: undefined,\n    expected: /receipt-unavailable/,\n    operator: 'rejects',\n    diff: 'simple'\n  }\n"},"http-final-url":{"diff_utf8":"--- transport.mjs\n+++ transport.mjs.mutant\n@@ -32,7 +32,7 @@\n     if (captureId) headers[\"Idempotency-Key\"] = captureId;\n     const response = await fetcher(url, {method: \"POST\", credentials: \"omit\", redirect: \"error\",\n       referrerPolicy: \"no-referrer\", cache: \"no-store\", signal: controller.signal, headers, body});\n-    if (response.redirected || response.url !== url || response.headers.get(\"cache-control\") !== \"no-store\") refuse(\"receipt-unavailable\");\n+    if (response.redirected || response.headers.get(\"cache-control\") !== \"no-store\") refuse(\"receipt-unavailable\");\n     if (pairing && response.status === 202 && path.endsWith(\"/claim\")) {\n       // A bounded empty 202 is the sole continuation case. It does not issue a token.\n       const reader = response.body?.getReader();\n","log_utf8":"\u2716 valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (21.512458ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 67.847792\n\n\u2716 failing tests:\n\ntest at test/transport.test.mjs:90:1\n\u2716 valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (21.512458ms)\n  AssertionError [ERR_ASSERTION]: Missing expected rejection.\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/transport.test.mjs:103:31)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: false,\n    code: 'ERR_ASSERTION',\n    actual: undefined,\n    expected: /receipt-unavailable/,\n    operator: 'rejects',\n    diff: 'simple'\n  }\n"},"http-no-store":{"diff_utf8":"--- transport.mjs\n+++ transport.mjs.mutant\n@@ -32,7 +32,7 @@\n     if (captureId) headers[\"Idempotency-Key\"] = captureId;\n     const response = await fetcher(url, {method: \"POST\", credentials: \"omit\", redirect: \"error\",\n       referrerPolicy: \"no-referrer\", cache: \"no-store\", signal: controller.signal, headers, body});\n-    if (response.redirected || response.url !== url || response.headers.get(\"cache-control\") !== \"no-store\") refuse(\"receipt-unavailable\");\n+    if (response.redirected || response.url !== url) refuse(\"receipt-unavailable\");\n     if (pairing && response.status === 202 && path.endsWith(\"/claim\")) {\n       // A bounded empty 202 is the sole continuation case. It does not issue a token.\n       const reader = response.body?.getReader();\n","log_utf8":"\u2716 valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (20.763208ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 64.956125\n\n\u2716 failing tests:\n\ntest at test/transport.test.mjs:90:1\n\u2716 valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (20.763208ms)\n  AssertionError [ERR_ASSERTION]: Missing expected rejection.\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/transport.test.mjs:103:31)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: false,\n    code: 'ERR_ASSERTION',\n    actual: undefined,\n    expected: /receipt-unavailable/,\n    operator: 'rejects',\n    diff: 'simple'\n  }\n"},"http-status":{"diff_utf8":"--- transport.mjs\n+++ transport.mjs.mutant\n@@ -39,8 +39,7 @@\n       if (reader) { try { const x = await reader.read(); if (!x.done) refuse(); } finally { await reader.cancel().catch(() => {}); reader.releaseLock(); } }\n       return null;\n     }\n-    if (response.status !== (pairing && path === PAIRINGS ? 201 : 200) ||\n-        response.headers.get(\"content-type\")?.split(\";\")[0].trim().toLowerCase() !== (pairing ? \"application/json\" : \"application/jose\")) refuse(\"receipt-unavailable\");\n+    if (response.headers.get(\"content-type\")?.split(\";\")[0].trim().toLowerCase() !== (pairing ? \"application/json\" : \"application/jose\")) refuse(\"receipt-unavailable\");\n     const max = pairing ? 4096 : 8192, length = response.headers.get(\"content-length\");\n     if (length !== null && (!/^[0-9]{1,5}$/.test(length) || Number(length) > max)) refuse(\"receipt-unavailable\");\n     const reader = response.body?.getReader(); if (!reader) refuse(\"receipt-unavailable\");\n","log_utf8":"\u2716 valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (19.852708ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 62.974708\n\n\u2716 failing tests:\n\ntest at test/transport.test.mjs:90:1\n\u2716 valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (19.852708ms)\n  AssertionError [ERR_ASSERTION]: Missing expected rejection.\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/transport.test.mjs:103:31)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: false,\n    code: 'ERR_ASSERTION',\n    actual: undefined,\n    expected: /receipt-unavailable/,\n    operator: 'rejects',\n    diff: 'simple'\n  }\n"},"http-content-type":{"diff_utf8":"--- transport.mjs\n+++ transport.mjs.mutant\n@@ -39,8 +39,7 @@\n       if (reader) { try { const x = await reader.read(); if (!x.done) refuse(); } finally { await reader.cancel().catch(() => {}); reader.releaseLock(); } }\n       return null;\n     }\n-    if (response.status !== (pairing && path === PAIRINGS ? 201 : 200) ||\n-        response.headers.get(\"content-type\")?.split(\";\")[0].trim().toLowerCase() !== (pairing ? \"application/json\" : \"application/jose\")) refuse(\"receipt-unavailable\");\n+    if (response.status !== (pairing && path === PAIRINGS ? 201 : 200)) refuse(\"receipt-unavailable\");\n     const max = pairing ? 4096 : 8192, length = response.headers.get(\"content-length\");\n     if (length !== null && (!/^[0-9]{1,5}$/.test(length) || Number(length) > max)) refuse(\"receipt-unavailable\");\n     const reader = response.body?.getReader(); if (!reader) refuse(\"receipt-unavailable\");\n","log_utf8":"\u2716 valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (20.155ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 61.497625\n\n\u2716 failing tests:\n\ntest at test/transport.test.mjs:90:1\n\u2716 valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (20.155ms)\n  AssertionError [ERR_ASSERTION]: Missing expected rejection.\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/transport.test.mjs:103:31)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: false,\n    code: 'ERR_ASSERTION',\n    actual: undefined,\n    expected: /receipt-unavailable/,\n    operator: 'rejects',\n    diff: 'simple'\n  }\n"},"declared-length-cap":{"diff_utf8":"--- transport.mjs\n+++ transport.mjs.mutant\n@@ -42,7 +42,7 @@\n     if (response.status !== (pairing && path === PAIRINGS ? 201 : 200) ||\n         response.headers.get(\"content-type\")?.split(\";\")[0].trim().toLowerCase() !== (pairing ? \"application/json\" : \"application/jose\")) refuse(\"receipt-unavailable\");\n     const max = pairing ? 4096 : 8192, length = response.headers.get(\"content-length\");\n-    if (length !== null && (!/^[0-9]{1,5}$/.test(length) || Number(length) > max)) refuse(\"receipt-unavailable\");\n+\n     const reader = response.body?.getReader(); if (!reader) refuse(\"receipt-unavailable\");\n     const cancel = () => { void reader.cancel().catch(() => {}); };\n     controller.signal.addEventListener(\"abort\", cancel, {once: true});\n","log_utf8":"\u2716 declared response cap is enforced before acquiring or reading a valid signed body (15.976584ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 57.629\n\n\u2716 failing tests:\n\ntest at test/transport.test.mjs:106:1\n\u2716 declared response cap is enforced before acquiring or reading a valid signed body (15.976584ms)\n  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:\n  \n  1 !== 0\n  \n      at TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/transport.test.mjs:116:10)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: true,\n    code: 'ERR_ASSERTION',\n    actual: 1,\n    expected: 0,\n    operator: 'strictEqual',\n    diff: 'simple'\n  }\n"},"stream-length-cap":{"diff_utf8":"--- transport.mjs\n+++ transport.mjs.mutant\n@@ -50,7 +50,7 @@\n     try {\n       for (;;) {\n         const {done, value} = await reader.read(); if (done) break;\n-        size += value.length; if (size > max) refuse(\"receipt-unavailable\"); chunks.push(value);\n+        size += value.length; chunks.push(value);\n       }\n     } finally { controller.signal.removeEventListener(\"abort\", cancel); await reader.cancel().catch(() => {}); reader.releaseLock(); }\n     if (length !== null && Number(length) !== size) refuse(\"receipt-unavailable\");\n","log_utf8":"\u2716 streamed response cap cancels at the first over-cap chunk before any extra read (14.851084ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 56.056584\n\n\u2716 failing tests:\n\ntest at test/transport.test.mjs:119:1\n\u2716 streamed response cap cancels at the first over-cap chunk before any extra read (14.851084ms)\n  AssertionError [ERR_ASSERTION]: Expected values to be strictly equal:\n  \n  2 !== 1\n  \n      at TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/transport.test.mjs:130:10)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: true,\n    code: 'ERR_ASSERTION',\n    actual: 2,\n    expected: 1,\n    operator: 'strictEqual',\n    diff: 'simple'\n  }\n"},"content-length-equality":{"diff_utf8":"--- transport.mjs\n+++ transport.mjs.mutant\n@@ -53,7 +53,7 @@\n         size += value.length; if (size > max) refuse(\"receipt-unavailable\"); chunks.push(value);\n       }\n     } finally { controller.signal.removeEventListener(\"abort\", cancel); await reader.cancel().catch(() => {}); reader.releaseLock(); }\n-    if (length !== null && Number(length) !== size) refuse(\"receipt-unavailable\");\n+\n     const bytes = new Uint8Array(size); let offset = 0;\n     for (const c of chunks) { bytes.set(c, offset); offset += c.length; }\n     const text = new TextDecoder(\"utf-8\", {fatal: true, ignoreBOM: true}).decode(bytes);\n","log_utf8":"\u2716 valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (21.672083ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 89.167583\n\n\u2716 failing tests:\n\ntest at test/transport.test.mjs:90:1\n\u2716 valid signed receipts cannot mask individual HTTP status, URL, redirect, cache, type or length errors (21.672083ms)\n  AssertionError [ERR_ASSERTION]: Missing expected rejection.\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/transport.test.mjs:103:31)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: false,\n    code: 'ERR_ASSERTION',\n    actual: undefined,\n    expected: /receipt-unavailable/,\n    operator: 'rejects',\n    diff: 'simple'\n  }\n"},"bom-model":{"diff_utf8":"--- model.mjs\n+++ model.mjs.mutant\n@@ -360,7 +360,7 @@\n   try {\n     if (typeof compact !== \"string\" || compact.length > 8192 || !Number.isSafeInteger(now) || now < 0) refuse();\n     const segments = compact.split(\".\"); if (segments.length !== 3) refuse();\n-    const decode = s => new TextDecoder(\"utf-8\", {fatal: true, ignoreBOM: true}).decode(unbase64(s));\n+    const decode = s => new TextDecoder(\"utf-8\", {fatal: true}).decode(unbase64(s));\n     const header = strictJSON(decode(segments[0])), value = strictJSON(decode(segments[1]));\n     exactKeys(header, [\"alg\", \"typ\", \"kid\"]);\n     if (header.alg !== \"ES256\" || header.typ !== \"dt-x-capture-receipt+jws\" || header.kid !== pair.kid) refuse();\n","log_utf8":"\u2716 a correctly signed BOM-prefixed protected header or payload is noncanonical and refuses (4.775167ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 47.744209\n\n\u2716 failing tests:\n\ntest at test/model.test.mjs:212:1\n\u2716 a correctly signed BOM-prefixed protected header or payload is noncanonical and refuses (4.775167ms)\n  AssertionError [ERR_ASSERTION]: Missing expected rejection.\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/model.test.mjs:217:3)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: false,\n    code: 'ERR_ASSERTION',\n    actual: undefined,\n    expected: undefined,\n    operator: 'rejects',\n    diff: 'simple'\n  }\n"},"bom-transport":{"diff_utf8":"--- transport.mjs\n+++ transport.mjs.mutant\n@@ -56,7 +56,7 @@\n     if (length !== null && Number(length) !== size) refuse(\"receipt-unavailable\");\n     const bytes = new Uint8Array(size); let offset = 0;\n     for (const c of chunks) { bytes.set(c, offset); offset += c.length; }\n-    const text = new TextDecoder(\"utf-8\", {fatal: true, ignoreBOM: true}).decode(bytes);\n+    const text = new TextDecoder(\"utf-8\", {fatal: true}).decode(bytes);\n     return pairing ? strictJSON(text) : text;\n   };\n   try { return await Promise.race([operation(), interrupted]); }\n","log_utf8":"\u2716 an outer UTF8 BOM cannot be stripped to turn a malformed response into valid JOSE (17.264875ms)\n\u2139 tests 1\n\u2139 suites 0\n\u2139 pass 0\n\u2139 fail 1\n\u2139 cancelled 0\n\u2139 skipped 0\n\u2139 todo 0\n\u2139 duration_ms 66.453583\n\n\u2716 failing tests:\n\ntest at test/transport.test.mjs:133:1\n\u2716 an outer UTF8 BOM cannot be stripped to turn a malformed response into valid JOSE (17.264875ms)\n  AssertionError [ERR_ASSERTION]: Missing expected rejection.\n      at async TestContext.<anonymous> (file:///Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture-secure-client/test/transport.test.mjs:137:3)\n      at async Test.run (node:internal/test_runner/test:1404:7)\n      at async startSubtestAfterBootstrap (node:internal/test_runner/harness:387:3) {\n    generatedMessage: false,\n    code: 'ERR_ASSERTION',\n    actual: undefined,\n    expected: undefined,\n    operator: 'rejects',\n    diff: 'simple'\n  }\n"}}}
```
