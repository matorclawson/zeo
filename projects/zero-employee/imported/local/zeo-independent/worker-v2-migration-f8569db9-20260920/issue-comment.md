Migration gate failure reconciled. Trusted runtime receipt verifies request `08a3b701c79e92de6b80aa277ec89b9421d5b605a9d2573d48424344b577e7ee` **FAILED / exit1** at `ea0bb505`. Source bundle and complete executor log independently match receipt; log11495bytes SHA256 `5e5d34eb777f35a8013d9485a01ac236161014724999267bec47397326466c0e`. Controller exit0 meant a completed dispatch, not passing tests; receipt validation correctly stopped the script.

`internal/localci` (migration package) passed. The full gate failed at `internal/runtimecutover/transition_test.go:246`, `TestUncertainCandidateNeverAutoRestoresAndRecoveryOnlyForward`: `candidate reverted`. That test discarded the actual Apply error; the root cause remains **UNKNOWN**. No clock regression is established by this failure. Clock-before passed; the script stopped before clock-after.

New local commit `f8569db91b5a4549426119846e43c754b4f79751` strengthens that test to require the intended uncertain-after-bootstrap error and report the actual refusal, mutation state and durable journal status. It preserves all ownership/recovery assertions and changes no production code, guard or timeout. This is diagnostic correction, not a claimed root-cause fix. No host candidate tests were run.

[Download flat Markdown: verified failure receipt and full log, complete new diff/test, prior migration source, fresh operator scripts](https://github.com/rodriveracom/org-zeroemployeeorg/releases/download/issue-717-elders-review-20260919-v2/issue-717-worker-v2-migration-f8569db9.md)

Downloaded bytes verified: **721,392**, SHA256 `21a604395b29cb4b0c5acec4654fb7739500b806d664895d61847da9c3456473`.

Fresh isolated plan repeats the failing case20times with race detection, then runs full make verify. A repeated failure will retain the newly detailed diagnosis. This uses a new packet and dispatch claim; **do not rerun the consumed old packet**. Only completed failed request08a3b701 is eligible for archive-before-retirement if capacity is needed. No publication, worker activation, bootstrap installation, merge or revocation is included.

Operator command from localhost (installation remains operator-only):

```bash
ssh -t rodbot@mac-mini '
  export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
  packet=/Users/rodbot/.local/share/zeo-independent/worker-v2-migration-f8569db9-20260920
  /usr/bin/security unlock-keychain /Users/rodbot/Library/Keychains/login.keychain-db </dev/tty &&
  shasum -a 256 -c "$packet/prepared.sha256" &&
  /bin/bash "$packet/operator-qualify.sh"
'
```

Main is still `71f15edf` (`main.json:1` in packet). No migration PR/App qualification is claimed. Prior attemptAN2ik1, authentication failureUW5t4P and all receipt evidence remain retained.

```text
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145

git status --short
(no output)
```
