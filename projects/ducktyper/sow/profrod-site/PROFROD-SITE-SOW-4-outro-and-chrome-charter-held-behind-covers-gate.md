---
sow: profrod-site
project: ducktyper
rev: d
n: 4
schema_rev: 17
created: 2026-08-18
supersedes:
status: HELD
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: TBD
work_worktree: TBD
last_host: rodbot
issue_first: true
requested_by: "operator, live in-session (2026-08-18): 'you also received instructions
  about the profrodai brand and that we need dedicated outro animations and chrome in our
  videos for profrodai.' Held behind RULING-291 s3's sequencing gate (covers land and get
  an operator eye-verdict first)."
genre: sow
---

# profrod-site SOW-4 — dedicated outro animations + chrome for profrodai (HELD)

## 0 — what this records

The operator has given a real, standing instruction: profrodai needs its own **dedicated
outro animations** and its own **chrome** (the recurring visual framing device — likely
analogous to `episodeCover`'s own chrome concept: category/episode-number treatment, wedge
or border device, recurring visual signature) in its videos, distinct from
sovereignagents/zeroemployeeorg's own outro and chrome. This is a real requirement, not
optional polish — profrodai's own visual universe (per earlier session work: "classroom
elements from the optimistic atomic era, 'our friend the atom'") is already established as
genuinely distinct from zeroemployeeorg's atoms-and-similar treatment; the video-surface
chrome/outro should match that distinction, not inherit sovereignagents' own.

**This SOW is filed to hold the requirement on the record — it does NOT dispatch build
work.** Per RULING-291 §3's sequencing hold (added 2026-08-18): profrodai outro/chrome is
named explicitly in that amendment as work of the same class as the covers work (real
brand-surface visual output the operator needs to see and judge) and held behind the same
gate — the covers format-grammar + wide-render-sweep work (RULING-295,
`Charter-covers-format-grammar-and-wide-render-sweep.md`, dispatched as stream
`covers-format-grammar-sweep-v1`) must land and receive a real operator eye-verdict first.

## 1 — why held, not dispatched now

Two real reasons, not just "the operator said sequence it":

1. **Shared surface risk.** Whatever chrome/outro system gets built for profrodai will very
   likely reuse or extend the same `@sa/covers`/slot-grammar mechanism the covers work is
   actively defining right now (RULING-295's own "one grammar, four dialects" framing — an
   outro is arguably a fifth dialect of the same underlying idea: fixed chrome/palette/type,
   varying content). Building profrodai's outro against a still-changing grammar risks
   double work or a redesign once the grammar settles.
2. **Repo-split timing.** Per the operator's own stated intent (elsewhere this session,
   RULING-090/RULING-291): profrodai's own brand descriptor and visual assets live in
   `profrod-site`'s own repo, not ducktyper's. If a dedicated profrodai outro/chrome is
   built before the 3-repo physical split lands, it either gets built in the wrong repo
   (ducktyper) and needs to migrate later, or gets built in `profrod-site` against a
   ducktyper engine surface that RULING-291's own concurrent-burndown work is still
   actively changing (`packages/brand-descriptor/src/schema.ts` touched twice today
   already by unrelated streams). Waiting until the split lands removes this risk entirely.

## 2 — what unblocks this

Per RULING-291 §3 / RULING-295 §3: the covers format-grammar + wide-render-sweep work gets
a real operator eye-verdict, AND (per the operator's own stated order) a subsequent full
episode re-render happens, AND the 3-repo split lands. Once profrodai has its own repo and
the covers grammar is settled, this SOW should be picked up, re-scoped against
whatever `@sa/covers` looks like at that point (an "outro" slot/format may fall directly out
of the same grammar rather than needing separate design work), and dispatched for real.

## 3 — what is NOT decided here

Whether the outro/chrome mechanism is a new `@sa/covers` format dialect, a wholly separate
system, or lives in `profrod-site`'s own repo entirely outside `@sa/covers` — real design
questions for whoever picks this up post-gate, not decided by this holding record. Whether
"chrome" here means the same thing RULING-294/295 mean by `chrome` (category/episode-number
device) or something outro-specific (an end-card, a subscribe prompt, a recurring sign-off
visual) — also not decided; the operator's own instruction used the word without further
specification, and that ambiguity should be resolved by asking, not assumed, when this SOW
is picked back up.

— ducktyper Master (AGENT, RULING-206), 2026-08-18
