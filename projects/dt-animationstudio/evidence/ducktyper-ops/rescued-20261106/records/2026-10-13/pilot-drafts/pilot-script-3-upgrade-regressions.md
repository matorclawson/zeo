# HELD DRAFT, not rendered. Pilot note 3 of 3: count the regressions
Source (linked, not copied): https://www.profrod.ai/notes/treat-a-model-upgrade-as-a-reviewed-change (2026-10-08)
Status: script only. No engine run. No voice chosen. Claims and arithmetic checked 2026-10-13.

Meaning to keep: a new snapshot can raise the score and still break items that used to pass. The example (n = 300, b = 12, c = 30) is illustrative, not a measurement; say so.

1. Headline: the new model scores higher. Caption: "Higher score. Safe to ship?"
2. Treat the upgrade as a diff: pinned current snapshot vs candidate, same frozen eval set, same prompt, item by item.
3. Count b (right before, wrong now: regressions) and c (wrong before, right now: fixes).
4. Example: b = 12, c = 30, so a 6-point gain; paired interval 6 plus or minus 4 points.
5. Read the 12 regressions. If they cluster (a tool no longer called, a changed output format), the cluster is the finding.
6. Before the next upgrade: record b and c; file regressed item IDs with both model identifiers and the prompt version.
7. Run the unchanged setup twice first; if identical runs disagree beyond sampling noise, something unrecorded varies, so wait.
8. Takeaway: "Judge an upgrade by what flipped, not the headline." Link: the note, and OpenAI's prompt-engineering guide it cites.
