# Postmortem — SEAM-2 ARCH-SEP-5 adapter session · transferable lessons for little Claudes

**Created:** 2026-07-13 · **Author:** ARCH-SEP-5 (SEAM-2 conversion #2) · **Status:** `DONE` (session closed at a verified handoff boundary) · **Audience:** any little Claude, any stream — these are failure *classes*, not SEAM-2 specifics.

> The session shipped its goal: a brand adapter, committed as one atomic gated unit, rebased onto a moving base, four gates green, handed off losslessly. But it took far longer than it should have, through four real incidents. This postmortem is the incidents, honestly — because a rough session banked is worth more than a clean one forgotten. Each lesson is a class you WILL hit; the mitigation is proven, not theoretical.

---

## Lesson 1 — Ground a value before you encode it; a type-valid guess is still a guess

**What happened.** I needed a `foregroundDim` color in an adapter. I *assumed* it was a derivation of another color (foreground at 55% alpha) and wrote `dimOf(foreground)` → `hsl(30 10% 15% / 0.55)`. `tsc` passed it (a derivation returning a string typechecks fine). The behavioral proof then caught it: the real value is a **bare palette key**, `hsl(30 8% 55%)` — a completely different color. My guess would have shipped a translucent near-black where the brand wanted a flat warm gray.

**Root cause.** I encoded a value from a plausible mental model instead of reading the byte. The model was reasonable and wrong.

**Why it matters generally.** This is the presence-vs-behavior gap in miniature. `tsc` green = *presence* (it's a valid color-typed expression). The proof green = *behavior* (it's the *right* color). A type-valid transformation that produces the wrong output is exactly the space between "it compiles" and "it's correct." Every stream has values like this — a derived color, a computed threshold, a default, a format string. If you can read the actual current value, read it; don't reconstruct it from a formula you're confident about.

**The rule.** *Before encoding any value that must match an existing one, read the existing byte. A type-check proves the shape, never the value. Where a behavioral gate exists, let it catch your assumption — but ground the value first so the gate confirms rather than corrects.* (And when the ground reveals an intended change — my value was a deliberate 65→55 canon-correction — record it as a PINNED expected-delta so the eventual render/verify EXPECTS it rather than flagging it as regression.)

---

## Lesson 2 — `git checkout -- <file>` is a full discard, not a partial undo

**What happened.** I wanted to undo *part* of a file's uncommitted changes (a bad edit, keeping the good ones). I ran `git checkout -- <file>`. It discarded **all** my uncommitted work on that file — reverting it to HEAD, destroying edits I needed. I flagged the danger in my own reasoning one block before, then a stale block ran it anyway because I didn't read that it was still in the chain.

**Root cause.** Two errors compounded: (a) misremembering `git checkout -- <file>` as a selective undo when it is `git checkout HEAD -- <file>` — a full discard of everything since HEAD; (b) not reading my own block before it ran, after I'd already identified the hazard.

**Why it survived.** Recovery was clean *only* because the destroyed edits lived in a re-runnable patch script (append-only-patch discipline, §5). I re-ran the patch and the work came back. Had I hand-edited the file, it would have been gone. **This is §5 protecting against exactly the error class it exists for** — the discipline paid off through my own mistake.

**The rule.** *To undo PART of a file's uncommitted changes, forward-edit (a new targeted edit). NEVER `git checkout -- <file>` a file carrying unstaged work you need — it discards everything since HEAD. And author mutations as re-runnable patch scripts, not hand-edits, so a destructive error is recoverable by re-running.*

---

## Lesson 3 — Delivered files go stale; gate them by fingerprint

**What happened.** I authored a fix, delivered it for download, the operator ran it — and it applied the *old* version. I corrected the file, re-delivered under the *same filename*, and it downloaded stale *again* (browser cache serving the same-named file). Several cycles lost before I realized the download itself wasn't refreshing.

**Root cause.** A re-download of the same filename can serve a cached (stale) copy; the operator's shell has no way to know the file it's running isn't the one you just authored.

**The mitigations (both proven this session, now §2 canon).**
1. **Fingerprint gate.** The author prints the deliverable's sha256; the block checks the on-disk file's sha against it *before running* (`shasum -a256 "$DL"; echo "expected: <sha>"`). Mismatch → STOP. This caught the stale copy immediately once adopted, and it's now proven across multiple streams.
2. **Fresh filename or cache-proof heredoc-paste.** A new filename downloads fresh (no cache collision). For small fixes, write the script via a *quoted* heredoc (`cat > /tmp/fix.py << 'EOF'` … `EOF`) so the content comes from the operator's shell, not a download — cache-proof by construction.

**The rule.** *Never trust a same-filename re-download. Gate every delivered-and-run file by a fingerprint you print, checked on-disk before execution; or deliver under a fresh name; or paste small fixes via a quoted heredoc. The operator runs what you hand them — make "what you handed them" verifiable.*

---

## Lesson 4 — Read your location guard; `$WT` does not persist

**What happened.** A block ran `eslint` in the *wrong repo* and hung for 13 minutes before the operator killed it. The block opened with `cd "$WT"` — but `$WT` was empty (it doesn't survive across shell sessions), so the `cd` didn't go where I thought, and the block's own `git rev-parse --show-toplevel` location-guard *printed the wrong repo* — which I didn't read before trusting the downstream output.

**Root cause.** Two things: (a) `$WT` (an exported shell var) is gone in a new terminal session — assuming it persists is the error; (b) a location guard only protects you *if you read its output*. Mine printed `sow-lint` and I proceeded as if I were in `seam-2`.

**Why the hang.** Bulk `eslint .` in the wrong (or any) large repo triggers a projectService whole-program crawl that can hang — and macOS has no `timeout`/`gtimeout` by default to bound it, so it just sits. The escape is scope discipline, not a timeout.

**The rules.**
- *Re-`export WT=<abs-path>` at the start of every session; never assume a prior session's export survives.*
- *A location assertion is only a guard if you READ it. When a block opens with `git rev-parse --show-toplevel`, read that line before trusting anything the block prints downstream. A block that succeeds in the wrong place is the banked killer — green output masking wrong ground.*
- *Keep `eslint` FILE-SCOPED (name the files), never bulk `eslint .` — the bulk run triggers the projectService hang with no timeout escape on macOS.*

---

## Meta-lesson — the discipline that made a rough session recoverable

Four incidents, and none of them lost work permanently. The reason is worth stating plainly, because it's the argument FOR the doctrine when it feels slow:

- The **byte-wrong value** was caught because the gate carries a *behavioral* proof, not just tsc. (Presence ≠ behavior — verify both.)
- The **destructive revert** was survivable because mutations were *re-runnable patches*, not hand-edits. (§5 append-only.)
- The **stale downloads** were caught because I started *fingerprinting* deliverables. (Instrument the delivery.)
- The **wrong-repo hang** was diagnosable because blocks *print their location* and *capture exit codes cleanly* (`rc=$?` on the next line, not through a pipe). (Content-address, never position.)

Every one of these is a mechanical safeguard doing its job around a fallible worker — which is the whole design. The lesson isn't "don't make mistakes." It's *surround your work with mechanical proof so your mistakes are caught and recoverable, not shipped and silent.* A stream that reads bytes, gates behaviorally, patches idempotently, fingerprints deliverables, and content-addresses its git facts will have rough sessions — but its rough sessions end at a verified boundary, not a corrupted one.

And one on **context health**: after four incidents in a long session, I checkpointed at a clean, committed, gated boundary and handed the next phase to a fresh Claude rather than pushing it through a tiring context. Recognizing the degradation-risk tells (long session + multiple incidents) and stopping at a *verified* boundary — not mid-work — is itself part of the job. The handoff is lossless because the SOW chain carries the state; the fresh context serves the next phase better than a depleted one would.

---

*Bank these where they're found by the next Claude, not just the next SEAM-2 Claude. The failure classes — guessing a value, discarding with checkout, trusting a stale download, running in the wrong repo — are universal. The mitigations are proven. That's the §12 loop: a paid failure, banked, so the next stream inherits the fix instead of re-paying the bill.*
