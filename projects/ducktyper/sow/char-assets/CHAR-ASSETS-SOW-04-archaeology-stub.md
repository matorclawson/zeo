---
sow: char-assets
project: ducktyper
rev: d
n: 4
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: "3"
status: HELD
lifecycle: HANDOVER
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 786771491d9015e13d58aceb8dd4e8133a308016
last_head_work_repo: 786771491d9015e13d58aceb8dd4e8133a308016
issue_first: true
carry_forward:
  - "Priority: SECOND, after DEP-LINT, before acting (CHAR-ASSETS-SOW-01-charter-cast-production-system.md:31-32) — sequencing claim dropped without citation or supersession in SOW-02; dep-lint itself is also still pre-build (status FINDING as of this session's `zeo --locate dep-lint`), so if this sequencing rule still binds, char-assets' spike-1 build is gated behind a stream that has not started either (CHAR-ASSETS-SOW-03-archaeology-recon.md s3b, s3e)"
  - "Puppet-spec package home (@sa/assets vs @sa/core) — RULING-022 s2(d) explicitly defers this to the rig spike's own recon bytes, posed as RULING-REQUESTED at that point, 'not ruled blind' — still open, still correctly not decided (CHAR-ASSETS-SOW-02-agent-boot-and-recon-plan.md:71-72,90-92; RULING-022 s2(d))"
  - "Amendment A1's specific pre-spike-1 reading instruction (read SPARRING-CATALOG-EXPOSITION-PROPS-01.md and its companion prompts pack BEFORE spike 1; priority HANDS/PROFILE/BACK, prop-holding via separate overlays) — named only as a category reference in SOW-02, never carried into `next_three_acts` as a concrete act (CHAR-ASSETS-SOW-01-charter-cast-production-system.md:82-83 vs CHAR-ASSETS-SOW-02-agent-boot-and-recon-plan.md:63-64,24; found at CHAR-ASSETS-SOW-03-archaeology-recon.md s3b)"
  - "The charter's FIRST RECON BLOCK itself (bundle-weight raster-in-SVG check, quackster 4-vs-11 file count, LOCATE SVG-CENSUS-02/SVG-DRILL-01) — never actually run in this chain; SOW-02 states plainly 'no work_repo bytes have been touched' (CHAR-ASSETS-SOW-02-agent-boot-and-recon-plan.md:85, restaufwand steps 2-4 at line 94-101). NOTE: an out-of-band Explore-agent pass this session (2026-08-17, not part of this stub's own chain-archaeology scope and not filed as a chain rev) found live numbers matching the charter's own framing almost exactly — quackster: 4 physical SVG files (default, mouth-closed, mouth-mid, mouth-wide) backing 3 real variants + default, against 14 typed QuacksterVariant values in QuacksterTypes.ts, 11 of which alias to quacksterDefault with an explicit `// TODO` in QuacksterRegistry.ts — confirming the charter's '4 vs 11' framing on current bytes. All character SVGs under packages/assets/src/assets/ embed base64 raster (108/108 files matched `data:image`), corpus size ~285MB (profrod 245M, mator 36M, quackster 4.0M), confirming the charter's bundle-weight concern as real and larger than its own '~50MB' estimate. This finding is recorded here as a pointer for whichever seat next runs the recon formally — it is not itself the charter's FIRST RECON BLOCK filing, which per RULING-022 must land as its own ledger claims with runnable checks, not prose in a stub's carry_forward."
ledger:
  - claim: board-visible-stub
    state: FINDING
    commit: self
    check: "zeo --board | grep char-assets"
    gate: "none — stub filing, no code-landing gate applies"
---

# STUB — char-assets (RULING-241 archaeology)

**What the chain was:** a 4-file (now 5, with this stub) ducktyper stream chartered by
RULING-022 to run a three-spike ladder (trace, rig, generation) building the cast's
production system — puppet specs, anchor sheets, an asset registry — as engine MECHANISM
with the existing cast (Quackster/Mator/ProfRod) as tenant DATA (RULING-053 s2, RULING-062
s2(a)). True birth order (git birth-commit, filenames and the 2026-08-02 restructure commit
lie about it): `Charter-CHAR-ASSETS-three-spike-ladder.md` (2f25300, 2026-07-18) →
`CHAR-ASSETS-SOW-01-charter-cast-production-system.md` (36e85ed, 2026-07-24) →
`CHAR-ASSETS-SOW-02-agent-boot-and-recon-plan.md` (cc74296, 2026-08-07) →
`CHAR-ASSETS-SOW-03-archaeology-recon.md` (2026-08-16, the RULING-241 recon this stub
pairs with). Full extraction with citations in the sibling RECON,
`CHAR-ASSETS-SOW-03-archaeology-recon.md` — 4 files read to EOF, every citation
grep-verified that session and re-spot-checked this session.

**Why HELD, not CLOSEOUT/BLOCKED/STALE:** the chain's own tail (SOW-02, `status: DESIGN`)
states plainly that no work_repo bytes have been touched and the charter's FIRST RECON
BLOCK has not yet run, and names concrete unstarted next actions addressed to "whichever
seat next has ducktyper access" (`CHAR-ASSETS-SOW-02...md:58,104-105`: provision the
work_worktree, run the FIRST RECON BLOCK, then pose the puppet-spec-home question on the
resulting bytes). This is a CHOSEN wait on a specific, named next act — not an external
obstruction (BLOCKED), not a reached endpoint with nothing left owed (CLOSEOUT), and not
aged-out-of-relevance (STALE: the chain is current, `schema_rev: 17`, and its recon items
are still exactly what the charter asked for on 2026-07-18). `zeo --inbox char-assets`
confirms 0 open/answered/resolved/by-supersession — nothing here is awaiting a ruling
either; it is awaiting the next act itself, which is why HELD (a chosen wait on sequencing)
is the correct RESTING value rather than any of the other three.

**A ruling-check this session, per operator correction:** grepped
`projects/ducktyper/ruling/*.md` for `char-assets` (one hit: RULING-022) and read
RULING-022, RULING-033, RULING-053, RULING-083, RULING-084 to EOF for anything that
disposes of char-assets' actual scope beyond incidental mention. None forbids the charter's
own spike-1 plan or orders a different one. RULING-033 s2 lists char-assets as queued
behind EP01 shipping — EP01 has since shipped (RULING-083 s3(a): "EP-01 shipped
2026-07-21"), so that gate is lifted, not a live block. RULING-053 s2 and RULING-062 s2(a)
supply the MECHANISM/TENANT boundary the charter already carries (SOW-01 section B) — design
constraint, not a fence. RULING-084 s3 routes the exposition-props catalog to char-assets as
charter feedstock and reserves the first-spike UNIT CHOICE and all canon names to the
operator (s3(c)) — confirming that even once this stream resumes building, the concrete
unit and its name are not this seat's or any Claude's to pick. No standing ruling forbids or
substitutes for the charter's FIRST RECON BLOCK; per RULING-241 s3, whether to actually
pursue spike 1 now is a separate charter/intake question, not something this archaeology
program authorizes or this stub decides.

**No new capability was built and no fixture was rendered this session.** An earlier framing
of this session's task (spawn message, before the operator's correction) asked for a new
fixture episode proving new char-assets capability with a real rendered .mp4. That framing
conflicts with RULING-241 s2/s3: this stream's current, correct act under the archaeology
program is exactly the RECON+stub pair (already filed as SOW-03 + this SOW-04), and s3
explicitly reserves "whether any recovered idea is PURSUED" to "a charter question, priced
by the ratchet, opened by intake" — not something a recon/stub session self-authorizes. No
fixture episode, render, or engine code was written or committed this session; the only
change is this stub's own filing.

**Where the recon is:** `CHAR-ASSETS-SOW-03-archaeology-recon.md`, same dir, 3 files (the
charter + SOW-01 + SOW-02) read to EOF, every citation grep-verified.

## Channel audit
All decisions and findings this session are filed in this SOW; none discussed only in chat.
The mid-session correction from the coordinating Master (first narrowing the brief to a
ruling-check, then fully superseding it with the RULING-241 stub requirement) is recorded
here as the reason this session's deliverable is a stub, not a build.
