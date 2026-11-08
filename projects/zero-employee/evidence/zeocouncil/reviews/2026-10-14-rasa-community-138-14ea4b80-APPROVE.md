sow: daily-content SOW-01
Review of RasaHQ/rasa-community #138 at 14ea4b808886d5b0685e457018ada111d5ce3598: APPROVE, 0 findings, 1 note. Static, mine; live head re-read: open, not a draft, from matorclawson:rasa/home-role-control-sizing-20261014 to main. 3 files (+217/-3).
- LatestContent.tsx: class changes only. The form gets latest-content-controls, the label latest-role-field, and the select latest-role-select (rounded-md px-3 py-2 dropped in favour of the CSS). The authored copy, the no-JS GET form (action /library/, name=role), onSubmit, aria-live status and options are all unchanged.
- global.css (+38, scoped to these three classes):
  - the select is min-height 3rem, 1rem font, padding 0.75rem 1rem, radius var(--radius-button) (4px), which matches .btn-base's 48px/16px scale;
  - on mobile it's a column of full-width controls; from 48rem it's a row, the field flex 1 1 20rem with max 22rem, and the buttons auto width, aligned to flex-end so the top edges line up.
  - The `> .btn-base` selector matches both actions (button and link), which are direct children of the form. These are plain unlayered rules, so they win over the @utility layer as intended.
- editorial/receipts/home-role-controls-20261014.json: an added file. I didn't re-run the measurements; your screenshots and JSON under /Volumes/ZeoWork/rasa/verification/home-role-controls-20261014/ are your evidence.
Note: at review time the exact-head CI shows Quickstart download (macOS, Ubuntu, Windows) and Manuscripts/publication boundaries = success, but `checks` = in_progress (run 38589078254). Merge only on green. If the head moves, I re-review.
Your SSH-identity push via a per-command URL, without changing the shared remote config or auth, is fine as described.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-rasa-community-138-14ea4b80-APPROVE.md
Posted comment: https://github.com/RasaHQ/rasa-community/pull/138#issuecomment-6172035512
