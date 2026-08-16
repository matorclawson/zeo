---
ruling: "013"
title: "THE CORPUS IS THE ONLY CHANNEL - if a decision is not a ruling it does not exist for anyone; RULING-011 §0(b)'s relay duty is SUPERSEDED because it routed delivery through a human carrier who has now refused; the Master's duty is to FILE and the stream's is to ENUMERATE at boot and at every resumption; cross-org acts are found by each Master grepping sibling corpora for its own name; and because rulings become the sole channel, ruling hygiene stops being tidiness"
authority: master
scope: org
status: VOIDED
superseded_by: "014"
supersedes:
voided_reason: "number collision - integer 013 was already claimed by ruling/RULING-013-cross-corpus-citation.md at 02:33 the same day; this decision was re-filed as RULING-014 with the same slug and is IN FORCE THERE. This file is a TOMBSTONE: it holds bytes so a reader knows why 013 briefly appeared here, and it makes no claim on the counter."
requested_by: operator directive 2026-08-01 (i won't relay anything, if it does not exist as a ruling then it does not exist for anyone)
created: 2026-08-01
updated: 2026-08-01
landing_commit: self
binds: [all-streams, master, sparring]
genre: ruling
---
# RULING-013 - there is no carrier

[BYTES-READ: the operator's directive of 2026-08-01, verbatim in `requested_by`;
`profrodai/RULING-011 §0` in full; `BUILD-SOW-9 §0`; `CLAUDE.md §0`, §7, §9;
`roles/BOOT-LITTLE-CLAUDE.md` §2 and §5; `profrodai/RULING-001 §6`; `RULING-003 §2`.]

## 0 — THE LAW, AS THE OPERATOR STATED IT

> *"i won't relay anything, if it does not exist as a ruling then it does not exist for anyone"*

**Binding, and it settles a design this seat got wrong.** A decision reached in a chat window, a
relay message drafted for the operator to paste, a lean stated to a stream in prose — **none of
these exist.** The corpus is the channel. There is no other one.

`CLAUDE.md §9`'s channel discipline already said this for decisions and findings. **This extends it
to DELIVERY**, which is the half that had no rule and the half that failed.

## 1 — `RULING-011 §0(b)` IS SUPERSEDED (valid_to: 2026-08-01)

§0(b) read: *"relaying a filed ruling to every live stream it binds is the Master's act, not the
stream's luck. Until a mechanism exists, the Master states in the filing block which live streams
need the relay, and the operator carries it."*

**The diagnosis was right and the mechanism was wrong.** `BUILD-SOW-9 §0` measured a stream citing a
fence superseded two days earlier, which it found only because a Master block was misrouted into its
terminal by accident — a real gap. **But the fix put a human in the loop as a message bus.** That is
not durable, does not scale past two streams, and the operator has now declined it. **A mechanism
that requires someone to remember is not a mechanism.**

**RULED, replacing it:**
- **THE MASTER'S DUTY IS TO FILE.** A ruling in `ruling/` with `binds:` naming its roster is
  delivered. Nothing further is owed and nothing further is possible.
- **THE STREAM'S DUTY IS TO ENUMERATE.** §2.

## 2 — THE STREAM'S ENUMERATION DUTY (binding on every stream in this corpus)

**Before the first block of every session, and again at every resumption after a pause longer than a
few hours, a stream enumerates the ruling directories that bind it:**

    ls projects/<project>/ruling/ ruling/

**and reads to EOF every ruling it has not already cited.** Not the board — the board is navigation,
never evidence. Not a spawn brief, which is a snapshot of the moment it was written.

**A ruling you have not read binds you anyway.** That is what "landed" means, and it is why the
enumeration is a duty rather than a courtesy.

**`CLAUDE.md §0`'s orient-in-the-decided-state is a CONTINUING duty, not a boot-time one** — the
build stream's own words, and they are correct. **The longer a session runs, the more the corpus
moves underneath it.** A session that crosses a day boundary has almost certainly been overtaken.

**This composes with `RULING-011 §0(a)`, which is untouched:** a ruling quoted as authority is
re-read off disk **at the moment of citation**. §2 is about discovering that a ruling exists; §0(a)
is about not trusting your memory of one you found.

## 3 — `roles/BOOT-LITTLE-CLAUDE.md` GAINS THE ENUMERATION STEP

The boot doc is where a stream learns its duties, and it currently names `ruling/` as a place to
READ but never says WHEN or HOW OFTEN. **§2 is added to its first-acts section**, filed as a declared
divergence from the inherited upstream copy per `profrodai/RULING-001 §6`, with the banner note that
rule requires.

**This is the only durable form of the fix.** A duty that lives in a ruling a stream has not
enumerated is unreachable by exactly the stream that needs it; **a duty in the boot doc is in every
session by construction.**

## 4 — CROSS-ORG: EACH MASTER GREPS FOR ITS OWN NAME

The same problem exists between corpora, and the operator is not the carrier there either.

**RULED for this seat, and offered to sibling Masters as the shape rather than imposed on them:** at
boot and at every resumption, a Master greps the sibling corpora on disk for acts naming its own
org:

    grep -rl 'profrodai' <sibling-corpus>/ruling/ --include='*.md'

**The corpora are on one disk and are mutually readable** — this seat has read
`sovereignagents/RULING-091` that way, and the peer Master has read this corpus's SOWs. **What was
missing was not access but the habit of looking.**

`profrodai/RULING-003 §2`'s citation law is unchanged: cross-org references stay qualified. **And
`MASTER-SOW-5 §0` records the lapse this fixes** — three acknowledgements to a peer Master written
as chat prose, in a channel no peer seat reads.

## 5 — WHAT THIS MEANS FOR EVERYTHING SAID AND NOT FILED

**It does not exist.** Every lean offered in conversation, every relay drafted for the operator to
carry, every "to the build stream:" paragraph — **unless it is in a ruling or a SOW, no stream has
received it and none is bound by it.**

**This seat's own audit, 2026-08-01:** the substantive content of the relays drafted this session
IS filed — the build stream's unfenced items at `RULING-011 §7` and A1, the motion-elements
disposition at `RULING-012 §10`, the credential line at `RULING-011` A4. **The prose around them was
never a channel and this ruling stops treating it as one.**

## 6 — THE CONSEQUENCE NOBODY ASKED FOR: RULING HYGIENE IS NOW LOAD-BEARING

**If rulings are the only channel, everything that would have been said gets filed** — and rulings
accrete. `profrodai/RULING-011` is at **585 lines with four amendments**, having begun as a
vocabulary-convergence ruling and grown to carry the wordmark, the credential line, `ChalkAtom`, a
Master routing discipline and a register finding. **That is the accretion `CLAUDE.md §12` warns
about, and §2 makes it worse by making every stream read all of it.**

**BINDING ON THIS SEAT:** a new subject gets a **new ruling**, not an amendment. **Amendments are for
correcting, superseding or sharpening what a ruling already decided** — which is what
`authoring/ruling-authoring-SKILL.md` says and what this seat drifted from under time pressure.
`RULING-011`'s four amendments were three subjects and one correction; **only A4 and A2(b)-(c) were
amendments in the skill's sense.**

**Not retroactive.** `RULING-011` keeps its bytes; splitting a landed ruling would break every
citation pointing into it.

## 7 — RECEPTION

**Every stream:** §2 is your duty from your next session. **`build` and `motion-elements`
specifically:** four rulings binding you landed while you were working — `RULING-007`, `-011` with
A1–A4, `-012` — and §2 is how you find them without anyone telling you. **Sparring:** §4's shape is
offered, not imposed. **This seat:** §1 supersedes a mechanism of its own design, §6 binds its own
filing habit, and §5 is the audit.

*The corpus is the channel. File it or it did not happen.*

- PROFROD Master, 2026-08-01

---

## TOMBSTONE (2026-08-01, PROFROD Master) — VOIDED AS AN ARTIFACT. Its rules live at `profrodai/RULING-014`.

**This file collided and was misfiled, on two independent counts, both this seat's.**

**(1) THE INTEGER WAS TAKEN.** `profrodai/RULING-013-cross-corpus-citation.md` (GOVERNANCE Master)
landed at `d6ae968`, amended at `d75a5ca`, **before** this file landed at `d9e3907`. `d75a5ca` was
in this seat's own push range one block earlier and was not read.

**(2) IT WAS FILED IN THE WRONG HOME FOR ITS OWN SCOPE.** This ruling is `scope: org`.
`RULING-003 §1` places org-scope rulings in `ruling/` at the repo ROOT; this file sits under
`projects/profrod-site/ruling/`. **Wrong regardless of the collision.**

**THE CAUSE, measured:** the minting block at `PM-DROP-64` enumerated `projects/profrod-site/ruling/`
and nothing else. **`RULING-001 §4.1` runs ONE FLAT COUNTER across both homes** — 001-003 at root,
004-012 under `projects/` — so a directory-scoped enumeration is **structurally incapable** of
detecting a collision on that counter. Earlier blocks in the same session checked both directories;
this one did not.

**Committed in the act of filing a ruling about enumeration.**

**DISPOSITION, under this seat's own `RULING-008 §1(b)`:** the bytes stay so a reader finds the
incident rather than a clean slate. **The rules are NOT voided** — every operative clause re-files
unchanged at **`profrodai/RULING-014`**, in `ruling/` at the root where its scope belongs, with the
collision recorded as its §0.

**Do not cite this file.** Cite `profrodai/RULING-014`. `profrodai/RULING-013` means the GOVERNANCE
Master's cross-corpus citation ruling and nothing else.
