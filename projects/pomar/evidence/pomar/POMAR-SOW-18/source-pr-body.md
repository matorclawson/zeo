After a continuation journal save fails, repeated binding requests could return an in-memory binding as though it were durable. Result export could also succeed while a reserved successor had not been submitted. Both paths now hold until journal health and the successor's matching terminal record establish eligibility.

<details><summary>Changes and adapter boundary</summary>

Duplicate lookup and durability checks share one store lock. Healthy durable duplicates still succeed after subsequent workspace changes. Result eligibility checks reserved successors, including the interval before `Begin`, and holds an unhealthy journal; workspace inventory stays independent.

The adapter observer captures its launch incarnation. A delayed old notification cannot be assigned the current journal's scope or add pending permission state. Bounded diagnostic records preserve source/current incarnation, matching operation/thread/turn, method and payload digest; raw rejected provider content is excluded. No permissive test endpoint is added.

Public continuation documentation describes an external controller's disposition, with ZEO-RT as a consumer example. It explicitly limits the legacy `durable_non_acceptance` label to current journal absence, without replay/release authority or a stronger retry protocol.

The dedicated guest's root-owned login-shell profile preserves its intended Codex/Go paths after the base image resets PATH. This changes the guest environment only and preserves retained work and user files.

</details>

<details><summary>Validation and actual guest check</summary>

The two HTTP regressions failed against the merged baseline: duplicate-after-failed-save and result-before-submission each returned 200. They now require refusal, preserve disk evidence on reopen, and keep dispatch held. The existing successful idempotence case with subsequent dirty work stays green.

Production RPC-reader/broker-observer fixtures delay otherwise valid old notifications until a controlled scope replacement, including a reused thread with a new task's turn still unassigned. Old turn-start, completion and permission notifications cannot change accepted operations, acknowledgements, bindings or permissions. Rejection provenance survives reopen. This is a controlled adapter-consumption fixture, not an independently rerun live provider/VM fault campaign.

Full required `make verify` passed at exact head `cb434e4654dbc6b8bf3a9af2f6c6c6a8f3067809`, with the private hygiene gate, all macOS Go checks, clean pinned Swift build, 28 Swift tests, static Linux shim and signing. The agent environment race suite also passed.

Actual retained Linux guest operation `codex-login-shell-tool-discovery-v4` ran `/bin/sh -lc 'command -v go; go version; go env GOTOOLCHAIN GOPROXY GOFLAGS; go test ./cmd/pomar-shim'` without a PATH override or absolute Go invocation. It found `/usr/local/go/bin/go`, reported Go 1.27.0 Linux/arm64 and exited 0; the focused test passed from cache. The prior source patch, test log and result note were byte-identical. The guest was stopped with confirmed fencing afterwards.

The earlier all-package Linux failure on unchanged macOS-specific venue fields remains a separate red result; no host-package portability was added. Normal RT durable intent/event/result consumption and Ledger authenticated recipient proof remain separate. No permanent-service, account, CI, deployment or production-readiness claim follows.

</details>
