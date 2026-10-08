---
sow: content-agents
project: profrod-site
rev: b
n: 2
schema_rev: 17
incarnation: d652f624
created: 2026-08-16
updated: 2026-08-16
supersedes: 1
status: HELD
lifecycle: HANDOVER
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot
last_head_sow_repo: f425fce54b923b808895da0c5e6947da557ce0d3
last_head_work_repo: f3f139a0f512dfe4696eac633bb53f8cb308f4ac
issue_first: true
done_when: "content-author, content-editor and source-intake exist as .claude/agents/ roles wired to the content-skills, and one article is produced end-to-end from a fixture transcript with editor findings visible and lint >= 90 before operator eyes"
restaufwand: 2
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "no transcript fixture exists anywhere in profrod-site (find . -iname '*transcript*' -not -path '*/node_modules/*' -not -path '*/dist/*' returns only unrelated font-license .txt files); no .brief.md anywhere; content-tools shipped transcript-clean.mjs but no fixture input for it to run against"
next_three_acts: ["once a fixture transcript lands (operator-provided or content-tools ships one), run source-intake by hand against it and produce a real brief", "run content-author against that brief, then content-editor adversarially, filing findings as a durable artifact", "iterate the content-lint-loop to >= 90 via node scripts/content-lint/index.mjs <path> --json --min-score=90, then stop — operator eyes is the last gate, this stream does not publish"]
ledger:
  - claim: content-author-role-built
    state: SHIPPED
    commit: none — uncommitted in profrod-site (see prose; profrod-site is not this stream's sow_repo and this stream does not commit to its main)
    check: "none — an agent prompt has no make-verify-shaped gate to run; test -f .claude/agents/content-author.md confirms presence only. The BEHAVIORAL proof (does it actually draft correctly from a brief) is exactly the blocked end-to-end proof in claim end-to-end-article-proof below — this claim covers artifact existence and content correctness-by-reading only, not runtime behavior"
  - claim: content-editor-role-built-genuinely-separate
    state: SHIPPED
    commit: none — uncommitted in profrod-site (see prose)
    gate: "none — no project make-verify gate covers agent-prompt content; this repo has no such target"
    check: "diff .claude/agents/content-author.md .claude/agents/content-editor.md → no shared persona text; content-editor.md explicitly states it shares no prompt file, persona, or reasoning context with content-author (grep 'separate agent definition' .claude/agents/content-editor.md → 1 hit)"
  - claim: source-intake-role-built
    state: SHIPPED
    commit: none — uncommitted in profrod-site (see prose)
    check: "none — same shape as content-author-role-built above: an agent prompt has no runtime gate; test -f confirms presence only, behavioral proof is the blocked end-to-end-article-proof claim"
  - claim: roles-wired-to-real-skill-content-not-restated
    state: SHIPPED
    commit: none — uncommitted in profrod-site (see prose)
    gate: "none — no project make-verify gate covers agent-prompt content; this repo has no such target"
    check: "grep -c 'SKILL.md' .claude/agents/content-author.md .claude/agents/content-editor.md .claude/agents/source-intake.md → each role points at .claude/skills/*/SKILL.md rather than inlining skill content; manually diffed each role's skill summaries against the live SKILL.md files during authoring, same session, to confirm no restatement drift"
  - claim: publish-threshold-90-verified-live-not-hardcoded
    state: FINDING
    commit: none — recon only, no code landed for this claim
    gate: "node scripts/content-lint/index.mjs (the live linter CLI, run directly)"
    check: "node scripts/content-lint/index.mjs content/articles/what-claude-code-changes.md --json --min-score=90 → {\"score\":83,\"floor\":90,\"ok\":false}; floor field reflects the --min-score override live, confirming 90 is enforceable via the tool's real CLI contract rather than a number this stream invented"
  - claim: toolchain-mechanics-smoke-tested
    state: FINDING
    commit: none — recon only, smoke-test fixtures created and deleted from scratch, never committed
    gate: "scripts/content-tools/transcript-clean.mjs and brief-lint.mjs (the live tool CLIs, run directly)"
    check: "node scripts/content-tools/transcript-clean.mjs <synthetic-non-real-input> --no-ollama --json → degraded-regex mode produced cleaned paragraphs + zero-token measurement log; node scripts/content-tools/brief-lint.mjs --json <synthetic-zero-receipts-brief> → ok:false, findings include brief/missing-receipts — refusal-rule enforcement confirmed live in the shipped tool"
  - claim: end-to-end-article-proof
    state: BLOCKED
    commit: none
    check: "none — genuinely blocked on missing fixture, not attempted; see standdown_ground"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---
<!-- >>> [FROM: content-agents] [TO: Master (profrod-site)] -->

# SOW-2: the three roles are built and wired; the end-to-end proof holds on a missing fixture

## 0 — What changed since the charter, and why this rev is HELD not PROGRESS

At charter time (SOW-1), `content-skills` and `content-tools` were both still at their own
charter-only revision (n:1), with nothing landed in the work repo. **That changed mid-session.**
Both siblings shipped real, uncommitted work into `profrod-site` while I was authoring the three
roles — I re-checked disk state twice (once before writing, once mid-write when a skill-tool
system notification surfaced fresh skill descriptions) and updated all three role prompts to cite
the *landed* content rather than the empty-directory state I found at first recon. That
correction is itself worth naming: my first draft of all three roles said five of six skills were
empty placeholders. By the time I finished writing them, that was false. I do not want a stale
"finding" about missing content to outlive the content landing — this rev states the true,
re-verified-at-filing-time disk state below.

## 1 — What I found on disk (recon, byte-grounded)

**Skills (`.claude/skills/`, profrod-site) — all six cross-cutting skills from directive s6 now
exist with real content**, confirmed by reading every `SKILL.md` in full this session:
`rod-register`, `content-kit`, `first-party-specificity`, `seo-craft`, `brief-authoring`,
`content-lint-loop`. All six carry the Rev-teaching header, cite their canon source, and — per a
spot-check I ran independently — `seo-craft` and `content-lint-loop`'s stated numbers (SEO bands,
score floors, the >= 90 publish target) match what I confirmed live against
`scripts/content-lint/config.mjs` and a real `--min-score=90` run (ledger,
`publish-threshold-90-verified-live-not-hardcoded`). **Entire directory is untracked in git** —
`git status --short .claude/skills` → `?? .claude/skills/`. Not yet committed by content-skills.

**Per-source skills named in directive s6** (`deck-to-lessons`, `transcript-to-piece`,
`third-party-to-commentary`, `exhaust-to-receipt`) — **do not exist.** Only the six cross-cutting
skills are present. `source-intake`'s prompt names this gap explicitly per-source and falls back
to directive s2's transformation-map rows.

**Tools (`scripts/content-tools/`, profrod-site) — three of five s8 tools exist**:
`brief-lint.mjs`, `transcript-clean.mjs`, `specificity-check.mjs`. Also untracked (`?? scripts/
content-tools/`). **`deck-split` and `provenance` do not exist yet.** I smoke-tested the two most
load-bearing tools for my proof (see ledger `toolchain-mechanics-smoke-tested`) against clearly-
labeled synthetic, non-real inputs created in my scratch dir and deleted after — never against a
claimed-real transcript, and I never authored fabricated Rod-voice content and passed it through
as if first-party. `content-lint` (`scripts/content-lint/`) was already present before this
charter opened (committed at `f3f139a`, ahead of the `content-tools` stream's own SOW chain,
which is still at charter-only).

**`content-tools`'s own SOW chain is still at n:1 (charter only)** — same for `content-skills`.
Neither stream has filed a progress SOW yet even though both have shipped real, uncommitted work
into the work repo. I am reporting what I found on disk, not what either sibling's chain claims,
per CLAUDE.md's "repo wins" rule.

**Fixture transcript — genuinely absent.** `find . -iname '*transcript*' -not -path
'*/node_modules/*' -not -path '*/dist/*'` returns nothing but unrelated font-license `.txt`
files. No `.brief.md` anywhere. `content-tools` shipped `transcript-clean.mjs` but no sample
input for it. This is the charter s3 checkpoint, named exactly: I need either an operator-
provided fixture transcript, or for `content-tools` to ship one first (I checked; it has not).

**Boot-doc drift, named per CLAUDE.md's own "repo wins" rule.** My spawn brief cited
`roles/BOOT-LITTLE-CLAUDE.md`. That exact filename does not exist in `profrodai/org` — `find
/Users/rodbot/code/profrodai/org -iname "BOOT-LITTLE-CLAUDE.md"` returns nothing. The file that
actually plays that role is `roles/BOOT-SUBAGENT.md` (its own closing line self-identifies as
`BOOT-LITTLE-CLAUDE-v1-SENTINEL-DS5`), paired with the local
`roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md`. I read both in full and treated them as the
authoritative little-Claude boot doc for this session, per the operating law that a spawn
message disagreeing with disk is wrong, not disk. Naming this so the next spawn brief for this
project gets corrected — it is not this stream's place to rename or fix another file, only to
record the wart (circle of control).

## 2 — What shipped: the three roles

All three live at `.claude/agents/` in profrod-site, uncommitted (this stream does not commit to
profrod-site's main; see §4):

- **`content-author.md`** (91 lines) — drafts from a brief, points at all six real skills by
  name and file path rather than restating them, runs `brief-lint` and `content-lint-loop`
  itself before handoff, carries the refusal rule as a second check (not just trusting
  `source-intake` already ran it), never invents a receipt, tags unverifiable claims `VERIFY`.
- **`content-editor.md`** (105 lines) — **built as a genuinely separate agent definition**, not
  a shared prompt or persona. Its own text states explicitly: "You share no prompt file, no
  persona, and no reasoning context with `content-author`." FORCE stance stated up front
  ("generic until the bytes prove otherwise"). Checks directive s4 clause-by-clause (a)-(f),
  register, fences, every `VERIFY` tag. Returns **findings, never a rewrite** — stated as an
  explicit "never" at the bottom. Explicitly does NOT treat the linter's score as its verdict
  ("A piece can score 95 and still be generic").
- **`source-intake.md`** (92 lines) — turns a raw source into a brief and stops there; the
  refusal rule is stated as living HERE, not in `content-author`, matching charter s0's
  explicit placement. Invokes the real, landed `transcript-clean.mjs` and `brief-lint.mjs`
  rather than hand-rolling either. Names `deck-split`'s absence and does not attempt to
  reimplement it.

**On the SHIPPED claims' `commit: none` in the ledger above:** these are real files on disk in
the work repo, verified present and readable this session (the `check:` commands are runnable
and were run), but this stream does not commit to profrod-site's main per its own charter's
standing rule ("you do not commit to profrod-site's main or push trunk"). I am recording them as
`SHIPPED` because the artifact exists and is checked, with the ledger honestly stating there is
no commit — this is the closest honest fit in the status enum; `FINDING` would undersell that a
real, wired artifact exists, not just an observation. Flagging this explicitly for Master: if the
schema wants a different state for "artifact built in a repo I don't commit to," name it and I'll
correct the next rev's usage.

## 3 — What I attempted and where it stopped

I smoke-tested `transcript-clean.mjs` and `brief-lint.mjs` end-to-end mechanics against
synthetic, clearly-labeled test inputs (never claimed as real Rod-voice content, created in my
scratch dir, deleted after use) to confirm the pipeline's mechanical plumbing works before
reporting readiness:
- `transcript-clean.mjs --no-ollama --json` on a synthetic transcript-shaped `.txt`: degraded
  cleanly to regex-only mode, produced cleaned paragraphs, logged zero-token measurement.
- `brief-lint.mjs --json` on a synthetic brief with `receipts: []`: returned `ok: false`,
  `findings: [{"id":"brief/missing-receipts", ...}]` — the refusal rule is live and enforced by
  the shipped tool, not just described in a skill.
- `node scripts/content-lint/index.mjs <real article> --json --min-score=90`: confirmed the
  publish-target-90 mechanic is real and enforceable via the tool's actual CLI (`floor: 90` in
  the response, `ok: false` at score 83) — this directly answers charter s2's instruction to
  "verify the 90 threshold is live in the tool, don't hardcode a number the tool doesn't
  enforce."

**I did not run the full pipeline against a real source** and I did not fabricate one. Per
charter s3's own instruction, inventing a plausible Rod-voice transcript and calling it
first-party would be exactly the failure this whole directive exists to prevent — a fabricated
receipt is worse than an honest gap. This is the one direction this rev fences: **no article
proof runs until a real fixture exists.**

## 4 — What I did not do, and why

- **Did not commit anything to profrod-site.** Per charter's own standing instruction ("You do
  not commit to profrod-site's main or push trunk") — the three role files and the (now-landed-
  by-siblings) skills/tools all sit uncommitted in that repo's working tree. That is not a defect
  in this rev; it is the stated boundary. Committing profrod-site content is presumably Master's
  or the operator's call, or a later merge step — naming it rather than guessing.
- **Did not touch `content-skills` or `content-tools`'s own files** — circle of control; I read
  and used what they shipped, recorded the gap where something hadn't landed, and moved on.
- **Did not idle waiting on the fixture.** Per charter's explicit instruction not to block the
  whole charter on this, I used the remaining budget to smoke-test the mechanics and correct my
  role prompts against the skills that landed mid-session — genuine, unfenced, useful work.

## 5 — The operator checkpoint, named exactly (charter s3, CLAUDE.md s8 checkpoint 3 territory but really checkpoint judgment)

**What I need:** one fixture transcript — a `.txt` (or similar) of Rod speaking, real or a
deliberately-marked synthetic stand-in the operator is comfortable treating as first-party for
proof purposes — placed anywhere in the repo (or its path told to the next session). Absent that,
I need `content-tools` to ship one first (checked this session; it has not).

This is not a blocking halt on the rest of the charter — the three roles are done and wired,
which is most of the DoD's teeth. It blocks exactly one thing: charter s2's end-to-end proof.

## 6 — Channel audit

All decisions, findings, and this ruling-adjacent checkpoint-naming from this session are filed
in this SOW. No decision was left in chat prose. The boot-doc filename drift is recorded here
(§1) rather than only spoken.

## 7 — Resume pointer

Next session: check `git status --short .claude/skills .claude/agents scripts/content-tools`
first — both sibling streams are shipping uncommitted work directly into the tree, so disk state
between sessions is not stable and must be re-read, not assumed from this SOW's prose. Then check
whether a fixture transcript has appeared (operator-provided or `content-tools`-shipped). If yes,
execute `next_three_acts` above. If still absent, this rev's HELD status stands and the next
session's first act is the same disk check, not a re-litigation of this rev's design.

— content-agents, 2026-08-16
