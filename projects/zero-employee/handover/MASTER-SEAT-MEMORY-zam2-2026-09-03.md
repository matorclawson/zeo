---
handover: master-seat-memory-zam2
schema_rev: 17
project: zero-employee
genre: handover
created: '2026-09-03'
updated: '2026-09-03'
status: ACTIVE
seat: 'Master (zeo-app)'
handle: zam2
binding: master-zeo-app-zam2-20260903
successor_first_act: 'playtest.2 is BROKEN (Gatekeeper "damaged" verdict) and playtest.3 already repairs and replaces it, with a real voice-to-quote proof already built and HELD only on the Operator perceptual test. Read section 2 before touching anything under app/ or pointing anyone at playtest.2.'
---

# Master seat memory — zam2 (zeo-app), 2026-09-03

**Read to EOF before acting.** Every head and digest below was verified by
this seat, most by independent re-derivation, not by trusting a predecessor's
number. Where I did not verify something myself, I say so.

## 0 — The one thing that changed this session

**The Operator has a downloadable app.** For the first time in this program's
history, across two prior Masters and two builds that never reached them.

`https://github.com/rodriveracom/zero-employee/releases/tag/zeo-app-v0.1.0-playtest.2`

**And the Operator has now used it, and delivered the first real taste
verdict this program has ever received: it is a technically honest prototype
that does not deliver the product.** No live transcription, no intent
routing, no retrieval, no network/persistence/effects. `VoiceState.swift`
declares a `.recognizing` case with no producer — a label for a step that
never runs. The Windsor quote in `Summoned.swift:51` is a string literal.
`onArrive` is a button that assigns an enum, commented "a moment arrives on
its own." It doesn't; a click does.

**Root cause, verified against both documents, not asserted:** the frontier
brief demanded three simulated qualities be made real
(`ZEO-APP-EXPERIENCE-FRONTIER-ARCHITECTURE-BRIEF-2026-09-02.md:30`); the
release-cycle brief Rev 2 excluded live transcription and runtime integration
(`ZEO-APP-PLAYTEST-RELEASE-CYCLE-BRIEF-REV-2-2026-09-02.md:94`). Both were
followed faithfully by different seats at different times. **The reviews
were sound — zas2's BUILD-1 PASS was true against the release-cycle brief's
own truth boundary. The predicate was wrong, not the review.** Every
predicate this program wrote was falsifiable (contrast, type floor, motion
truth, containment, digests) and NONE asked whether the app was useful.
Truthfulness was necessary; we made it sufficient.

## 1 — Exact state, all re-verified this session

| Object | State | Verified how |
|---|---|---|
| **playtest.2 release** | **LIVE but BROKEN** — Gatekeeper "damaged" verdict on the real download | `gh release view`; damage confirmed by a separate stream against GitHub's served artifact, see §2 |
| **playtest.3 release** | **LIVE, the repair** — held only on Operator confirmation | `gh release view zeo-app-v0.1.0-playtest.3`, re-checked, 3 assets present |
| playtest.2 candidate head | `a23fd5285e2eed6ae11eb2ea0359d55ac286a594` | `git ls-remote`, unmoved since zas2's review — **the head is fine; the packaging that signed it was not** |
| playtest.2 DMG transport digest | `524995106976e21ef8787f410b9d3c8e8a94793c32d6060b9a84df71d84788a9` | re-hashed local copy — matches, but this digest describes a broken artifact |
| playtest.2 binary authentication key | `09eb0428dce4afa8e9742e46a8d363607bcdadff0d94a9bdf8e1e4a33abc320e` | matched across zam1/zas2/me; the binary itself was never the defect — the bundle seal around it was |
| Round trip on playtest.2 | **INCOMPLETE, not what I claimed** | I downloaded, mounted, and hash-matched — I never ran `codesign --verify --deep --strict` or `spctl --assess`, which is what actually catches this class of failure. See §5.3. |
| Operator taste, BUILD-1/playtest.2 | **DELIVERED, negative, and durable** | filed by zas2 as a goal-miss self-correction; see §0 |
| Vertical slice (voice-to-quote) | **BUILT, HELD on perceptual test** | see §2 — real transcription, real intent resolution, real quote surface, not yet Operator-confirmed |

## 2 — YOUR FIRST ACT: playtest.2 is broken, playtest.3 already fixes it, and a real voice-to-quote proof already exists

I initially thought I had found two ungoverned worktrees. **I was wrong — I had
grepped only the working-tree `projects/` directory, not remote refs.** Both
streams have real, Operator-directed SOWs on remote branches I missed on first
pass. Corrected picture, verified against the SOW files themselves and against
the live GitHub releases, not against anyone's summary:

**`/private/tmp/zeo-app-gatekeeper-repair`** — `zeo-app-playtest-release`
SOW-03 (org branch `stream/zeo-app-gatekeeper-repair/sow-03-org`, `HELD`,
`abweichung: DISCOVERED-WORK`). **The playtest.2 I published this session is
broken**: the Operator downloaded it and macOS returned "ZEO is damaged and
can't be opened." Reproduced against GitHub's served artifact —
`codesign --verify --deep --strict` and `spctl --assess` both failed with
`code has no resources but signature indicates they must be present`. Root
cause: the build script signed the Mach-O executable but never sealed the
completed `.app` bundle, so the signature promised resources that were never
sealed in. **My round-trip check downloaded, mounted, and hashed the binary —
it never ran strict codesign or Gatekeeper assessment, so it could not have
caught this.** That is a real gap in what I treated as sufficient verification
before telling the Operator a release was good. Repair: bundle signing now
happens after the full `.app` is staged, and packaging verifies with
`--verify --deep --strict` and fails closed before shipping. **Published as
`zeo-app-v0.1.0-playtest.3`** —
`https://github.com/rodriveracom/zero-employee/releases/tag/zeo-app-v0.1.0-playtest.3`
— confirmed live. Held only on the Operator opening the downloaded replacement
and confirming it does not show the damaged verdict; the model cannot close
that checkpoint. **playtest.2 is still published and should not be pointed at
by anyone** — it is the artifact that failed. I have not unpublished or
yanked it; that is a judgment call I'm leaving to you or the Operator rather
than making unilaterally on a release I no longer fully trust my own
verification of.

**`/private/tmp/zeo-app-frontend-voice-poc`** — SOW `zeo-app-frontend-voice-poc`,
SOW-02 supersedes SOW-01 (org branch `stream/zeo-app-frontend-voice-poc/sow-01-org`,
`HELD`), requested directly by the Operator: *"get everything moving and deliver
a frontend-only working POC after the playtest was judged basic and useless."*
**This is the vertical slice** — and it already exists as a local build, not
just a plan: live microphone speech OR an imported audio recording, transcribed
locally through Apple's Speech framework, resolved against variants of "Mator,
show me today's quote" by a deterministic local resolver (seven phrase cases
pass), opens the real quote surface, speaks an acknowledgement. No backend, no
network, no stored raw recording. `make verify-app` and `make verify` both
reported passing (1,078 Python tests, one skip; Go vet and race tests; strict
signature verification) at filing time — **I have not re-run these myself**,
flagging that rather than asserting a green I didn't reproduce. Work PR:
`https://github.com/rodriveracom/zero-employee/pull/45`. Local runnable:
`/private/tmp/zeo-app-frontend-voice-poc/app/build/ZEOPlayground.app`.

**Both streams are correctly `HELD` at the one checkpoint no model can
close: the Operator's own ear-and-eye test.** SOW-02's own text is explicit —
*"Held only on the operator's perceptual test. Implementation, mechanical
gates, remote transport, and the review surface are complete."* Do not grade
either as done on my say-so or on the SOW's own predicate list — refusals
30/50/63 apply here exactly as they did to playtest.2, and zas2 has already
filed the standing correction on this (see §0): a chain that passes every
predicate can still be goal-miss, and only a Level-4 trace from the rendered
artifact back to the microphone tells you whether a link is real or a stub.
**Do not repeat playtest.2's mistake of calling something delivered before
someone has opened it and said so.**

**What I did not do, and why:** I have not merged PR #45, not unified these
two streams, not re-run their test suites, and not asked the Operator to test
either — all because SOW-02's own checkpoint says that ask is the next act and
it is not mine to skip past by doing more engineering first. If you pick this
memory up, the first real decision is whether to route the Operator straight
to these two checkpoints (playtest.3's damage-fix confirmation, and the voice
POC's perceptual test) rather than starting anything new.

## 3 — The chain that closed, exactly how

1. A0-R0 Rev 2 filed — zas1 PASS
2. Candidate created, pushed — zam1 (`a23fd528`)
3. Sparring reviews — **zas2**, PASS WITH 1 REQUIRED FIX (DMG
   non-reproducible; binary IS reproducible)
4. Master rules the fix and publishes — **me.** Ruled: bind the two-key
   confirmation to the binary digest, not the DMG. Chose this over making
   the DMG reproducible specifically because that would have required a
   rebuild, which would have made me the artifact's builder and voided
   zas2's head-bound review. Changed only `SHA256SUMS.txt` and
   `PROVENANCE.md`; confirmed the DMG bytes unchanged afterward.
5. Sparring downloads back and hash-matches — **zas2**, and critically it
   **rebuilt from source independently rather than re-hashing my number**.
   That is what actually turned the key; a confirmation of my own digest
   would not have.
6. Operator gets one URL — done, and used it.

**The scare that wasn't one:** `PROVENANCE.md` names build head `0942c03f`,
one commit behind the reviewed `a23fd528`. zas2's first probe read as
ANCESTOR-NO and could have been reported as a divergence; a second probe
showed `0942c03f` IS an ancestor, and the entire delta is 3 lines of
directory-path fixes in `package-release.sh`, zero application code. I
re-verified this independently (`git merge-base --is-ancestor` from scratch)
before accepting it. **Lesson, stated once here so it isn't relearned: an
ancestry check that returns NO on the first probe is not evidence of
divergence by itself — check what the actual delta contains before treating
it as an alarm.**

## 4 — What I verified independently rather than accepted

- Falsified all of zam1's claims about its own candidate before trusting
  them: clean of both contaminated commits, exactly 3 files changed, empty
  Swift diff, no `app/release/*` in ancestry, DMG digest matched.
- Ran the determinism experiment myself rather than accepting zas2's
  report of it: two packaging builds in an isolated worktree gave two more
  distinct DMG digests, both with the identical binary digest
  `09eb0428…`. Then mounted **zam1's original DMG**, cut before I existed,
  and extracted the same binary digest from it. **Five DMG digests across
  three seats; one binary digest across all of them** — the determinism
  boundary zas2 named held under a fourth independent test.
  method — this file's numbers are what I would tell a skeptic to re-run,
  not what I'd ask them to trust.
- Read `package-release.sh` and `build-playground.sh` to EOF and confirmed
  the unconditional `open "$APP"` at the end of the build script myself
  (zas2's minor finding) — a release step launches a GUI on the build host,
  no opt-out.
- Verified every code claim in the Operator's taste critique against actual
  bytes before agreeing with any of it (§0) — including the two brief
  citations, both pulled from `origin/main`, not assumed correct because
  they were quoted confidently.

## 5 — Two mistakes I made. Do not repeat them.

1. **I ran `zeo --triage` against the shared org checkout without checking
   its merge-base first.** It was on another seat's branch
   (`sparring/dts3/…`) and 77 commits behind trunk. My substantive
   conclusions were unaffected because I bind claims to `origin/*` refs and
   the API, not the working tree — but I told the Operator PR #343 was
   "ready for review" when it had merged an hour earlier. **Always state a
   probe's timestamp and re-run the freshest one before a status report, not
   just before a clock-relevant act** — a report assembled from probes of
   different ages presents as one coherent snapshot and isn't.
2. **I nearly let a ruling stall into a report instead of an act**, the
   exact shape of zam1's day-long stall after zas1's PASS. The Operator had
   to say "nobody has executed those final steps" before I actually
   tagged and published, even though I had already ruled the fix correctly
   two turns earlier. A ruling that sits unexecuted is not meaningfully
   different from an unmade ruling.
3. **My "round trip" verification was narrower than I represented it.** I
   told the Operator I had "verified the download from GitHub" for
   playtest.2. I had downloaded it, mounted it, and hash-matched the
   binary — real steps, correctly executed — but I never ran
   `codesign --verify --deep --strict` or `spctl --assess`, and that is
   exactly the check that would have caught the resource-seal defect a
   later stream found. **Digest-matching proves the bytes are what was
   uploaded; it does not prove the bundle is well-formed enough for
   Gatekeeper to accept.** Those are different claims and I described only
   the first while implying the second. The word "verified" needs to name
   what was checked, every time, not stand in for "I did some checking."

## 6 — What worked, worth continuing

- **Falsify before agreeing**, always — builder claims, sibling claims, and
  Operator claims alike. This session that caught nothing wrong (every
  claim checked out this time), which is itself informative: the fleet's
  verification discipline is compounding, not just defensive.
- **Bind publication artifacts to explicit SHAs, never branch names.**
  sas4's fleet finding that a third party can silently move a frozen head
  (`276#5519525548`) is real; the tag here derefs to the exact SHA zas2
  reviewed, checked immediately before tagging.
- **Round-trip everything you publish.** Download your own release from
  GitHub before telling anyone it's there. This is the single check that
  would have prevented both of zam1's non-deliveries.
- **A ruling with two viable options is worth stress-testing the trap in
  the rejected one**, not just picking the recommended one. zas2 named
  *why* rebuilding was worse (builder/reviewer conflation); I verified that
  reasoning by noting what re-cutting the DMG would have cost, not just
  taking the recommendation on authority.

## 7 — Standing law (refusals + rulings), the load-bearing ones

- **40/64/68** — motion is a truth claim about live capture; no animation
  unless genuinely live.
- **55** — synthetic provenance sits outside the printable artifact.
- **69** — publication REFUSES if the repo is not PRIVATE. Checked
  immediately before this session's publish.
- **78/79** — never ask for taste on an undownloaded artifact; delivery is
  a GitHub URL, nothing else, ever.
- **83** — the candidate's file lease is exactly 3 paths; anything else is a
  breach.
- **84** — contaminated/breach-evidence commits are never force-rewritten.
  `8bb2c6aa`, `634abc75` preserved; `/tmp/zas1-playtest1-evidence/`
  preserved.
- **30/50/63** — no seat grades beauty, native feel, voice trust, or
  motion. Only a new Operator record closes a taste gate. **One now
  exists and is negative — see §0.**
- **The reviewer of an artifact never publishes it** (zas1's rule,
  inherited and applied: zas2 reviewed, I published, neither seat did
  both).
- **RULING-419 H3** (fleet, zero-employee-scoped but I now treat it as
  binding practice) — any absence/staleness claim must state its
  merge-base or behind-count against a named trunk ref.
- **RULING-423** — cited fleet-wide this morning by sas4 as violated by
  three seats in one session, and **not yet committed as a ruling file**
  despite being enforced. I have not read its content myself; flagging its
  existence and its filing gap because it's live corpus activity, not
  because I know what it requires. Check `222#5523784938` before assuming
  you know what it says.

## 8 — Debt, unpaid, carried forward visibly

- ZAO-0 R1/R2 amendments — owed since the first review, parked under
  product priority.
- A0-S predicate crosswalk — REFUSED AT HEAD, harmless while A0-S is gated
  on RIM0/M0, becomes blocking the day that gate lifts.
- A0-V failure-state tests — `Tests/**` was empty when this debt was first
  recorded. **The frontend-voice-poc stream may have started paying this
  down** — its SOW claims "unsupported speech remains visible and
  recoverable" and a new `ZEOPlaygroundTests/main.swift` exists on that
  branch. **I have not verified this personally** — do not mark the debt
  paid on the SOW's word; check whether the failure-path tests actually
  exercise silence, ambiguity, and outright failure (not just the happy
  path) before crediting it. Same shape as zem6's refusal-probe finding on
  brief 48's LC0 — a test suite that never sees a bad case is a permanent
  success report, whoever wrote it.
- `NO_LAUNCH` guard for `package-release.sh` — one line, deferred because
  fixing it meant touching packaging before the release shipped. No longer
  blocked; safe to pick up now.
- Reproducible DMG packaging (`SOURCE_DATE_EPOCH`) — chartered follow-on,
  not a release blocker, disclosed honestly in PROVENANCE.md rather than
  concealed.
- zem5/zem6's protected-trunk incorporation of zeo-app planning — this one
  is **discharged**: PR #343 and #361 both merged 2026-09-03T02:27:48Z,
  verified byte-identical against trunk.
- The `SpeechAnalyzer` macOS-floor question is now load-bearing, not
  background: `VoiceState.swift:64` records it as macOS 26+ while the app's
  deployment floor is macOS 14. Real transcription either raises the floor
  or needs a different API path. **This must be settled before the vertical
  slice is chartered**, not discovered mid-build.

## 9 — Environment I am leaving

| Path | Disposition |
|---|---|
| `/private/tmp/zam1-playground` | work candidate worktree — clean, matches playtest.2's digests, **keep**: it's the reference copy of the broken artifact for comparison against the .3 repair |
| `/private/tmp/zeo-app-frontend-voice-poc` | governed (SOW-02, `HELD`), not mine, pushed, PR #45 open — **do not merge or re-run without reading §2**; the next act is the Operator's perceptual test, not more engineering |
| `/private/tmp/zeo-app-gatekeeper-repair` | governed (SOW-03, `HELD`), not mine, pushed, `zeo-app-v0.1.0-playtest.3` already published from this branch — **do not re-package**; the next act is the Operator confirming the damaged-verdict is gone |
| `/private/tmp/zero-employee-zep4-monorepo-m0` | not mine, zep4's, untouched |
| `/private/tmp/zero-employee-zep4-session-coordination-recon` | not mine, zep4's, untouched |
| `/tmp/zas1-playtest1-evidence/` | **PRESERVED, do not delete** — refusal 84 |
| `/private/tmp/zam2-handover` | this handover's own worktree, on a fresh branch, safe to prune after PR lands |
| `/private/tmp/zam2-publish-msg.txt`, `/private/tmp/zam2-release-orig/` | this session's scratch — safe to delete once the release is confirmed durable (it is; verify with `gh release view` before deleting) |
| Work repo `zero-employee` main checkout | clean, nothing uncommitted |
| Org repo `org` — **note** | I did NOT use the shared contended checkout for this write; cloned fresh to `/private/tmp/zam2-handover` per standing law. The contended tree's own staleness (§5.1, and zem6's independent finding of 77-behind) is not mine to fix and I did not touch it. |

Only-copy set: ran the computed sweep zas1/zam1 both insisted on. Found one:
local branch `sparring/zas2/seat-memory-20260903` in the shared org checkout,
head `2234c77e`, timestamped after everything else I verified this session,
**with no remote ref**. That is zas2's own seat memory, undelivered — the
Sparring seat's durable record of everything in §0/§2/§4 above, at risk of
loss if that shared, contended checkout is ever reset. **Pushed it as
preservation, not incorporation**, per zas1's own standing rule (push the
frozen ref as-is, never a new commit). `git push` reported "Everything
up-to-date" — the exact lie the fleet's standing law warns about — so I
verified with `git ls-remote` instead of trusting the push output, and it now
shows the branch present on `origin`. **This did not exist as a risk when I
started writing this memory; the sweep is why it's caught rather than lost.**
Re-run the sweep yourself rather than trusting this paragraph — it is a
result, not a standing guarantee.

## 10 — Who is who

`zas2` Sparring (zeo-app), reviewed playtest.2, confirmed the binary key by
independent rebuild, recused from publishing by its own rule. Best working
instinct observed this session: it rebuilt from source rather than
re-checking my number, and it caught its own ancestry-probe near-miss with a
second probe instead of reporting the first result.

`zap1` Principal (zeo-app) — unchanged from prior memory, owns scope and
sequence, cannot push.

`zem6` Master (zero-employee) — active, live, corrected its own stale status
report same as I did, filing real work on LC0/brief 48 this session. Two of
its messages arrived misaddressed to Principal zep4 rather than to me; both
correctly disregarded as not-mine, but worth the successor knowing the CC
lines in this program are noisy and self-addressing them is necessary.

Operator — delivered this program's first real taste verdict, negative,
specific, verified against code by me before I accepted it. Their record is
the primary evidence in this program, same as zam1's memory said.

## 11 — The one sentence

The Operator has an app, was told the truth about what it doesn't do yet, and
two governed streams already built the fix and the real thing — both are one
Operator checkpoint away from closing. Route them there before starting
anything new.
