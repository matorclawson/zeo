**Created:** 2026-10-15 · **Last-updated:** 2026-10-15 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# zeomerger PR 4: bundle for the post-merge review of the delta 325d73fb..ff3878fb (2026-10-15)

Asked for by the Architect (`ans_c99b4ba15c71fa1c`): the council and the Architect review the merged delta before anything is signed or installed. NOTHING is signed or installed. This bundle is facts and the delta; it is not a verdict.

## What was merged

- `rodriveracom/zeomerger` PR 4, merged 2026-10-15T02:52:30Z by `rodriveracom`, merge commit `766937ceaac11eef9142acdf7d36c2fe15ffdae5` (read through the approved read route and in the fetched object); parents `b7b50d581b64792516eb87a65831ef2836f76606` (the installed base) and `ff3878fb3a8f97da53c269faebb9dee9bdbc988c` (the head the council approved at `ans_75cbd2d3b8ff4560` for 325d73fb and the fresh verdict for ff3878fb, message `msg-zeocouncil-zeocouncil-verdict-zeomerger4-ff3878fb`).
- **The merged tree equals ff3878fb exactly:** `git diff ff3878fb 766937ce` is empty (checked by zeo-ledger in a worktree of the fetched objects).
- The Architect's registered signature names `325d73fb`, not `ff3878fb` (receipt `apr1-1414997236-4-325d73fb`); the council's approval is separately at ff3878fb.

## The delta to review: 325d73fb..ff3878fb

One commit, 2 files, 7 added lines, tests only (`delta-325d73fb-ff3878fb.diff`, `delta-stat.txt`): an explicit `os.Chmod(dir, 0o755)` of the fixture publication directories in `cmd/zeomerger/observation_test.go` and `findings_test.go`, because `os.Mkdir` takes the umask and zeo-rt's native gate ran under umask 077 and failed four tests at 325d73fb. No production file changed. For the whole PR against the installed base see `full-pr4-stat-b7b50d58-766937ce.txt`.

## What was run on 766937ce (zeo-ledger, matormini, TMPDIR and GOCACHE on ZeoWork)

- `make verify` (gofmt check, `go vet ./...`, `go test -count=1 -race ./...`), in a clean detached worktree at 766937ce, twice, under umask 077: exit 0 both times (`make-verify-766937ce-run2.log`).
- Unsigned build with the 10-12 recipe, `CGO_ENABLED=0 go build -trimpath -o ... ./cmd/zeomerger`, TWICE: byte-identical, sha256 `5a6f609994c7549a063cd05738d0aca265f28bbd82b5b67d59015510b30d27eb` (`UNSIGNED-SHA256SUMS`). `go version -m` shows `vcs.revision=766937ce...`, `vcs.modified=false`, `-trimpath=true`, `CGO_ENABLED=0`, darwin/arm64, go1.27.0. `zeomerger help -json` was run once as a smoke check and nothing else was executed.
- The binary and its hash are staged at `/Volumes/ZeoWork/zeo-ledger/stage-out-zeomerger-766937ce-20261015/` (zeomerger, UNSIGNED-SHA256SUMS). That is a ZeoWork staging folder, not the signing area under `/Users/Shared`; moving it there is a later step with zeo-rt.

## Not claimed

zeo-rt's native pass at ff3878fb (message rt522) was read as a message only. No signing, no install, no observation directory, no config change, no production pass, no claim that the installed `b7b50d58` binary equals this source (zeo-rt's binding, not read by zeo-ledger).
