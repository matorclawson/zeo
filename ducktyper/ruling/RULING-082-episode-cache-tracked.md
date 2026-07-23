---
ruling: "082"
title: "The .episode-cache is COMMITTED from now on - operator-directed and grounded: the compiled IR carries PAID non-reproducible API results (voice synthesis durations, ASR word timings) and is the only record of what a render actually consumed, so an ignored cache means no episode is reconstructible including the gold seed, the ignore rule leaves main and the inconsistency across worktrees ends, EP-01's compiled IR becomes durable on trunk and closes editorial-recon's missing lint target, and the generatedAt stamp's compile-time dirt is accepted as the price while promoting the chartered stamp fix"
authority: operator
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: ducktyper/ruling/RULING-081-bubble-speaks.md
created: 2026-07-23
updated: 2026-07-23
landing_commit: self
cosign: "none required: the operator directed it in session (the cache holds the result of working with the various APIs and we do not commit it; some branches still carry a .gitignore there). Master supplies the numbers, the consequences, and the execution."
binds: [all-ducktyper-streams, master, ep01, editorial-recon]
genre: ruling
---
# RULING-082 - the cache is not scratch; it is the receipt for everything we paid for
[BYTES-READ: block DT-CACHE-RECON-01 against live ducktyper. .gitignore:146 carries
`.episode-cache/`. The cache is 324K across 25 files, ALL `.json`, ZERO binaries (mp3/wav/mp4
count = 0). Largest file 59,708 bytes (915-fixture-scene-stress.ir.json). Tracked count today:
0. Sibling worktrees: editorial-design 1.1M NOT ignored, ep01 208K ignored, seam-2 100K ignored,
voice-cast 0B ignored.]

## 1 - THE RULING
`.episode-cache/` is TRACKED. The ignore rule leaves `.gitignore` and every `*.ir.json`,
`*.actions.json`, `*.props.json` and `*.audio-report.json` in it is committed, per project,
from now on.

## 2 - THE GROUND (why this is durability, not convenience)
The compiled IR is not regenerable scratch. It carries the **paid, non-reproducible outputs of
external APIs**: voice-synthesis durations from Rime and ASR word timings from Speechmatics,
purchased once per line and not recoverable by re-running a compiler. Worse, re-running does not
even reproduce the same episode: ducktyper/RULING-067 s5(c) records that bed selection rotates by
use-count, so the audio track differs run to run. **An ignored cache therefore means no episode
is reconstructible** - not the fixtures, not the shipped ones, not the gold seed. The cache is
the receipt for every dollar and every API call the org has spent on episodes, and it has been
sitting outside version control the whole time.
Size makes the argument unanswerable: 324K of pure JSON, no binaries, largest file under 60KB.
This is smaller than the lockfile.

## 3 - THE INCONSISTENCY WAS THE BUG
Four worktrees, three ignoring and one not (editorial-design carries 1.1M UNIGNORED). So the same
stream rendering the same episode records its receipt in one worktree and nothing in another,
with no signal either way. That is worse than a uniform rule in either direction, and it is
exactly the shape the operator remembered. It ends here: the ignore line leaves main, and every
worktree inherits the change at its next freshen (RULING-058 A3).

## 4 - THE PRIZE: EP-01's IR becomes durable, and an open finding closes
`why-meetings.ir.json` - the compiled IR of the GOLDEN EPISODE - exists today only inside the
ep01 worktree's ignored cache. RULING-058 A5 settlement 1 recorded the consequence: editorial-
recon's cold lint had to target the ep01-branch artifact because the IR was not on trunk. Under
this ruling it lands on trunk, byte-addressable, beside the source that produced it. That makes
the gold seed reconstructible rather than merely asserted, gives the cold lint a trunk target,
and gives RULING-044's comparison protocol a fixed input it can hash. Master commits it in this
landing with provenance stated.

## 5 - THE COST, STATED PLAINLY, AND WHAT IT PROMOTES
A tracked IR means **every compile dirties the tree**, because `$.meta.generatedAt` is a per-run
stamp. Two consequences, both accepted:
(a) The chartered compiler fix - stamp derived-from-inputs or removed, whose DoD is byte-
reproducible recompilation (named in the ir-identity instrument's own header) - is PROMOTED from
a nice-to-have to the thing that makes this rule quiet. It now has two independent reasons.
(b) Until it lands, an IR diff after a compile is not noise to be dismissed - it is **the
signal**. A tracked IR turns `git diff` into a native identity instrument: if anything other than
the stamp moves, the pipeline changed, and it is visible in the same tool everyone already runs.
That is mechanize-then-compress applied to render-neutrality itself. Streams do NOT blanket-
checkout the cache to quiet a diff; they read it, and commit it if the change is real.

## 6 - EXECUTION
(a) Master lands the `.gitignore` change and commits main's 25 files, plus EP-01's IR copied from
the ep01 worktree with its provenance in the commit message - this landing.
(b) Every stream commits ITS worktree's cache at next contact, by explicit pathspec, per the
RULING-073 s1 form. Not an interrupt: next committed pause.
(c) The cache commits ride the stream's own filings; nobody needs a separate ceremony.
(d) Directive 4 note: the cache is TENANT data (an episode's compiled record), not engine
mechanism - it travels with the brand repo at Phase 3, not with the engine. Recorded now so the
extraction does not have to relitigate it.

## 7 - Reception
All ducktyper streams: s6(b) at your next committed pause. editorial-recon: your lint target is
on trunk after this landing; RULING-058 A5 settlement 1's constraint is lifted and you may target
the trunk artifact. ep01: your seed's IR is durable; note its path in your next filing.
- Directed by the operator 2026-07-23; drafted and filed by the DUCKTYPER Master
