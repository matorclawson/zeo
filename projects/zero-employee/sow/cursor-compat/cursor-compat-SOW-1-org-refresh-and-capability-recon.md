---
sow: cursor-compat
project: zero-employee
rev: a
n: 1
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: none
requested_by: "CURSOR-COMPAT-CHARTER-01"
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 9b1a04d2f2ce8f1c42458cf96e5d9f5a132fc7e6
last_head_work_repo: 9b1a04d2f2ce8f1c42458cf96e5d9f5a132fc7e6
done_when: "org's own .cursor/rules/000-governance.mdc byte-matches
  zero-employee@a9db4ab0's scaffold_templates/000-governance.mdc, confirmed by diff
  exit 0; the refresh survives a second zeo bridges . --cursor run with zero further
  diff"
restaufwand: 1
ledger:
  - claim: org-governance-mdc-refreshed-to-current-template
    state: SHIPPED
    commit: same-repo (uncommitted at filing — local verification only per charter §6;
      Master lands)
    check: "cd /Users/rodbot/code/zeroemployeeorg/org && zeo bridges . --cursor && diff
      .cursor/rules/000-governance.mdc
      /Users/rodbot/code/zeroemployeeorg/zero-employee/src/zero_employee/scaffold_templates/000-governance.mdc
      -> exit 0 (byte-identical), run twice -> zero further diff (idempotent)"
  - claim: cursor-shell-capability-question-answered
    state: FINDING
    commit: same-repo (this SOW's own filing commit)
    check: "none — a documentation-research finding, not a runnable assertion; see
      §2 below with cited sources"
  - claim: repo-scope-surveyed-org-wide
    state: FINDING
    commit: same-repo (this SOW's own filing commit)
    check: "find /Users/rodbot/code/zeroemployeeorg -maxdepth 3 -name .cursor -type d;
      find /Users/rodbot/code/profrodai -maxdepth 3 -name .cursor -type d -> only
      org and ducktyper had .cursor at all, org-wide, across 15 real git repos surveyed"
---
# SOW — cursor-compat · Rev a (SOW-1) — org's own bridge refreshed; capability recon; scope confirmed; two findings escalated, not fixed

> Genesis SOW for this stream. Covers everything EXCEPT the `ducktyper` install, which is
> a separate work_repo and therefore its own SOW (`cursor-compat-SOW-2`) per CLAUDE.md §15's
> hard rule (one work_repo per SOW). `zero-employee` is touched only incidentally (recon reads
> + one accidental mutation immediately reverted, see §D) — it carries no lasting ledger claim
> here because the charter's `done_when` for it could not be met (see §E, BLOCKED).

## A — §2's open question, answered: does Cursor actually run shell commands like Claude Code?

**Yes, with a real difference in default posture.** Cross-checked against Cursor's own docs
(`cursor.com/docs/agent/overview`, `cursor.com/docs/rules`) plus corroborating independent
sources (a WebSearch pass across `cursor.com/help/ai-features/agent` and others):

- Cursor's Agent has a dedicated "Run shell commands" tool: "Execute terminal commands and
  monitor output" — this is real, general shell execution, not a restricted read-only
  suggestion mode. It uses the first available terminal profile by default.
- **The default posture differs from Claude Code's bypassPermissions-by-default stream seat**:
  Cursor's own docs/help content describes the agent as asking before running shell commands
  by default, with three configurable modes — Run in Sandbox / Ask Every Time / Run
  Everything (the old "Yolo mode," now called Auto-run, with a natural-language allowlist).
  An enterprise "Auto-review" mode applies to Shell/MCP/Fetch calls with fewer prompts.
  This means a Cursor session following `000-governance.mdc`'s `zeo orient --json` /
  `make verify` instructions CAN execute them — but unless the user has configured
  auto-run, each command may need a manual approval click, which is a materially different
  interaction shape than this stream's own always-on shell access.
- **Confidence: MEDIUM-HIGH, not full-certainty.** I do not have a live Cursor install to
  drive empirically in this environment (per the charter's own fallback clause). The
  `docs.cursor.com/agent` canonical URL 308-redirects to `cursor.com/docs`, whose landing
  page did not itself carry the shell-execution detail — I had to follow through to
  `cursor.com/docs/agent/overview` to get the direct quote. The approval-mode specifics
  (Sandbox/Ask/Run-Everything naming) come from a WebSearch aggregate rather than a single
  primal-source fetch I could quote verbatim line-by-line; I did not independently fetch
  and quote `cursor.com/docs/agent/agents-window` or a dedicated permissions page. Treat the
  *existence* of real shell execution as HIGH confidence (directly quoted from Cursor's own
  docs), and the *exact* approval-mode taxonomy as MEDIUM confidence (aggregated, not
  singly-sourced-and-quoted).
- **What this means for `000-governance.mdc`'s content:** the template's assumption that a
  session "can run `zeo orient --json`, `make verify`, etc." is CORRECT — Cursor's agent has
  the capability. It is NOT a design flaw. But the template is silent on the approval-prompt
  friction difference, which could mean a Cursor session's FIRST several gate-invocations
  in a fresh project bounce through user-approval clicks with no acknowledgment inside the
  template that this differs from Claude Code's execution model. This is a finding for
  Master, not a defect I am fixing — §4 of the charter forbids editing template content
  unilaterally.

Sources followed directly (fetched, quoted from, not just linked): `cursor.com/docs/agent/overview`
(shell-command tool description), `cursor.com/docs/rules` (rules-loading mechanics, see §B).
WebSearch corroboration only (not independently fetched+quoted): approval-mode naming
(Sandbox/Ask-Every-Time/Run-Everything/Auto-run/Auto-review), sourced from Cursor's own
`cursor.com/help/ai-features/agent` per the search snippet.

## B — Would Cursor actually LOAD the new `000-governance.mdc` correctly? (the `done_when` proof, §5 of the charter)

Could not drive a live Cursor session in this environment (no Cursor install/API access here).
Per the charter's own fallback clause, reasoned through Cursor's **documented** rule-loading
behavior instead, fetched directly from `cursor.com/docs/rules`:

- Cursor's own docs state, quoted directly: `alwaysApply: true` means **"Always included.
  Globs and description are ignored."** — an always-apply rule loads unconditionally, in
  every session, independent of any other rule file present in the same directory.
- This directly answers the `ducktyper`-shadowing concern the charter names in §5: with
  `000-governance.mdc`'s `alwaysApply: true`, it is not subject to glob-matching or
  description-based selection at all, so it cannot be shadowed by, or conflict with, the six
  pre-existing content-specific `.mdc` files (`brand-boundary`, `writers-room`,
  `episode-pipeline`, `studio-overview`, `content-authoring`, `makefile-ops`) — those load
  (or don't) per their OWN glob/description logic, entirely independently. Multiple
  `alwaysApply: true` files in one repo would all load together (not a conflict, an
  accumulation) — and a grep confirms `000-governance.mdc` is the only one of the seven
  carrying `alwaysApply: true` (the other six are content-authoring rules scoped by glob,
  not global governance), so there is no multiple-always-apply collision to reason about
  here either.
- **Confidence: HIGH on the mechanism** (directly quoted from Cursor's own docs, not
  aggregated). **Still not a live-Cursor-session proof** — this is the charter's own named
  fallback ("if Cursor itself is not scriptable in this environment, independently
  re-implement what Cursor's own rule-loading does"), which is what this section is. A
  fresh Cursor session's actual on-screen behavior against `ducktyper`'s real seven files is
  the stronger, un-run verification the charter would prefer; naming that gap honestly
  rather than asserting a false certainty.

Verified independently (not just asserted from the docs quote): grepped all seven `ducktyper`
`.mdc` files for `alwaysApply` —
```
$ grep -l "alwaysApply: true" /Users/rodbot/code/zeroemployeeorg/ducktyper/.cursor/rules/*.mdc
000-governance.mdc
```
Only the new governance file carries it; the six pre-existing files do not.

## C — Repo-scope confirmation (§3.1)

Charter named `org`, `zero-employee`, `ducktyper` as "at minimum," directing a check for
more. Surveyed every real git checkout under `~/code/zeroemployeeorg/` and `~/code/profrodai/`
(15 repos with real git remotes, excluding scratch/worktree/backup dirs) for existing
`.cursor/`/`.cursorrules` AND for commit-history evidence of genuine Cursor-IDE dev usage
(grepped commit messages for "cursor", filtered false positives):

- Only `zeroemployeeorg/org` and `zeroemployeeorg/ducktyper` had any `.cursor/` bridge
  already present, anywhere across both orgs.
- `profrodai/org` and `profrodai/profrod-site` DO mention "Cursor" heavily in commit
  history — but on inspection this is 100% course-content work (RULING-073/074, "the
  Cursor course," teaching Cursor to students as product content), not evidence the
  operator uses Cursor-the-IDE as a dev tool in those repos. Naming this explicitly
  because it is a real false-positive trap a naive grep walks straight into.
  `zeroemployeeorg/zeocore`'s one "cursor" hit (`22737ab7`) and `zero-employee`'s ten hits
  are ordinary English/API usages ("MCP adapter", "cursor" as a UI/orientation-OS term),
  not Cursor-IDE evidence either.
- **Conclusion: the confirmed, evidence-backed scope for this charter is exactly the three
  repos already named — `org`, `zero-employee`, `ducktyper`.** No other repo under either
  org shows real signal of Cursor-IDE dev usage. This is a checked-and-bounded finding,
  not an assumption carried through silently.

## D — `zero-employee`: BLOCKED, not shipped — a real prerequisite gap, escalated not fixed

`zero-employee` (this tool's own source repo) has **no `CLAUDE.md` at its root at all** —
confirmed: `find . -maxdepth 2 -iname CLAUDE.md` empty, only `.claude/agents/` and
`.claude/settings.json` present (the `--claude`/`equip` ALWAYS-tier `.claude/` files exist,
but the `CLAUDE.md` file itself was never installed). `install_bridges()`'s
`.cursorrules` symlink always points at `CLAUDE.md` regardless of whether that file exists —
verified empirically in a disposable sandbox (`ze-sandbox`, deleted after the test):
running `install_bridges(root, ['cursor'])` against an empty dir produces a **dangling**
`.cursorrules -> CLAUDE.md` symlink (`[ -e .cursorrules ]` → false).

Running `zeo bridges . --cursor` against `zero-employee` right now would satisfy the letter
of "a `.cursorrules` pointer to CLAUDE.md exists" while leaving a broken link — failing the
charter's own `done_when` ("a WORKING `.cursorrules` pointer"), not passing it. The correct
fix (installing `CLAUDE.md` into `zero-employee` via `zeo equip`) is a **different scope
decision** than "refresh/install the Cursor bridge" — `equip` installs `.claude/`
ALWAYS-tier infra as a package, which is not this charter's job to decide unilaterally
(§4: "does not build any NEW... tooling beyond running the bridge mechanism," and whether
the tool's own repo should carry a self-referential `CLAUDE.md` is a real design question,
not an obvious yes). **ESCALATING per CLAUDE.md §7: a prerequisite is missing, and deciding
to install it crosses this SOW's charter scope.** Recommend Master rule on whether
`zero-employee` gets `zeo equip`ped (installing its own `CLAUDE.md`) before the Cursor
bridge can be meaningfully installed there — until then this repo's item in the charter's
`done_when` cannot be met without exceeding scope.

## E — An accidental mutation, caught and reverted (a tool defect finding, not a charter act)

While probing CLI verbs, `zeo init --help` and `zeo equip --help` were run believing `--help`
would short-circuit to usage text (as `zeo bridges --help` and `zeo scaffold --help` both
correctly do — confirmed, exit 2, usage printed, zero mutation). **Both `init` and `equip`
instead RAN FOR REAL**, ignoring the trailing `--help` token as an unrecognized/no-op extra
argument rather than routing to Typer's help path:

- `zeo init --help`, run once inside `zero-employee`'s own root and once inside an isolated
  scratch dir (reproduced twice, confirmed deterministic): scaffolded a full corpus
  (`claude-md/`, `projects/`, `ruling/`, `intake/`, `CLAUDE.md`, `.gitignore` edit) into
  whatever directory it was run in, exit 0, no warning it wasn't `--help`.
- `zeo equip --help`, run inside `zero-employee`'s own root: wrote a real (and, per §D,
  self-referentially broken for this repo) `CLAUDE.md` plus `.claude/hooks/check-trunk-guard.sh`
  into the live checkout, exit 0.

Both mutations were caught immediately (via `git status --short` diffing what I expected
vs. what appeared) and reverted before anything was committed: `zero-employee`'s init
artifacts (`CLAUDE.md`, `claude-md/`, `intake/`, `.gitignore` diff) were removed / checked
out clean; the `equip`-created `CLAUDE.md` was removed. `zero-employee`'s tree is confirmed
clean of my own changes at filing time (only the pre-existing, not-mine `src/zero_employee/core.py`
and `tests/test_stream_index.py` modifications remain, untouched by this stream — see §F).

**This is a real, reproducible tool defect** (at minimum `init`, `equip`; `bridges` and
`scaffold` are unaffected — both correctly recognize `--help`) worth a Master ruling/fix:
an agent or human typing the single most natural safety-first flag before running an unknown
verb gets silent real execution instead. Reported here per CLAUDE.md §7 (ESCALATE — the fix
crosses this charter's scope; this SOW's job is the Cursor bridge, not the CLI's arg parser).
Not filed as a separate SOW/ruling-request myself — naming it here for Master to charter or
fold, per the charter's own discipline of reporting rather than unilaterally fixing things
outside scope.

## F — Untouched, noted for the record

`zero-employee`'s pre-existing uncommitted diff (`src/zero_employee/core.py`,
`tests/test_stream_index.py`, +148 lines) was present on arrival, before this stream ran
any command — not authored by this stream, not touched, not included in any commit this
SOW makes. `org`'s own tree also carries untracked artifacts from other streams
(`.master-scratch/`, two `ducktyper`-project SOWs) present on arrival — same discipline,
left alone, not staged, not committed under this SOW's pathspec.

## G — The DOC-DATE finding (§0/§6 of the charter) — reported, not fixed

**Verdict: a real staleness signal, not just stale bookkeeping.** `claude-md/CLAUDE.md`'s
header reads `DOC-DATE: 2026-08-02 · LAST-REVIEWED: 2026-08-02 · (Rev 17) ·
REVIEW-CADENCE: per-sprint`. Git-fact, read directly (`git log --format="%h %ad %s"
--date=short -- claude-md/CLAUDE.md`):

```
ad0d380 2026-08-17 brand: rename Sovereign Agents -> Zero Employee Organizations across live doctrine surfaces
f1273ab 2026-08-16 CLAUDE.md s5a: fix ghost pointer, roles/BOOT-LITTLE-CLAUDE.md does not exist, real file is roles/BOOT-SUBAGENT.md
297b318 2026-08-05 CLAUDE.md s2: paste-relay physics retired under Claude Code [...]
d96b1bd 2026-08-04 file RULING-203 [...] plus CLAUDE.md Rev 17 compression [...]
1d34e0d 2026-08-02 CLAUDE.md Rev 17 and the tool runbook [the commit the header's date correctly describes]
```

Four real content-changing commits (`d96b1bd`, `297b318`, `f1273ab`, `ad0d380`) landed
against this file AFTER the header's own `DOC-DATE`/`LAST-REVIEWED` date, spanning 2026-08-04
through 2026-08-17 — including a whole-section retirement (§2 paste-relay physics), a
ghost-pointer correction, and an org-wide brand rename across "live doctrine surfaces." None
of the four bumped `LAST-REVIEWED`, `DOC-DATE`, or the `(Rev 17)` marker in the header, despite
CLAUDE.md's own §12/§13 explicitly requiring exactly that discipline of itself ("every
revision's header states its net token delta," "a reviewer who reads it and finds it still
accurate bumps LAST-REVIEWED to today"). Against a stated `REVIEW-CADENCE: per-sprint`, the
header is now 18 days stale by its own `LAST-REVIEWED` field (today: 2026-08-20), while the
body has moved substantively underneath it. This is the same shape RULING-251 named in a
sibling instance per this charter's own §0 pointer.

**Not fixed here** — per the charter's explicit instruction (§6, §4), this is named as a
separate finding for Master to charter, not folded into this SOW's own scope. Recommend
Master either (a) charter a header-currency pass on `claude-md/CLAUDE.md` itself, or (b)
mechanize this via the `schema_rev`-staleness check §13 already describes as the intended
long-term fix, rather than relying on per-revision human discipline that has now visibly
lapsed four times running.

## H — What's left (restaufwand: 1)

One unit remaining: `ducktyper`'s install is SHIPPED-equivalent work already done (bytes on
disk, idempotency confirmed) but is reported in `cursor-compat-SOW-2` per the one-work_repo
rule, not here — this SOW's own restaufwand of 1 is entirely the `zero-employee` BLOCKED
item (§D), which needs a Master ruling before it can close. `abweichung: DISCOVERED-WORK`
— the charter's plan assumed all three named repos would take a straightforward
refresh-or-install; `zero-employee`'s missing-`CLAUDE.md` prerequisite was not anticipated
and could not be resolved inside this charter's own stated scope boundary.

**Channel audit:** all decisions/findings this session are filed in this SOW chain: yes.
