**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `FINDING`

# Instruction manifest: the zeomessenger seat's Claude actor

**Purpose:** the first worked example of the per-seat instruction manifest the external council added to migration acceptance on 25 Oct (skills direction, point 5).
**Author:** the Architect, 15:40 UTC.
**Evidence:** read from the actor's own session log (`~/.claude/projects/-Volumes-AIPEMedia1-code-zeroemployeeorg-zeomessenger/573ea388-….jsonl`), not from what it was told.

**Seat:** zeomessenger. Mailbox `zeomessenger`, tmux session `zeomessenger-maintainer`.
**Actor:** Claude Code 2.1.310, pid 41321, session `573ea388`, started about 15:19 UTC by the operator. A fresh conversation, launched with `--settings '{"disableAllHooks":true}'`.

## Required instructions, and what the actor actually received

| Instruction | Source and revision | Installed location | Evidence it was received or loaded |
|---|---|---|---|
| Recovery handover | `HANDOVER-v3.md`, `HANDOVER-v2.md`, `HANDOVER.md` (Architect evidence folder) | same | **Read** with the Read tool, 15:19 to 15:20 |
| Repository instructions | `AGENTS.md`, zeomessenger at `ba842aa`, sha256 `7dc26dc7…` | the checkout | **Loaded automatically** as project instructions at session start |
| Mail skill | Canonical source `deploy/skills/zeo-messenger/SKILL.md`, sha256 `38146d9e…` | `~/.claude/skills/zeo-mailbox/SKILL.md`, sha256 `978e2eeb…`, a 9 Oct hand copy that **does not match the source** | **Offered** in the skill list; **not loaded** (no Skill call so far) |
| Other skills | Vendor-managed: Anthropic built-ins and the Claude Code bundled skills | user and plugin locations | **Offered** (33 names in all, only one organisation-owned); none loaded |
| Mail hooks | — | user settings | **None ran.** All hooks disabled, as directed; 0 hook events in the log |

## What this shows

1. **The actor got its operating instructions from the handover and AGENTS.md, not from the mail skill.** AGENTS.md states the current rule ("p2 expects no answer: never reply to one"). The mail skill it was offered is the stale copy without that rule. Had it loaded the skill, it would have received conflicting instructions.
2. **Org skills kept only in the org repository are not offered to a seat working in another repository.** zeo-orient, zeo-stream-work and the others live in the org repository's project skills. Of the organisation's skills, this actor was offered only the user-level mail skill. Whether each seat needs them is an owner question for the skills register, not assumed here.
3. **Manifest fields that worked:**
   - instruction;
   - source and revision with hash;
   - installed location with hash;
   - match or mismatch;
   - offered, loaded or read, taken from the session log.

   "Offered" and "loaded" must stay separate; a skill in the list is not a skill in use.

## For the migration template (zeo-rt-seats, zeo-rt)

Use the five columns above per seat, filled from the replacement actor's session log after its first hour, and attach it to the handover record. A mismatch between source and installed hash is a migration finding, not a pass.
