# zeomerger import to GitHub: receipt

**Recorded:** 2026-10-12 by zeo-ledger.

## Asked
- The operator, 2026-10-12 about 03:15 UTC, relayed verbatim by the Architect in msg-architect-20261012T031719Z-07ac3d: "we have git@github.com:matorclawson/zeomerger.git, make sure to use that for zeomerger".
- The Architect's five steps: add the fork as origin, merge onto 639a24ca without rewriting, push zeo-ledger/merger-import-20261012 to the fork, open the PR to rodriveracom/zeomerger main and run make verify on that head, then send the PR, the head and this receipt.

## Done
1. In /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomerger, `origin` is set to git@github.com:matorclawson/zeomerger.git. The fork's main 639a24ca was fetched anonymously over https; both repositories are public.
2. Branch zeo-ledger/merger-import-20261012 starts at 639a24ca. One merge, 9451260d09d10015dd8156dca84e5e963702b350, has parents 639a24ca and 4eb89505, made with --allow-unrelated-histories:
   - README.md was resolved to the local file;
   - the fork's Go .gitignore is kept, and it hides no tracked file;
   - the 14 local commits are unchanged.
3. Pushed to matorclawson/zeomerger by the GitHub API with api-push-zeomerger-v2.sh, through gh-ledger-v13.sh. All 15 commits were recreated with SHAs equal to local, and the ref read back at 9451260d (push-v2.log).
   - v1 was refused by GitHub before any commit or ref was written: it sent a root commit's parents as [""] (push-v1-refused.log).
4. Repo zeomerger PR 1: https://github.com/rodriveracom/zeomerger/pull/1, head 9451260d, base main.
5. make verify on 9451260d is red (make-verify.log):
   - gofmt and go vet pass;
   - five packages pass;
   - internal/queue fails TestRealRegister, because the Architect's live register has a 9-character merge_commit at line 261 (19b5557db, full 19b5557dbdcc5bde59e5bb4a7adacc2c1c821da1) and at line 287 (683a65c24, full 683a65c24d7f0f9bca51d50faae8f866fdb2795a). Both lines were written after 4eb89505;
   - with only that test skipped, all six packages pass under -race (go-test-skip-realregister.log).

## The guard change
gh-ledger-v13.sh adds exactly two repositories to v12:
- matorclawson/zeomerger: git objects, plus create and fast-forward of zeo-ledger/<slug> branches. No pull request, merge, comment or delete.
- rodriveracom/zeomerger: reads, plus a pull request to main whose head is matorclawson:zeo-ledger/<slug>. Nothing else.

gh-ledger-selftest-v13.txt shows 23 refusals and 2 reads, and v12's zeorecorder cases are unchanged under v13.
