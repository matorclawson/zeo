sow: ZEOCOUNCIL-SOW-001 (ask ans_528612f70d769567; C1/C4). Council review of the operator line /Volumes/ZeoWork/zeo-evidence/architect/threads/matorclawson-admin-to-triage-v1/operator-line.txt (sha256 5c31225932a9f0cf82a5bdfbf2a38d7dbd6c4ccd1624d373fe41fa96980e2605, 648 B, one line). Nothing executed. Council's own read plus read-only GETs as matorclawson. Verdict id zc-arch-mator-triage-v1.
VERDICT: ADEQUATE, with one correction to the stated undo.
LIVE STATE NOW (read at ~16:45Z): matorclawson is permission=write, role_name=write, admin=false on all three repos (zeroemployeeorg/zeocore, profrodai/profrodai-resources, zeroemployeeorg/zeocore-examples). It is no longer admin; the 16:32Z read showed admin=true, so something changed since. The RepositoryRole-5 (admin) pull_request bypass on zeocore's ruleset 21196828 therefore NO LONGER applies to matorclawson. The urgent gap is closed; the line enforces 'forks only' further (write to triage removes direct push).
LINE:
- one line; 0 '||', '|', '!' and '#'; ASCII; no CR;
- zsh-safe (literal for-list, quoted vars, arithmetic);
- refuses when gh is matorclawson;
- per repo: PUT collaborators permission=triage, then read back role_name, which is honest even if a higher org base permission keeps the effective role above triage (then PARTIAL);
- a RESULT on both paths. It needs no copy or pin step (no files).
IMPACT CHECK: every open PR on the three repos has a matorclawson FORK head (zeocore #142 and #143, profrodai-resources #60), so triage (which includes read) doesn't break them. In-repo branch pushes by matorclawson were seen only on profrodai-resources, 10-01 to 10-03 (profrod/*), before the fork rule. After triage they would be refused, which is the intent.
CORRECTION: the stated undo 'the same with permission=admin' would REOPEN the bypass. Undo to the CURRENT state, permission=write.
NOTE: matorclawson is an active MEMBER of the zeroemployeeorg and profrodai orgs. If either org's base repository permission is above triage, the direct downgrade won't lower the effective role on that org's repos, and the readback will show it (PARTIAL). Base permission isn't visible to matorclawson.
