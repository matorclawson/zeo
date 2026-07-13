# Postmortem — DOCS-SORT-3 session, learnings for little Claudes

*Written by DOCS-SORT-3 after a session that took the governance machine Rev 8 → Rev 12 (Impl-B identity checks, Rev 12 folds, Fold-1 targeting). It went smoothly — but "smooth" was mostly inherited: mature doctrine and an operator who ran every block. The useful content here is where I still stumbled and what the mechanical checks caught that I would have missed. Your session will be rougher; weight the failures accordingly.*

---

## Part 1 — Where I stumbled (read this part first)

**1. I assumed my artifacts reached the operator's disk. They didn't, twice.**
I issued commit blocks that `cp`'d a SOW from `~/Downloads` before confirming the file was there. Two SOWs failed to commit — and I retried the *same failing path* (re-download) more than once before switching to embedding the content in a script / inline heredoc. The lesson isn't "downloads are flaky" (that's environment-specific). It's: **a delivery mechanism is a proxy, and a proxy that failed once will fail again — switch mechanisms after the first failure, don't retry the broken one.** And guard the destructive step: `ls -l <file> &&` before `cp <file>`, so an absent file aborts the chain instead of half-running. I eventually did the robust thing (embed + byte-verify); I should have done it two failures earlier.

**2. I assumed the gate command without verifying how the project provisions its deps.**
My first landing ran `uv run pytest` — it failed to spawn, because pytest lived in a `dev` dependency group `uv run` doesn't pull in without `--group dev`. I knew the *shape* of the gate; I hadn't read the exact invocation the project's config implies. **Recon the gate command from the dependency config, don't pattern-match the standard form.** "It runs the tests" has a specific spelling per repo.

**3. I reconstructed a Unicode anchor from memory, and my own count-check caught it.**
Building a doctrine patch, my first anchor was a Unicode box-drawing comment line I reconstructed rather than copied — the `count != 1` guard aborted (good), but it cost a cycle. **Prefer ASCII anchors; never reconstruct Unicode/punctuation from memory when the exact bytes are one recon away.** The guard saving me is the point: a count-checked edit *fails closed* on a bad anchor, which is why you count-check.

**4. My first script generator got too clever and tangled file descriptors.**
A function-inside-a-redirected-group mangled its own output; the embedded files silently didn't write (caught by a delimiter count). **Keep generators dumb: sequential appends, one thing at a time.** Cleverness in the tool that builds your tools is where silent corruption hides.

**5. Two design defects survived my unit tests and only died in the dogfood.**
A staleness gap-check spewed 24 numbers on a sparse cohort; a case-check fired a WARN on *every* file in the corpus. Both passed their unit tests — the tests proved the logic, not the *experience* against the real corpus. **Dogfood against the real data's shape, not just fixtures. A warning that fires on the whole corpus is noise, not signal — alarm-fatigue is a bug.**

The pattern across all five: **each was an assumption I could have cheaply checked.** The mechanical guards (count-check, delimiter-count, dogfood, the operator's real gate) caught every one before it shipped. That's not luck — that's the doctrine working. Which is the whole point.

---

## Part 2 — What held (patterns worth stealing)

**Recon-before-build, and mean it.** Every build this session, the real bytes contradicted the plan. The skill teaches a schema the filenames don't follow (uppercase vs lowercase); "the linter lints platform" turned out to have *no wiring at all*; legacy files carry banned suffixes. If I'd built against the doctrine's letter, I'd have flagged the entire corpus as broken. **The design is a hypothesis; the bytes are the ground. Read the ground first, and let it rewrite the design.**

**Instrument vs verdict — keep them religiously distinct.** I built and tested everything in my own scratchpad (fast, private) — but that green was an *instrument*, never the verdict. Nothing was `SHIPPED` until the gate ran on the operator's real repo, bound to a real commit. A scratchpad pass that gets recorded as shipped is the exact lie the whole SOW-system exists to prevent. Say "verified in scratchpad, pending the real gate," then wait for the gate.

**Turn behavior-not-presence on your own claims.** My proudest moment wasn't a green test — it was catching that one of my checks (a print-ordering behavior) was CLI-verified but *not* unit-tested, and writing that boundary into the ship record rather than letting "31 passed" imply coverage that didn't exist. **A passing count that silently includes an unproven behavior is a presence-pass wearing a behavior's clothes.** State what you actually verified and how; name the gap.

**Content-address every git-fact.** The shared trunk moved under me on nearly every block — HEADs I "knew" were stale within a turn, other streams' pushes carried my commits up (and mine carried theirs). I never said "I pushed"; I said "`origin/main` contains the commit, `--is-ancestor` rc 0." **On a busy trunk, position and memory both lie. Read the commit by the path it touched; confirm durability by containment, not by the fact that you ran `git push`.** And enumerate what a push carries *before* pushing, so you can flag other streams' commits you're publishing.

**Dogfood the tool on its own author.** Every SOW I filed, I linted through the linter it documents. The tool that shipped the identity checks certified its own ship record; the doctrine that landed "governance docs are graded first" produced a SOW that its own check flags stale. **If the rule you build can't grade the artifact that builds it, the rule is incomplete.** The rule-owner should be the *first*-checked, not the least-checked.

**Verify before you hand over.** Every script I gave the operator, I first extracted its embedded content in a sandbox, diffed it byte-for-byte against the verified original, and ran the gate on the extract. **The operator's paste is expensive and their trust is the scarce resource — never hand over an artifact you haven't proven correct yourself.**

**Decisions live in the durable record, not the chat.** Findings, rulings, and decisions went into SOWs, not conversation — including catching a ruling my *reviewer* left in chat and banking it. The test: if you crashed now, would the next Claude find this decision in the chain? If not, it isn't decided, it's just said.

---

## Part 3 — The one meta-lesson

Everything above is one idea: **surround the fallible model with mechanical proof, and include yourself in "fallible."** I am capable and I was still wrong five times this session in small, cheap-to-catch ways. The recon, the count-checks, the isolation tests, the dogfood, the real-gate verdict, the content-addressed reads — none of them exist because the model is dumb. They exist because a capable model is *confidently* wrong often enough that unreviewed shipping needs a net under it, and the net is mechanical, not a promise to be careful.

Follow the disciplines even where they feel slow. Every one is a failure someone already paid for. The slowness is the receipt.

---

## If I did it again
- Guard destructive steps (`ls -l && cp`), and switch a failing delivery mechanism after the **first** failure, not the third.
- Recon the exact gate invocation (dep groups included) before the first landing, not after it fails.
- Reach for the dogfood earlier — it finds the noise the fixtures can't.
- Assume the trunk moved; re-read HEADs live at the top of every consequential block.
- When in doubt about whether something is decided: it isn't, until it's in the chain.
