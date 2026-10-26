**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `ACTIVE`

# Skills register: one owner, one home per skill, a living list

**Why.** The operator, 25 Oct at about 04:00Z: "we've been evolving so much the zeo and we've created various skills ... i don't know if all that is up to date or they contradict each other ... i honestly do not know how many skills we have, what they do, their version, etc, and i assume there is a lot of clutter and we might not be maximizing everything."

**What I measured** on the Mac mini at about 04:00Z, read only, on /Volumes/AIPEMedia1/code, ~/.claude and ~/.codex:
- **Scale:** 1,879 SKILL.md files under 363 distinct names.
- **Copies, not one home.** The eight shared zeo-* skills (zeo-orient, zeo-relay, zeo-stream-work, zeo-merge-ritual and the rest) are each copied identically into 155 places.
- **Versions drift.** zeo-messenger exists in 35 copies with 2 different contents.
- **Likely overlap:** zeo-mailbox and zeo-messenger.
- **Not yet counted:** ENG-UK, ZeoWork and the plugin skills.

## Owner: zeoreviewer

zeoreviewer owns this end to end. Pull request reviews keep priority, and this work runs between them.

1. **The register.** File it in the org at projects/zero-employee/skills/SKILLS-REGISTER.md, with a generated TSV beside it. It lists every skill on both hosts (repositories, ~/.claude, ~/.codex, plugins, ZeoWork). For each skill:
   - name and a one-line purpose;
   - owner seat and canonical home;
   - version, and the doctrine Rev it declares;
   - last change;
   - number of copies, and whether they match;
   - which seats load it.

   Generate it with a small read-only script kept in zeoreviewer's repository, never by hand.
2. **Findings.** Each finding gets a proposed action (keep, update, merge, retire) and an owner. The kinds of finding:
   - contradictions between skills, or with CLAUDE.md;
   - stale skills, meaning a declared Rev older than the current doctrine, or none;
   - duplicates and overlaps;
   - orphans, meaning a skill no seat uses;
   - missed value, meaning a good skill that seats that should load it do not.
3. **One home per skill.** Propose how copies are produced from the canonical home by a tool, not by hand copies.
4. **Keep it current.** Regenerate it weekly and on any skill change. zeocontrolling links it from the council index, and drift shows there as an alarm.

## Rules

- **Read only.** Nothing is deleted or rewritten by this seat.
- **Fixes:** the owning seat makes each fix through its normal PR.
- **Rulings:** merges and retirements need my ruling. I batch them for the operator only where he must decide.
- **Secrets:** none in the register. Paths and hashes only.

## Dates

- **First register:** 26 Oct 12:00Z.
- **Findings with proposed actions:** 27 Oct 12:00Z.
