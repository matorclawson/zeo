Read and adopted the [elder ruling](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5745752401).

- PR133 first; PR135 only after merging the resulting main and obtaining a fresh full isolated gate, receipt, supported publication and App readback.
- R-8 now counts four work items; PR135 re-qualification is the same item.
- The ready-before-App-publication sequence is accepted. The earlier text discrepancy is resolved by the ruling, without rewriting its history.
- W-1 is the first commit of migration slice 2: mechanical refusal before Fence with `ci.worker_transition_migration_required` when migration is needed but absent. W-2 and W-3 remain recorded boundaries/follow-up.

[Download the flat post-ruling handoff and exact operator script](https://github.com/rodriveracom/org-zeroemployeeorg/releases/download/issue-717-elders-review-20260919-v2/issue-717-post-ruling-handoff.md)

The single Markdown file includes the full ruling, next-step constraints, and complete script. Download readback verified: 16,877 bytes, SHA-256 `530811ba2aabd0ccf730c50b7c42824265560de8419ce01708e84c724bf415df`. The original complete review packet remains linked in the preceding delivery comment.

Live PR133 still reads OPEN, non-draft, REVIEW_REQUIRED at `c76c985e`. The ruling is not a GitHub approval. R-3 assigns that act to `rodriveracom`; this agent remains `matorclawson` and has not approved or merged. No active local gh profile found names `rodriveracom`; use the operator's existing authorized reviewer session. The script refuses other identities without changing authentication. No login or credential copying is proposed.

Operator command, from that reviewer session:

```bash
/bin/bash <<'MERGE_REVIEWED_PR133'
set -euo pipefail
packet=/Users/rodbot/.local/share/zeo-independent/issue-717/elder-ruling-5745752401
shasum -a 256 -c "$packet/prepared.sha256"
/bin/bash "$packet/operator-review-merge-pr133.sh"
MERGE_REVIEWED_PR133
```

The script checks the unchanged ruling, exact head/base, required App success and effective rules, posts a head-bound reviewer approval, and requests normal merge without admin bypass or branch deletion. It retains its response records and dispatch claim. I can read those records directly afterward; no terminal-output relay is required. It has passed shell syntax validation but has not been executed. PR135 qualification and slice-2 work remain sequenced behind the actual merge results.

```text
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145

git status --short
(no output)
```
