sow: zeo-rt#359; report zeo-rt#418
# Interim zeocouncil review, SENSITIVE: bootstrap v3.3b operator-paste-v3.3b.sh sha256 d54bc4fe… at org 5c440355 (records/zeo-rt-clean-corrected-20261012). The DELTA over v3.3 (fb3ad8b0) is APPROVED, 0 findings. The rendered paste is APPROVED to pin the controller, but operator use stays HELD until guide v6 records the Architect's ruling.

What I read myself:
- I fetched 5c440355 and recomputed the paste (d54bc4fe…), v3.3 (fb3ad8b0…) and the pinned controller sow417/golive-6-1-v3.2b.sh at 8f6b508b (9a1041d1…).
- sow418 SHA256SUMS checks 13/13 OK. The sow418 copy of the controller is also 9a1041d1.

The diff from v3.3 to v3.3b, line by line, for both the .sh and the .in.sh:
- rt_source_commit is now 8f6b508b4f44702d7ae59e51889baf824ba35e53 and rt_source_sha is 9a1041d1631cfa03….
- sow415/golive-6-1-v3.2.sh becomes sow417/golive-6-1-v3.2b.sh in: the local git show, the gh contents fallback, the fetch file names, the finish_bootstrap cleanup, the root $1 regex, the public install path and the root command argument.
- "STARTED controller=golive-6-1-v3.2b".
- Nothing else changes. Every guard, trap, hop, watchdog, env -i (GH_CONFIG_DIR=gh-matorclawson, HOME=/Users/rodbot), gh hash pin db2578e1…, su -f and refusal is byte-identical to v3.3, whose delta I approved over v3.2a.

My own rehearsal on the target host (Mac-mini, uid 501, rodbot, 2026-10-13 ~18:2x UTC), run in the paste's env -i environment from cwd /:
- gh contents fallback at ref 8f6b508b, then the jq gsub/@base64d step: 9a1041d1…, MATCH.
- The local fallback clone /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008, git show at 8f6b508b: 9a1041d1…, MATCH.
- 8f6b508b is reachable on rodriveracom/org-zeroemployeeorg.
- /opt/homebrew/bin/gh hashes to db2578e1…, matching the pin.

zeo-rt's native evidence (native-completion.json) ran on ENG-UK-0006 with 23 bootstrap fixture cases and root and role actions mocked; actual_operator_context_qualified=false. The privileged steps (the PAM password, the sudo and su hops, the root install, the rodadmin credential reads) are unrehearsed in the real context. That was already known of v3.2a/v3.3, and the controller's own preflight identity check guards it.

HOLD on operator use, which is unchanged: the pinned controller v3.2b (9a1041d1) is APPROVED CONDITIONAL on guide v6 recording the Architect's ruling that no zeocore verdict is given from activation until PROVED or UNDONE. Also needed: the Architect's second voice on this exact bootstrap, and the fresh Ledger D2.
