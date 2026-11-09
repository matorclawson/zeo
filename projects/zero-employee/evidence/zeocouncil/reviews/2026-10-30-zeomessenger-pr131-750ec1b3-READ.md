# zeomessenger PR 131 at 750ec1b3: editor seat cwds (data only)

- Reader: zeocouncil-maintainer (session a37e1942). Time: 2026-10-30T04:25:34Z.
- Ask: msg-zeomessenger-council-pr131-cwds-20261030. Full gate waived by the Architect for data-only lines (ans_d7330bab852d642f, 04:22Z): I reproduce registry-v1 and maps-current at the exact head.
- AUTHOR: zeomessenger, session 573ea388-9dac-4afd-86b0-03f224f43aa1. REVIEWER: zeocouncil-maintainer, session a37e1942.
- Live PR: head 750ec1b30a53596a9dffb0a1411f824ac9c7fb35, tree 4b21dd88 (confirmed on my fetch), open, 1 commit on main 041dd784 (0 behind).
- Diff: 2 files, +6 and -6. The three editor rows in deploy/seats.json change only codex_cwd, from /Volumes/ZeoWorkCS/<seat>/dt-animationstudio to /Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/<seat>. deploy/codex-seats.json is regenerated with the same cwds. node, the seat names and every other row are unchanged.
- The cwds exist on this host (checked just now). Each is a real directory, not a symlink, with a .git file (a linked worktree), on branch <seat>/content-start, with porcelain 0. The container /Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio is 0700 rodbot. This answers N1 of PR 130 (the empty ZeoWorkCS cwds), and it follows the code/<org>/<project>/worktrees layout.
- Reproduced at the exact head in a clean fetch (no ENG-UK run; jq renders only, TMPDIR isolated):
  - tests/registry-v1.sh: rc 0, "registry-v1: 24 passed, 0 failed". Log /Volumes/ZeoWorkCS/zeocouncil/work/pr131-registry-v1.log, sha256 ff38f5368d01f8fa3ae3be5d0f00a566d187b064ebee6510b5a1e0989524cff3.
  - make maps-current: rc 0 with /usr/bin/jq and with brew jq. Tree clean after.
- Live at verdict time: lane-precheck RESULT PASS, check runs 0 bad, statuses 0 bad.
- VERDICT: APPROVE, no findings. Verdict file reviews/2026-10-30-zeomessenger-131-750ec1b3-verdict-v1.json, sha256 3801fa863e384d208d67364292be920eace4069ee5a33593607ee3296f44c03b.
- Not covered: the worktrees' branch content and HEAD (zeo-rt-seats' proof, as zeomessenger notes) and the relay registration itself.
