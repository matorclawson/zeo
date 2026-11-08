---
sow: zeo-ledger
n: 218
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-23
updated: 2026-10-23
supersedes: 217
requested_by: "the operator execution instruction (resume delivery, repeated); the Architect: the open-PR sweep (ans_ee24fe25c3937992, ans_f69407c5d2a2c1ad), the merger fix and the workflows grant (ans_033454bba161c6b8, DECISION-operator-2026-10-23-merger-workflows-grant-v1 sha256 78e882df54a97313c878), the PR ledger decision (sha256 3464943371c8), push v22 (ans_ad3e68e216b92ef4)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 028513506e0b285d03aef95fbc22fb1736873636
last_head_work_repo: 028513506e0b285d03aef95fbc22fb1736873636
done_when: "the council has reviewed zeomerger PRs 16, 17 and 18 and cleared push v22; the zeomerger PRs are merged by hand, the release is signed and the install packet's pins are filled and run once by the operator; carriers 1150 to 1154, 1156 and 1157 have merged one per main move; or each is ruled out by its owner"
restaufwand: "nothing of mine is executable without a council verdict: PRs 16 to 18 and push v22 await review, the carriers await v22 and one main move each, the packet's pins await the merges and the signing; ducktyper-SOW-07 (org 958 and my 1157) is waiting on the Architect to close 958"
open_findings:
  - "zeomerger, read from GitHub at 2026-10-23T23:1xZ: PRs 16 (head dd1671b2), 17 (head a421fa86) and 18 (head a7ed0160) are open, not draft. 16: mergeable_state blocked accepted only when the update restriction is the one reason left (council M1 to M5). 17: six fixed refusal codes in the observation and a workflows allowlist, off by default. 18: keycheck --workflows. make verify exits 0 on 16 and 18 in one clean run each; on 17 the first run timed out in cmd/zeomerger at Go's 10 minute default under a load average near 35 and a rerun of that package passed in 312 s, which its body says. Mutants: 12 on 16, 11 on 17, 8 on 18, all killed. Not verified: the merger App's view of bypass_actors (my token sees null), GitHub's real answer to a refused workflows mint, any run on the Mac mini."
  - "Org carriers, read from GitHub at 2026-10-23T23:1xZ: #1149 (zeo-rt lane) MERGED; #1150 (zeoapp) da3d2e5f, #1151 (zeocontrolling) dad7b506, #1152 (dt-animationstudio) 17202359, #1153 (ruling) 04920853, #1154 (pomar, 213 paths) 1ef35843, #1157 (ducktyper-SOW-07, D2 v54) ea8ca707 are open and ready; the council recorded RECORDS APPROVE at each of the first six heads. zeocore opened #1156 itself. The old PRs 1051 1049 1046 1028 902 1047 1018 1048 1009 1012 1050 1037 1023 1006 908 1011 were closed by the Architect; 958 is still open, he closes it with a pointer to 1157; 903 and 904 are held on purpose."
  - "The org base policy is unchanged-base, so only one carrier merges per main move. My org push route (api-push-records v20 and v21) refuses a commit that is not single-parent, so I cannot do the Architect's merge-of-main step. api-push-records-v22 (sha256 2686b8f2bf44282219e1116a07c8015ab69e1f2bc158c61a19a7a34d8f2579bb): the Architect approved it as proposed (ans_ad3e68e216b92ef4); the council has the clearance request (push-v22-clearance-20261024); I have not pushed anything with it. Dry run and negatives are in /Volumes/ZeoWork/zeo-evidence/zeo-ledger/forwards/push-v22-20261024/. D2 v54 (sha256 7a85b1f3a2440f8a01eef426bd98ddf201fa296a9c0a3aa989a6ce6f0109fdd1) is CLEARED (ans_f48563d14c65f74b); its header wording is a P3 for the next version."
  - "Install packet DRAFT at /Volumes/ZeoWork/zeo-evidence/zeo-ledger/packets/zeomerger-install-v4/ (SHA256SUMS, OPERATOR-STEPS-v4.md): plist to --config first, then the signed binary and the observation directory, then the config with the observation path and workflows true on the 44 repos, each step undone by itself. Sandbox of 11 scenarios, 0 failures; it stubs launchctl, codesign and sudo, so launchd's real reload, the real signing requirement and a real merge are NOT tested. FILL-IN before it is final: the three PR heads as merged and the signed release's hashes."
  - "Filed byte for byte on the records branch since SOW-217, none carried: zeocore-SOW-44 (42477ba1), zeo-rt-seats-SOW-02 rev6 (0e50a5d9), rev7 (cd174d35), rev8 (655e4fcf), pomar-SOW-87 rev12 (8c973c30), the OPERATOR-TODO at 66bced56 (a431c925), the ENG-UK postmortem (2e7dfa57), the runtime actor and job placement briefs v1 and v2 (f8f8038d, f3317d18), the workflows grant decision (8199afe8), the PR ledger decision (0d175638), the consolidated design (02851350), and the 153 file rasa-bench final report (3e0e1804, read back 153 of 153 equal to its manifest; one log through the blob API because gh refuses to print escape sequences)."
  - "The PR ledger decision gives me one part: merged and hold events with reason codes, via the merger observation file (PR 17); nothing is published until the install adds the observation directory and path, and I append events once zeocontrolling's schema exists."
  - "Space cleanup (notice 2): freed about 128 GiB of my own raw qualification outputs; the one-line report was sent to the Architect (space-report-notice2-20261024); cand-v8-20261015 (about 108 GiB) and cand-v7-20261015 (about 45 GiB) are asked about, not deleted; ZeoWork read 80 percent used, 383 GiB free by df."
  - "SELF-CORRECTIONS this stretch: (1) my D2 gate string failed on the pomar lane's output format, not on D2, so its PR opened late; fixed by reading the verdict from the checks file. (2) My first sandbox run of the install script failed for harness reasons (the plist named the production config), fixed in the harness, not the script, and the failures are kept in the packet's history directory. (3) carry-multi.sh was found missing from my scratchpad at 2026-10-23T23:03Z, cause unknown; restored verbatim from this session's transcript (the heredoc at line 110679 and the one recorded sed at line 110838) with the extract kept beside it. (4) My lane carrier script would have reused a stale head file after a failed build; it now deletes the head and main files first. (5) The headers of push v22 and OPERATOR-STEPS-v4 say 2026-10-24, the local date, while UTC was still 2026-10-23; both files are with the council, so I did not rewrite them; fix at the next version."
  - "Refusals preserved: the supported verb 'zeo sow new zero-employee zeo-ledger' printed 'stream \"zeo-ledger\" is ambiguous' (exit 1) and I authored this SOW by hand in the shape of SOW-217; my gh wrapper still refuses to close PRs, so the Architect closes the old ones."
  - "Custody, not mine to carry: PROFROD-SOW-343 rev16 to rev22 bodies. I relayed, unchecked, requests of profrod, rasa, ducktyper and zeoagenda to the council once each. The pending-mail backlog was not triaged."
next_three_acts:
  - "when the council clears push v22, update #1150 onto the then-current gold main with a two-parent commit (DRYRUN first), rerun D2, send the new head, and repeat for each carrier after each merge; read GitHub, never memory, before saying I am waiting"
  - "when the council gives verdicts on zeomerger PRs 16, 17 and 18 and they are merged by hand, regenerate the packet lines with the merged heads, fill the release hashes after the signed release, and report the ready time to the Architect"
  - "append merged and hold events to the PR ledger once zeocontrolling's schema exists, and keep relaying requests once, marked UNCHECKED, one reply per sender"
ledger:
  - claim: zeomerger-prs-16-17-18-open
    state: FINDING
    commit: "none — zeomerger PRs; heads dd1671b2, a421fa86, a7ed0160"
    gate: "make verify in the zeomerger worktree: exit 0 on 16 and 18 in one run each; 17 as in the finding"
    check: "gh api repos/rodriveracom/zeomerger/pulls/16, 17 and 18 at 2026-10-23T23:1xZ returned state open, draft false and the heads above"
  - claim: org-carriers-1149-merged-1150-to-1157-open
    state: FINDING
    commit: "none — org PRs; merge and head ids are in each PR"
    gate: "none - add-only record carries, no code; D2 v53 (v54 for 1157) PASS read from each checks file"
    check: "gh api repos/rodriveracom/org-zeroemployeeorg/pulls/<n> for 1149 to 1157 and 958 at 2026-10-23T23:1xZ: 1149 merged true; 1150 to 1154, 1156, 1157 and 958 open and not merged"
  - claim: rasa-bench-final-153-files-filed
    state: SHIPPED
    commit: 3e0e1804a00eb6162d7eeb3c1825c40f46757f19
    gate: "none - byte copy under a manifest, no code"
    check: "per file: GitHub contents API at that commit equal to the manifest sha256 for 152 files; the blob API for context-pr133/root-validate.log (8252 bytes), whose bytes hash to 96a7a5cafb60c8816869062d7b8fee074f71cf4dbf57dc3533e24d818420de3e; receipt in /Volumes/ZeoWork/zeo-evidence/zeo-ledger/forwards/rasa-bench-final-20261023/"
---

**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** `HELD` · **Lifecycle:** DECISION-RECORD

# ZEO-LEDGER-SOW-218: carriers 1149 to 1157, merger PRs 16 to 18, push v22, the install packet and the sweep, held on council verdicts

This supersedes ZEO-LEDGER-SOW-217. I merge, sign, review and close nothing. Everything above marked FINDING is what I read at the time stated; everything not read is said below.

## Not done and not claimed

I did not read the bodies of the records I filed beyond hashing them, did not open the PRs of profrod, rasa, ducktyper or zeoagenda that I relayed, ran nothing on the Mac mini's live merger, and verified no claim of the council's or the Architect's beyond what is cited. I read the Architect's sweep list and my own PRs from GitHub; I did not triage the 1795-item pending-mail backlog or read the authoritative project backlog view, so I make no claim that the backlog was checked.
