---
sow: gov-master
project: governance-layer
rev: 14
n: 14
schema_rev: 17
seat: MASTER
created: 2026-08-07
updated: 2026-08-07
supersedes: 13
status: FINDING
lifecycle: DECISION-RECORD
execution_model: AGENT
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/sovereignagents/org
branch: main
last_host: matormini-01
last_head_sow_repo: 40251b3
last_head_work_repo: 40251b3
issue_first: true
done_when: "RULING-207/208/209 each carry a recorded delivery disposition naming the receiving seat and whether reception is OWED; DS-6 is spawned against a scope MEASURED against this host's tree, not against SOW-05's stale host; and intake/2026-08-07-zeo-release.md reads CHARTERED with a charter whose requested_by names it."
cites: [RULING-204, RULING-207, RULING-208, RULING-209, RULING-098, RULING-021, RULING-004]
requested_by: operator directive 2026-08-07
ledger:
  - claim: EXECUTION-MODEL-IS-AGENT
    state: FINDING
    commit: 40251b3
    check: "RULING-206 requires the declaration in the first filing. This seat runs its own commands under Claude Code; no paste relay is in the loop. Every act below was RUN, and the disciplines the paste used to force - one purpose per act, read the result before choosing the next - are self-invoked here."
  - claim: BOOT-MASTER-HAS-NO-SECTION-12-THE-SPAWN-NAMED-A-SECTION-THAT-DOES-NOT-EXIST
    state: FINDING
    commit: 40251b3
    check: "`grep -n '^## ' roles/BOOT-MASTER.md` -> headings 0,1,2,2a,3,4,5,6,7,8,9,10,11. Last heading at line 194; file is 225 lines; EOF is `BOOT-MASTER-v1-SENTINEL-DS5`. Section 11 (dated 2026-07-19, rev 4) IS the tail and it was read to EOF. The repo wins over the spawn (s0); the drift is reported, not designed around."
  - claim: ALL-THREE-RULINGS-HAVE-RESOLVING-requested_by-SO-THE-DELIVERY-PATH-IS-INTACT
    state: FINDING
    commit: 40251b3
    check: "Each `requested_by` target tested with `[ -f ]`: 207 -> ARCHIVE-ARCH-SOW-24-swap-proved-nothing.md RESOLVES; 208 -> GOV-MASTER-SOW-13-stream-identity-relay.md RESOLVES; 209 -> ARCHIVE-ARCH-SOW-26-discriminator-collision.md RESOLVES. `zeo --inbox archive-arch` renders SOW-24 <- RULING-207 and SOW-26 <- RULING-209 under ANSWERED-BY-RULING. Ghost twenty did NOT happen - SOW-27's §3 warning was acted on before this seat arrived."
  - claim: RULING-207-IS-RECEIVED-209-IS-DELIVERED-BUT-RECEPTION-IS-OWED
    state: FINDING
    commit: 40251b3
    check: "ARCHIVE-ARCH-SOW-27's Reception paragraph cites RULING-207 by name -> RECEIVED per RULING-021 (the citing SOW is the receipt). No filed SOW cites RULING-209: `grep -rl 'RULING-209' projects/` returns only the ruling itself. archive-arch is HANDOVER/RELIEVED at operator direction, so no seat exists to file the receipt. RECEPTION IS OWED AND UNSPAWNABLE BY ME - see §2."
  - claim: RULING-204-ITEM-1-IS-HALF-BUILT-THE-VERB-SHIPPED-AND-THE-HOOK-STANZA-DID-NOT
    state: FINDING
    commit: 40251b3
    check: "BUILT: `sow-lint --help` prints `--commit-check  At the commit path: a ghost requested_by is an ERROR, not a WARN`; source at sow-lint `src/sow_lint/cli.py:258,397,754`; landed at sow-lint@647dba6, merged at sow-lint@5fb956a. NOT BUILT: `grep -n 'ghost\\|commit-check' tools/hooks/pre-commit` -> no match in 38 lines; tools/hooks/pre-commit is byte-identical to .git/hooks/pre-commit (diff -> empty), so the INSTALLED hook does not call it either. NOT FILED: `git log -- projects/governance-layer/sow/ds-6/` shows ds-6-SOW-06 was never committed; the working tree is CLEAN, so it did not travel with the host move. SOW-05's own done_when - the red trial commit - is UNRUN."
  - claim: THE-HOST-MIGRATION-THAT-STOOD-ARCHIVE-ARCH-DOWN-IS-COMPLETE
    state: FINDING
    commit: 40251b3
    check: "`hostname` -> matormini-01.local; repo at /Users/rodbot/code/sovereignagents/org, not /Users/riverar/repos/profrodai/. sow-lint@c13b77f removed the last hardcoded host path (_KNOWN_SOWS -> ZEO_SOWS_ROOT), and `zeo --triage` / `--inbox` / `--locate` all resolve here with ZEO_SOWS_ROOT unset, via the walk-up marker. The stand-down's stated cause no longer obtains; lifting it is the operator's act, not mine."
  - claim: THE-ZEO-INTAKE-IS-READY-AND-IS-CHARTERED
    state: FINDING
    commit: 40251b3
    check: "Graded against intake/README.md's four-line form: WHAT, WHY, DONE WHEN and NOT THIS all present; `not-this` non-empty and load-bearing (it carries the leak-scan precondition). done-when is BEHAVIOUR - `uv tool install zero-employee` on a clean machine yields a working `zeo --board` - and seeds the charter DoD directly. Converted at projects/governance-layer/sow/zeo-release/ZEO-RELEASE-CHARTER-01-pypi-publish.md with `requested_by: intake/2026-08-07-zeo-release.md`; the intake's `status:` flipped OPEN -> CHARTERED and NOTHING ELSE in its bytes was touched."
  - claim: THE-LEAK-SURFACE-IS-MEASURED-NOT-HYPOTHESISED-90-RULING-REFS-AND-THREE-REAL-IDENTITIES
    state: FINDING
    commit: 40251b3
    check: "Against sow-lint `src/sow_lint/` - the ONLY dir in the wheel (`[tool.hatch.build.targets.wheel] packages = [\"src/sow_lint\"]`): `grep -roE 'RULING-[0-9]{3}' src/sow_lint/ | wc -l` -> 90. `grep -rn '/Users/' src/sow_lint/ | wc -l` -> 0 (clean, thanks to c13b77f). Stream/project/identity tokens: quackverse 7+3+1, ducktyper 5+1, docs-sort 4+2, worldprops 3, archive-arch 2+2, sfx-vault 1, llmals-hud 1, ds-6 1, AND in cli.py the strings `riverar`, `rodbot`, `ENG-UK-0006` - a real person's username, the operator's username, and a real machine name. `src/sow_lint/grandfather_manifest.toml` SHIPS (25 lines) and is nothing but internal project names, SOW numbers and a freeze date. The operator's NOT-THIS was correct and the surface is larger than a docstring pass."
  - claim: THE-INTAKE-GENRE-IS-INVISIBLE-TO-BOTH-THE-LINTER-AND-THE-BOARD-CAUGHT-BY-SELF-LINT
    state: FINDING
    commit: 40251b3
    check: "`zeo intake/2026-08-07-zeo-release.md` -> `0 passed · 0 failed · 0 cannot-grade · 1 SKIPPED (NO FRONTMATTER)` on a file that HAS eight frontmatter fields. It is not a deliberate skip: `grep -n '_SKIP_GENRES' sow-lint/src/sow_lint/core.py` -> line 1270, `(\"learnings\", \"charter\", \"relay\")` - `intake` is ABSENT, so it falls through to the dark-file path and reports byte-identically to a file with no frontmatter at all. That is ARCHIVE-ARCH SOW-25's defect exactly, reproduced on a genre ratified the same day. AND: `zeo --triage | grep -i intake` -> ZERO ROWS on a corpus containing one OPEN intake at the time of the run. intake/README.md's ratified sharpening says AN UNCONVERTED INTAKE RENDERS AS AN OPEN BOARD ROW. It does not. The mechanism does not exist."
---

# GOV-MASTER SOW-14 — three relays, one spawn, and the first intake converted

> **Created:** 2026-08-07 · **Last-updated:** 2026-08-07 · **Status:** `FINDING` (RESTING, Rev 16)
> **Execution model: AGENT** (RULING-206). This seat runs its own commands.

## §0 — THE SPAWN NAMED A SECTION THAT DOES NOT EXIST, AND I SAY SO BEFORE ANYTHING ELSE

I was told to read `roles/BOOT-MASTER.md` **section 12 to EOF**. There is no section 12.
The document's last heading is **section 11** at line 194, dated 2026-07-19 (rev 4), and it runs to
the sentinel at line 225. I read from 194 to EOF, which is what was meant.

I record it because §0 of that very document is about a boot doc **manufacturing ghost precedent**,
and a Master who quietly reads "the tail" when told "section 12" is one paraphrase away from citing
a section 12 that someone else then looks for. **The repo wins.** If a section 12 was drafted, it
was not filed — the exact failure RULING-204 §0 records about itself.

## §1 — THE THREE RELAYS

All three rulings' `requested_by` targets **resolve on disk**, so the delivery path RULING-204
gated is intact and `zeo --inbox` renders them. Disposition per ruling:

**RULING-207 (mechanism closed) → archive-arch → RECEIVED.** ARCHIVE-ARCH-SOW-27's Reception
paragraph cites it by name. Under RULING-021 the citing SOW *is* the receipt. Nothing is owed.
The seat also complied with its operative half — it ran no further framing experiment.

**RULING-208 (stream identity) → gov-master, this chain → RECEIVED HERE, and its work is DS-6's.**
Its `requested_by` names my predecessor's SOW-13. §8 assigns three items to DS-6: `stream-index.md`
generated whole, the `binds`-resolution lint at the commit path, and quoted globs. **I am not
folding those into this spawn** — the operator commissioned RULING-204 item 1, and item 1 is not
done. 208's items are DS-6's *next* slice and I have said so in the spawn rather than growing it.
Its rule binding *me* takes effect now: `binds:` names stream ids only.

**RULING-209 (the body governs) → archive-arch → DELIVERED, RECEPTION OWED, AND I CANNOT SPAWN THE
RECEIVER.** archive-arch is `HANDOVER` with `standdown_cause: RELIEVED` — **operator-directed**.
A stand-down given by the operator is lifted by the operator. I will not spawn a successor into a
stream the operator stood down, however ready the queue looks.

What I can report is that **the queue is ready and the stand-down's cause is gone**:

- SOW-27 §3 said the one thing that must happen first is that RULING-209 gets filed, because at
  that moment it did not exist and would have been ghost twenty. **It exists, at `40251b3`, and its
  `requested_by` resolves.** That act is done.
- The environment migration that caused the stand-down is **complete** — we are on
  `matormini-01`/`rodbot`, and `sow-lint@c13b77f` removed the last hardcoded host path, which is why
  every `zeo` verb resolves here with no configuration.
- So archive-arch's `next_three_acts[0]` is closed, `[1]` (the 13 unread strictness-band files) is
  the cheapest outstanding measurement in the program, and `[2]` is what I am spawning DS-6 to do.

**That is a recommendation to the operator, not an act.** One word lifts the stand-down.

## §2 — WHY I DID NOT JUST SPAWN ARCHIVE-ARCH ANYWAY

Because the temptation is exactly the shape this corpus keeps paying for. The queue is ready, the
blocker is gone, the successor's first act is written down, and spawning would look like momentum.
But **RULING-201 seated that stream and the operator unseated it**, and a Master who re-seats a
stream the operator stood down has set policy by fait accompli — which is precisely the restraint
RULING-208 §7 praised the relaying Master *for*. The cost of asking is one line. The cost of being
wrong is a seat working against an environment the operator knows something about that I do not.

## §3 — THE DS-6 SPAWN, SCOPED AGAINST **THIS** TREE

DS6-SOW-05 is a good design memo and **its facts are one host stale.** Read against this tree:

| SOW-05 said | Measured here |
|---|---|
| build the verb (`--check-staged-ghosts`) | **SHIPPED**, named `--commit-check`, sow-lint@647dba6, merged @5fb956a, live in `--help` |
| wire the hook stanza | **ABSENT** — 38 lines of `tools/hooks/pre-commit`, no ghost check, and `.git/hooks/pre-commit` is byte-identical |
| prove it with a red trial commit | **UNRUN** — this is SOW-05's own `done_when` and it is the open half |
| deliver as DS6-SOW-06 | **NEVER TRACKED** — `git log -- .../ds-6/` has no SOW-06; the tree is clean, so it did not survive the host move |

So item 1 is **half-built, and the unbuilt half is the half that decides behaviour.** RULING-204 §3
is emphatic that the lint-time check existed and *did not stop ghost eighteen* — the whole content
of that ruling is placement. A shipped verb nobody calls is the same nothing as no verb.

DS-6 is spawned to close exactly that: the stanza, the two-sided trial commit (red on a ghost,
green on a resolving target and on a prose target), and SOW-06 filed and **committed by explicit
path** — SOW-06's loss is a §SOW-COMMIT failure and it will not repeat by being told twice.

## §4 — THE FIRST INTAKE, CONVERTED

`intake/2026-08-07-zeo-release.md` is **READY** and is **CHARTERED**. It passes its own genre's
form: four lines, `not-this` non-empty and doing real work. `done-when` is behaviour, not presence,
so it seeds the charter DoD verbatim.

Two things I decided rather than asked, both recorded so they can be overruled:

**(a) The charter is filed under `governance-layer`, not `projects/zeo/`.** The intake says
`project: zeo` and **`projects/zeo/` is a name collision** — it is the *content* lane, "The ZEO
Ledger," Prof Rod's comics and HUDs, `work_repo: sovereignagents-platform`. The zeo *tool* has
never lived there; it is `zero-employee` in the `sow-lint` repo, built by DS-6 at
`governance-layer/sow/ds-6/`. I read `project: zeo` as naming the tool and routed accordingly.
I did **not** edit the intake to say so — the bytes stay the operator's (README, RATIFIED §1).

**(b) The DoD carries an edge the intake could not have known it left open.** `zeo --board` on a
*clean machine* has **no corpus to find**: the sows repo is auto-discovered by walking up to a
`claude-md/CLAUDE.md` marker, and on a fresh box there is no marker and no repo. So "a working
`zeo --board`" has to mean *the installed command runs and fails honestly with a usable message*,
not *it writes a STATE.md*. That is named in the charter as a resolvable edge, not smoothed over.

**The leak scan is the load-bearing precondition and it is bigger than the intake's wording
suggests** — not "docstrings" but the whole wheel. Measured in the ledger above: **90 `RULING-NNN`
references**, ~35 stream/project tokens, the strings **`riverar`**, **`rodbot`** and
**`ENG-UK-0006`** in `cli.py`, and a 25-line `grandfather_manifest.toml` that ships inside the
package and is *entirely* internal project names and SOW numbers. Zero absolute `/Users/` paths —
that one is already clean. **What ships is a decision, and the charter makes it an operator
decision with a measured list in front of it**, which is what the intake asked for.

## §4a — THE SELF-LINT CAUGHT THE GENRE ITSELF GOING DARK, ON ITS FIRST DAY

I ran the linter on my own filings before filing them (§5 SELF-LINT-BEFORE-YOU-FILE — governance is
not exempt). SOW-14 passed. Then I ran it on the intake, and:

```
0 passed · 0 failed · 0 cannot-grade · 1 skipped (no frontmatter)
```

**The intake has eight frontmatter fields.** It is not being deliberately skipped either —
`_SKIP_GENRES` at `core.py:1270` is `("learnings", "charter", "relay")` and **`intake` is not in
it.** The genre falls through to the dark-file path, so a well-formed intake reports *byte-identically
to a file with no frontmatter at all*. That is **ARCHIVE-ARCH SOW-25's finding, reproduced exactly**,
on a genre ratified the same day this seat is converting its first instance of it.

Worse, and the part that matters: **`zeo --triage` shows zero intake rows.** The ratified README says,
in capitals, *AN UNCONVERTED INTAKE RENDERS AS AN OPEN BOARD ROW* — one of the three Sparring seats'
explicit sharpenings, and the whole reason the genre is claimed to beat a chat message. **It does not
render. The mechanism was never built.**

So: this intake was converted today **because the operator hand-carried it into my spawn**, not
because the board surfaced it. Had he not, it would have sat in `intake/` invisible to every Master
that boots — **the genre silently recreating the transcript-loss it exists to end**, which is the one
failure mode its README names. The genre is currently a directory and a convention, not a mechanism.

**This is not DS-6's current slice and I am not adding it** (§5). It is recorded here, and it belongs
beside RULING-208 §8's items as tool work — a projection and a `_SKIP_GENRES`/known-genre entry, one
small SOW. I am flagging it now rather than ruling on it, because the fix is one line of tool and the
finding is worth more than my guess at the design.

## §5 — WHAT I AM NOT DOING

Not lifting archive-arch's stand-down (§2). Not folding RULING-208 §8's three items into DS-6's
current slice (§1). Not touching the 24 OPEN rows on the triage board — RULING-204 §4 already
ruled that most of them are a broken-pointer artifact and the gate DS-6 is closing is the fix, so
grinding the board before the gate lands would be work against a moving denominator. Not renaming
`projects/zeo/` — landed names are frozen (RULING-016 §5, RULING-208 §1); the collision is
**recorded**, and recording is the ruled remedy.

## §6 — Channel audit

Every decision, relay disposition and finding in this session is filed **here**, in the chain, not
in chat: **yes.** The one thing that is a chat-level ask and correctly so is §2's question to the
operator — it is a request for an act only the operator can perform, not a decision I made and
failed to file.

## §7 — Durability

`last_head_sow_repo: 40251b3`. This SOW, the charter, and the intake status flip are committed by
explicit path in this session. Nothing of this seat's is left uncommitted.

## §8 — Resume pointer (one line)

GOVERNANCE Master, AGENT. **207 RECEIVED · 208 RECEIVED (its build items are DS-6's next slice) ·
209 DELIVERED, reception OWED and blocked on the operator lifting archive-arch's stand-down.**
DS-6 spawned for RULING-204 item 1 — verb already shipped, **hook stanza and the red/green trial
commit are the open half**, SOW-06 to be filed and committed by explicit path. First intake
CHARTERED as `zeo-release` under governance-layer, leak scan measured at 90 ruling refs + three
real identities + a shipped internal manifest, gated on the operator's ship/strip call.
**BOOT-MASTER has no section 12.** **The `intake` genre is dark to the linter and absent from the
board on its first day (§4a) — it was converted only because the operator hand-carried it.**

GOV-MASTER-SOW-14-RELAY-SPAWN-INTAKE-GM-FILE-01
