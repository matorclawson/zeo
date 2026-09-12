**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

Independent review finds no remaining concrete blocker in the exact finite installed727 MCP witness below. The supervisor's initially discovered false-zero failure disposition is corrected in v3. This is source and inert binding review only; no runtime, supervisor, native verifier, build or test was executed by this reviewer. Principal's exact one-attempt admission and full actual receiving remain separate.

## Frozen inputs

| Input | SHA256 |
| --- | --- |
| `/tmp/zeo-runtime-727-installed-mcp-witness-supervisor-20260912-v3.rb` | `177cf565639fc4267a7a3285e19b756830b7a840fb1768be5c299d5a8d7a6ce8` |
| `/tmp/zeo-runtime-727-installed-mcp-witness-proposal-20260912-v1.json` | `f0cf48174f02947f1f1e5c83773e29f6ba5ff16c7e6a288fb4719e3de2e94bd1` |
| `/tmp/zeo-runtime-727-installed-mcp-witness-outer-20260912-v1.json` | `3855506c792afea4a817c84d208968b6d6874453004f8589c7ae4492d3c3a1b2` |
| `/tmp/zeo-runtime-727-installed-mcp-witness-requests-20260912-v1.ndjson` | `51ab9a77648062f1ba9c167fca30c0db6840f14a8ab1994c77c602c5e8107ad6` |
| `/tmp/zeo-runtime-727-installed-mcp-witness-source-review-20260912-v1.md` | `0548dfaadf8cb3ac005afef1471e9c00382276b58e5e901969d63f3754dde367` |

The complete v2 supervisor, complete v2→v3 delta, final proposal/outer/source report and all three request lines were read. Independent inert decoding of only the three JSON-compatible source string literals, without eval/loading the supervisor, reproduced the separate289-byte request file exactly. Its methods are initialize, tools/list, ping, IDs1/2/3. There is no tools/call or initialized notification. All outer runner/interpreter/proposal/request hashes matched, and witness root/outer capture paths were absent at inspection.

## Product startup and dispatch trace

At source `727ac7cb32e70bfea4220a7c90a38fa6f324ae2c`, the exact invoked basename is zeo with argv mcp-server. The inspected `main.go` startup branch does not take the git/gh wrapper dispatch. Full `migrated.go` and `internal/legacyquery/command.go` show that non-flag mcp-server returns immediately from legacy selection and reaches the explicit mcpCommand branch before fallback filesystem discovery or other command dispatch.

Full `cmd/zeo/mcp.go` registers ten schema/handler descriptors in memory. Corpus discovery, relay execution, orientation and Codex probing are inside stored closures. Full `internal/mcp/server.go` handles initialize, tools/list and ping without reaching tools/call, schema compilation or Handler.Call. The handler field is excluded from descriptor JSON. The scanner consumes finite newline-delimited input and returns on EOF. Expected protocol is2024-11-05, namezeo, version0.13.0; tools are sorted and ping returns an empty object.

This supports the bounded application-path claim that these requests do not invoke mutation tools, launch daemons, call corpus operations or dispatch subprocess tools. Inspection found no product cmd/zeo/internal init functions; relevant reviewed initializers are static descriptors, maps, regular expressions and stored values/functions. Neither this review nor the source report claims exhaustive native loader, Go runtime or third-party initialization syscall tracing. Fresh HOME and empty PATH are not an OS filesystem/network sandbox.

## Exact installed inputs and effect confinement

The installed binary at `~/.local/lib/zeo-go-only-20260912-v1/pins/23835ce2be03d726384aa0d56853725888ea7f19f7499cf0e6c466ed0a92afbd/bin/zeo` was independently hashed as inert data:30646016 bytes, exact signed digest23835ce2, owned0700 and one link. The full installed manifest and prior installation result were read; their actual hashes are `18e41ea17689f85a5b2bf81ec99d642b807c56297088d7824ef784a8b75f24f2` and `d1f95ce7830d177f2fb44b0da8bfe6db94d1b95449e16cb4d80a7afa60fa35ca`. Both were owned0600 and bind the exact source727 unselected pin. The config was checked only by metadata and digest `b699dd5feb83408b3ad2f32c83f700c2e7221f0512edc5b5168e9301feeb5ef4`, owned0644, without exposing/copying its contents.

Supervisor preflight holds and rechecks binary, manifest, prior result and config; rejects hardlinks/special modes; requires exact pin receipt and unselected prior state; and observes both existing user symlinks plus relative pin alias. It creates only a new private witness evidence root with empty0700 work/home/tmp children, fixed input file and bounded evidence files. It performs no chmod, install, signing, selector or config write. The child receives only the private HOME/TMPDIR, empty PATH, LC_ALL and TZ, with inherited environment cleared and fixed cwd. The only child argv is exact installed binary plus mcp-server.

The outer packet pins the established `/usr/bin/ruby` digest `4d57327e7abe67e1c3f84a0869f4239b3324a3d7ea20a70077450e688282fe4f`, observed root0555, and exact supervisor argv, cleared environment, null supervisor stdin and exclusive0600 captures. It specifies the existing Principal outer90-second/64-KiB supervision and bounded cleanup. This is an invocation specification to be implemented by Principal; the inner script does not itself enforce outer launch conditions.

## Finite input, process cleanup and result validation

The child inherits a held read-only regular289-byte input descriptor. EOF follows the literal three records; no production stdin writer is connected. The post-call shared offset is checked before any rehash rewinds that descriptor, correcting the preparation-time offset ordering issue. Input content and identity are then rechecked.

The inner process has a20-second monotonic budget and262144-byte per-stream retained capture limit. Before/after-wait deadline arbitration fails closed and preserves reaped status before refusal. On error, only the newly created owned unreaped process group is eligible for TERM/KILL, followed by bounded drain; no existing process census is signaled. Native/kernel stalls are not claimed universally time-bounded. No runtime writes or descendants are expected on this source path; the supervisor is not a hostile-code sandbox.

Success requires zero child exit, no error/signal/truncation, empty stderr, all input consumed, exactly three newline responses, exact IDs/JSON-RPC envelopes, exact initialization identity, sorted ten-tool inventory with schema/description structure and empty ping result. It also rechecks all held inputs/config, both existing selectors, the relative pin alias, and unchanged empty private work/home/tmp directory observations. Full descriptor bodies remain available for receiving review; schema presence and catalogue identity are not mutation-handler behavior proof.

Independent review of v2 found that rescued HELD outcomes would fall through to Ruby exit0. This concrete finding was reported before execution. V3 adds only a bounded state/evidence-created/result-path/result-hash summary and an explicit success-state-only exit0; HELD exits1. The complete delta was read and corrects the defect. An exception while writing required result evidence itself still fails the supervisor, rather than yielding witness acceptance.

## Disposition

No further source correction is requested for the exact v3 operation. Principal must inspect the actual child call, complete stdout/stderr, result state and exit after any admitted attempt. A successful witness establishes only the installed binary's three-method stdio protocol response and the checked preservation conditions. It does not prove full MCP client lifecycle conformance, actual Codex reconnect, corpus-tool behavior, launcher adoption, quiescence of observed existing clients, daemon recovery, app acceptance or G20. Existing consumer/config/service processes remain outside its effect scope.

This preparation and review are after the21:30:55Z SOW59 cutoff; no later outcome is retroactively attributed to that frozen report. No witness execution outcome is asserted here.
