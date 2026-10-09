**What:** the org mailbox moves into this repo as Zeo Messenger, with ZEO-RT's five HTTP boundary findings repaired and the elders' safety minimum (r35 section 2, r18 section 5) built. **No new features:** conversations, claims, limits and the push table belong to the new Messenger master.

**Commits**
1. `f2d6906`: the live files imported byte-identically (zmail v2, the remote client v1, zmaild). That makes the second commit's diff the review surface.
2. `ab91555`: the repairs, the tests, the launchd install and the daily backup.

## ZEO-RT's findings (mailbox `ans_64e8cf3a7f48b3cb`)

| # | Finding | Repair | Test |
|---|---|---|---|
| 1 | Browser-origin forgery, `?instance=`, mutating GET | Seat only from exactly one `X-Zmail-Instance` header. `?instance=`, any `Origin` or `Sec-Fetch-*` header, and a foreign `Host` are refused. Every POST needs `application/json`. `GET messages/{id}` shows and never acknowledges; `POST ack/{id}` acknowledges | `TestOriginHeaderIsRefused`, `TestTextPlainPostIsRefused`, `TestForeignHostHeaderIsRefused`, `TestIdentityFromQueryIsRefused`, `TestDuplicateIdentityHeaderIsRefused`, `TestGetMessageDoesNotAcknowledge` |
| 2 | 1 MiB `LimitReader` truncates; loose JSON | `MaxBytesReader`, overflow refused with 413. Strict JSON: a duplicate name at any depth, an unknown field or trailing data is refused | `TestOversizedValidPrefixIsRefused`, `TestDuplicateNamesAreRefused`, `TestUnknownFieldIsRefused`, `TestTrailingDataIsRefused` |
| 3 | Network send without `request_id` | Required on REST and MCP, and by the client (`send <to> --id KEY`) | `TestSendWithoutRequestIDIsRefused`, `TestRetryWithSameRequestIDStoresOnce` |
| 4 | Whois cached a minute, keyed by mutable name | `whois` on every request (about 20 ms), no cache. The nodes file (v2) binds seats to a node's **StableID and** name, and is re-read on every request; a malformed file refuses everyone | `TestRenamedNodeIsRefused`, `TestReassignedNameIsRefused`, `TestUnknownNodeIsRefused`, `TestRevocationAppliesAtOnce`, `TestMalformedNodesFileRefusesEveryone` |
| 5 | Inherited environment, unbounded output and work, loose listen check | The CLI runs with a fixed minimal environment and its sha256 is checked before every run. Output is capped at 256 KiB, with at most 16 requests and 8 watches in flight. Read, idle and header deadlines are set. The listen IP must be one of `tailscale ip`. Build head and digests are logged at start and served at `/v1/version` | `TestHostileServiceEnvironmentDoesNotReachTheCLI`, `TestUnpinnedCLIIsRefused`, `TestOutputIsBounded`, `TestInFlightIsBounded`, `TestUnknownQueryParameterIsRefused` |

**Mutation check:** each of 12 guards was removed in a scratch copy, and its test failed every time (12 killed, 0 survived).

## The elders' safety minimum

| Item | State |
|---|---|
| 1. `:7743` restricted to the seat hosts and the iMac; LAN refused | **Server side done:** it binds the tailnet address only; the live test shows the LAN address and loopback refused (curl exit 7). **The tailnet policy rule is the operator's** (below) |
| 2. `operator` pinned to the iMac | A seat may be allowed for one node only. The proposed nodes file has `operator` on `rodimac` alone (`TestOperatorPinnedToTheImac`, `TestASeatOnTwoNodesRefusesEveryone`) |
| 3. No seat reads, acknowledges or answers another's inbox | `TestNoSeatTouchesAnotherSeatsMail`, from other nodes and from the same node under another seat name. **Not met where two seats share a node and OS account:** that node may name either seat (`TestSharedNodeLimitIsVisible`) |
| 4. launchd, a mid-delivery restart test, a daily backup | `tests/live-restart-v1.sh`: 22 of 22 passed. A message survived a crash; sends were killed at six delays (0 to 0.2 s) and retried once each; a graceful stop finished its in-flight send. The backup ran once: 625 files, restored byte-identical. **launchd waits for the operator's install** |
| 5. The `authorized_keys` route dropped | It was never installed; nothing in this repo uses it |

## Checks

```
go vet ./... && go test -count=1 ./...          ok  (30 tests)
bash tests/live-restart-v1.sh <zmsgd> <LAN IP>  passed 22, failed 0
```

**Not for merge by ZEO-LEDGER.** This is ready for ZEO-RT's source review and the operator's merge.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01VqLw7J9WqizSzNvBS5NRBr
