---
sow: rasa-episode-release-regression
project: ducktyper
n: 2
rev: b
schema_rev: 17
incarnation: 055218e9
resume_cost: 2
created: 2026-08-24
updated: 2026-08-24
supersedes: a
requested_by: "operator directive 2026-08-24"
status: BLOCKED
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-episode-release-regression-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-episode-release-regression-20260824
branch: stream/rasa-episode-release-regression-20260824
last_host: matormini-01
last_head_sow_repo: 66b6e65ec96b55e8ab048b26b703b05ac6220d9d
last_head_work_repo: c956fd8d
issue_first: true
abweichung: BLOCKED-EXTERNAL
standdown_cause: GATE-CLOSED
standdown_ground: "DuckTyper pre-push runs corpus lint; unrelated packages/run-contract/src/hudPilot.ts has strict error no-unnecessary-type-assertion and kernel.test.ts has two strict warnings, blocking publication of this branch."
next_three_acts:
  - "resolve or have owner resolve the unrelated run-contract lint gate without folding it into this release repair"
  - "push commits ed37875c and c956fd8d, open the narrow repair PR, and route it to Sparring"
  - "operator views the full MP4/contact sheet and confirms mouth cadence plus CTA hierarchy"
ledger:
  - claim: "episode004-mouth-and-cta-repair-rendered-for-operator-eyes"
    state: SHIPPED
    commit: ducktyper@c956fd8d
    check: "ffprobe /Users/rodbot/Documents/SA_Media/renders/episodes/004-skill-tool-boundaries/20260824114900/004-skill-tool-boundaries_9x16_social.mp4 -> 83.818667 seconds, 37923675 bytes; targeted tests 7/7, @sa/core/@sa/comic-episodes typecheck and lint:ci pass"
    gate: "renderer and focused code gates"
---

# SOW — Rasa Episode 004 repair · render evidence and gate handover

## Delivered evidence

DuckTyper commits `ed37875c` and `c956fd8d` repair the exact two mouth-dataflow failures: authored-only mode retains a resolver-selected mouth cel while still disabling generic life motion; a generic real `mouth-*` cel now falls back for a speaking gesture when no pose-specific mouth asset exists. The Prof Rod outro is explicitly `Follow for more` above `@profrodai`; the website, follow-text, and platform rows are empty.

Renderer evidence:

* MP4: `/Users/rodbot/Documents/SA_Media/renders/episodes/004-skill-tool-boundaries/20260824114900/004-skill-tool-boundaries_9x16_social.mp4`
* full-duration contact sheet: `/Users/rodbot/Documents/SA_Media/tmp/rasa-episode-release-regression-20260824/004-mouth-cta-contact-sheet.jpg`
* final CTA frame: `/Users/rodbot/Documents/SA_Media/tmp/rasa-episode-release-regression-20260824/004-outro-final-profrod.png`

The late CTA frame shows a contained chalk-board CTA, `Follow for more`, and `@profrodai`, with no URL or platform list. Mator/Prof Rod mouth state is mechanically proven by targeted resolver/policy tests. Quackster still has no genuine mouth-cel family in its registry, so it is intentionally not claimed as mouth-animated by this repair.

## External push gate

The code branch cannot be pushed/opened as a PR yet because its mandatory pre-push corpus lint reaches unrelated `packages/run-contract` failures. This stream must not bypass or repair that foreign scope. No generated IR/cache files are committed; they remain local render byproducts.
