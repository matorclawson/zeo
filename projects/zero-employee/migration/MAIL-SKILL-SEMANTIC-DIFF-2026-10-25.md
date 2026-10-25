**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `FINDING` · one operator question open (section 3)

# Mail skill: canonical source against the installed copies

**Author:** the Architect, 15:55 UTC, at the external council's request (manifest review, point 2).
**The fix itself:** prepared by the zeoarchitect seat under zeoarchitect-SOW-16, through a reviewed `make install-skills` route.

## 1. The three files and the authority

| Copy | Location | sha256 | Lines |
|---|---|---|---|
| **Canonical source** | rodriveracom/zeomessenger, `deploy/skills/zeo-messenger/SKILL.md`, last changed in `015491d06af3f897dbaf28be792f0dc6deb01735` (10 Oct) | `38146d9ef8073434c41892abac624c31a53c71c7f41339f360f77262a619b3ba` | 110 |
| Claude install | `~/.claude/skills/zeo-mailbox/SKILL.md` (Mac mini), hand copy of 9 Oct | `978e2eeb2ccef4399c8952924688a150d954ec9e0ae379778eeacb419a4d2b4e` | 69 |
| Codex install | `~/.codex/skills/zeo-messenger/SKILL.md` (Mac mini), hand copy of 9 Oct | `f9ce12ccd58c06b71b6ddc3a046cb502dce8e7d644aeb4757927dbe7b86652ec` | 69 |

**Authority:**
- The source is in the owner seat's repository. It is on gold `main` unchanged: the blob `171a67f2` is the same at gold `main` and at `015491d` (checked 15:53Z).
- The two installs are identical except for the `name:` line. They predate the source's last two commits.
- There is no install route: both were copied by hand.

**Names:** `zeo-mailbox` (Claude) and `zeo-messenger` (Codex) can stay as aliases. Acceptance needs the same behaviour and traceable provenance, not the same name.

## 2. What the installed copies lack (meaning, not just bytes)

The full unified diff (82 lines) is preserved as `mail-skill-installed-claude-vs-source-38146d9e.diff` in `/Volumes/ZeoWork/zeo-evidence/architect/messenger-recovery-20261025/manifest-evidence/`.

| # | In the source, missing from the installs | Effect of the gap on a seat using the installed copy |
|---|---|---|
| 1 | Command table rows for `--fyi`, `--p0`, `--final`, `zmsg focus`, `zmsg busy`, `zmsg attention` | it does not know how to mark "no answer wanted" or close a thread |
| 2 | A section declaring importance (p0, p1, `--fyi`, `--final`) and saying what the recipient does with each | it sends everything as p1 and answers everything |
| 3 | "Default to `--fyi` for news, thanks, acknowledgement or courtesy" | courtesy threads, the volume problem |
| 4 | The p0 budget and published state are advisory | none, beyond missing context |
| 5 | Focus blocks, during which only p0 interrupts | it cannot protect a work block |
| 6 | Claude wake hook detail (`--transcript`) | none for seats; it matters to whoever configures hooks |
| 7 | "You are woken with a DIGEST, not once per message", with the order: p0 first, batch p1, **"Do not answer a `p2`"** | it reads a digest as an emergency and answers every item |
| 8 | Rule 3 additions: "If there is no ask, send it `--fyi`"; close with `--final` | unterminated threads |

**Rule 1 is the same in all three copies:** "Read and answer what's addressed to you before starting new work."

The source carries a note that under attention/v1, Rule 1 "should read 'answer `p0` before new work, batch `p1`, never answer `p2`'". It calls that a change to every seat's charter-level behaviour, "proposed in its own PR for the operator". **That operator decision is not on record.** The source therefore contradicts itself: item 7 says "do not answer a p2", while Rule 1 still says to answer everything.

## 3. The p2 wording (operator question)

**The two wordings:**
- **Strong:** "p2 expects no answer: never reply to one." Used in zeomessenger `AGENTS.md`, in the Messenger hook digest text and in the source's item 7. It comes from Runtime's attention/v1 design (zeo-rt SOW-161, "never replied to").
- **Weak:** "p2 needs no acknowledgement."

**What the operator is on record as saying,** in the Architect's notes of 16 Oct: he objected to acknowledgement-only replies, which leave a seat with nothing to do, and asked that seats always continue working. That supports "no acknowledgement". It is not on record that he chose "never reply, even when a p2 asks for something".

**Mislabelled p2:** a p2 that carries an explicit, actionable request is not covered by either wording today.

**Architect's recommendation, for the operator to confirm or change:**
- p2 needs no answer and no acknowledgement;
- if a p2 carries an explicit request, treat it as mislabelled: do the work, or reply once as p1 with your next step, and ask the sender to mark such requests p1.

**Until he decides,** the fix carries only what is uncontested:
- items 1 to 8;
- Rule 1 aligned to "answer p0 before new work, batch p1, no acknowledgement of p2", plus the mislabelled-request clause marked pending.

No copy will be strengthened beyond the operator's decision.

## 4. The route to closure

1. zeoarchitect sends a PROPOSAL to zeomessenger under zeoarchitect-SOW-16. The PR adds:
   - `make install-skills`, writing committed bytes to both locations with a backup, a manifest (source commit, full hashes, install time) and a rollback;
   - a test suite with `HOME` pointed at a temp dir.
2. Council review; the merger merges.
3. Root runs the install on each host from the merged commit; the manifest is read back.
4. **Acceptance:** for each host and harness, the installed hash equals the hash the install generated from the canonical revision, and a fresh actor's session log shows the corrected skill offered.
