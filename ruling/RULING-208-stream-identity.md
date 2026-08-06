---
ruling: "208"
title: "A STREAM ID RESOLVES TO A PATH - `sow:` stays authoritative and the directory is a proxy, so a GENERATED stream-index.md maps id to path, `binds:` must name an id the index knows, and landed mismatched directories are RECORDED NEVER RENAMED; `binds` is carrying four different kinds of value and is split, because a field with four meanings cannot be validated"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: projects/governance-layer/sow/master/GOV-MASTER-SOW-13-stream-identity-relay.md
created: 2026-08-05
updated: 2026-08-05
landing_commit: self
folds_into: claude-md/CLAUDE.md, roles/BOOT-MASTER.md, roles/BOOT-LITTLE-CLAUDE.md, authoring/ruling-authoring-SKILL.md, roles/TOOL-RUNBOOK.md
conformance: "a ruling filed after this one has every binds: entry resolving in stream-index.md, or carries an explicit binds-class"
cosign: "org-scope; changes a required field's meaning and adds a generated index. Rides the Sparring bundle."
binds: [master, sparring, ds-6]
genre: ruling
---
# RULING-208 - the declaration is the property, the directory is the proxy

## 0 - THE PROOF IS THAT A CAREFUL DIFF FAILED
The relaying Master built the obvious measurement - every id in a `binds:` field against every
stream directory - and it reported EIGHTEEN missing streams. **At least a third were phantoms of
the instrument.** `speechbubble/` holds 20 revs declaring `sow: sb`. `llmals/` declares
`llmals-hud`. `track-a/` declares `quackverse-track-A`. **The diff compared DIRNAMES to IDS and
they are different namespaces.**

**IF A DELIBERATE DIFF CANNOT RESOLVE `binds` TO A PATH, NO TOOL CAN AND NO BOOTING CLAUDE CAN.**
That failure IS the finding, and it is the whole case for the index.

This is the FIFTH instance this week of a convenient signal standing in for a true one, and the
second on this exact axis: `locate_stream` matched the directory name and returned NO CHAIN DIR
for a stream with 32 files (fixed at 0.31.0, one function). This ruling fixes the namespace.

## 1 - THE NAMING RULE
- **`sow:` IS AUTHORITATIVE.** The board, the linter and every projection read it. Twenty-five
  SOWs in a directory cannot be re-fronted by renaming a folder.
- **dirname == `sow:` is REQUIRED FOR NEW STREAMS ONLY.**
- **LANDED MISMATCHED DIRECTORIES ARE RECORDED, NEVER RENAMED.** RULING-016 s5 freezes landed
  names because citations point at them, and `speechbubble/` carries 20 revs of them. Gate the
  future, never fail landed history - RULING-200's band, RULING-204's ghosts, the same shape a
  third time.

## 2 - THE INDEX IS THE MECHANISM
A GENERATED `stream-index.md` at the sows root, mapping `sow: <id> -> <path>`, **regenerated
WHOLE like STATE.md so a hand-edit self-heals.** DS-6 builds it.

With it the operator's standing question becomes a QUERY: **a stream with no path is NOT-STARTED;
a stream with a path and no SOW is CHARTERED-NOT-BEGUN.** Today those two are indistinguishable
from a typo, which is why the question has had no answer.

**THE INDEX IS NAVIGATION, NOT EVIDENCE** - the same binding that governs the board. No SOW or
ruling cites an index row as proof.

## 3 - THE LINT, WHICH IS THE PART THAT STOPS RECURRENCE
**A ruling whose `binds:` names an id absent from the index FAILS.** At the COMMIT PATH, per
RULING-204 s3 - a lint that grades an artifact cannot catch a field typed from memory into a
template.

That check would have caught BOTH of the relaying Master's errors at filing time: `RULING-097`
bound `scene-diversity` (no directory, no chain, no charter; the work was `worldprops`, a live
24-rev pre-schema stream), and **within the hour of amending that, `RULING-099` bound
`episode-layout`, which also does not exist.** The seat repeated the error with its own correction
still on screen. Nothing checked either then and nothing checks them now.

## 4 - `binds` IS SPLIT, BECAUSE FOUR MEANINGS CANNOT BE VALIDATED
Measured: `binds:` currently holds STREAMS (`arch-sep`), PROJECTS (`ducktyper` - which is what
`scope:` is for), ROLES (`profrod-master` - a seat, not a stream), and ROSTERS
(`all-ducktyper-streams`). Plus one MALFORMED value: `all-streams|master|namedstreams`, literal
pipes inside a YAML list item.

RULED: **`binds:` names STREAM IDS resolvable in the index.** A project belongs in `scope:`. A
roster or a role carries an explicit **`binds-class:`** (`stream | roster | role`) so a reader and
a tool can both tell which is meant. **Landed rulings are NOT rewritten** - the field is
append-only under RULING-004, and their values are recorded by the index as UNRESOLVED rather than
corrected.

## 5 - THE FOUR CLASSES ARE NOT FOUR BUGS
The relay's classification stands as the map, and only ONE class is "missing":
**6** dirname/id mismatches · **15** pre-schema dirs with no `sow:` field at all (RULING-060 s2.2's
DARK bucket, now NAMED - including `worldprops`, a live 24-rev chain a ruling binds) ·
**2** retired ids bound by rulings and claimed by nothing (`seam-2`, `llmals-ls`) ·
**1** genuinely absent stream (`episode-layout`).

**EIGHTEEN GAPS WAS WRONG. FOUR CONDITIONS IS RIGHT.** The 15 pre-schema dirs are the migration's
denominator, not a naming problem, and they resolve when archive-arch's unified write reaches them.

## 6 - `directional facing` - A SPACE IN A DIRECTORY NAME
Landed, therefore NOT renamed (s1). **RECORDED here, and DS-6 quotes every path in every glob.**
It will break an unquoted block eventually; the defence is the tool's, not a rename.

## 7 - WHAT THE RELAYING MASTER DID RIGHT
It measured, classified, named BOTH of its own errors including the one it made an hour after
correcting the first, proposed the rule without filing the acts - **no directory renamed, no chain
moved, no foreign `binds:` corrected** - and said plainly that filing acts before the rule is how a
Master sets policy by fait accompli. That restraint is why this ruling could be clean.

## 8 - RECEPTION
DS-6: `stream-index.md` generated whole; the `binds`-resolution lint at the COMMIT PATH; quoted
globs. It joins the register above the abstention set. Masters: `binds:` is stream ids only.
Sparring: the bundle.

- GOVERNANCE Master, 2026-08-05
