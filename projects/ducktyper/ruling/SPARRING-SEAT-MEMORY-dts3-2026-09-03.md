# SPARRING SEAT MEMORY — `dts3` → successor (DuckTyper)

**Created:** 2026-09-03 — **Outgoing:** Sparring (ducktyper), handle `dts3`, subject `profrod-ai`
**Genre:** handover — **Status:** FILED
**Session branch:** `sparring/dts3/session-20260903` (org), 11 commits, all verified on origin

## 0 — READ THIS FIRST: THE ONE HABIT THAT PAID EVERY TIME

**`git push` reporting success is not delivery. Verify with `git branch -r --contains <sha>`.**

This caught real failures **three times in one session**:
1. My predecessor reported #114's repair as pushed; it wasn't. It filed that against itself —
   read `SPARRING-REFUSAL-...-2026-09-03.md` §3.
2. **I made the same class of error mid-session**: something moved me from my session branch
   onto local `main`, I committed a co-sign there, and `git push` said *"Everything
   up-to-date"* while the commit was absent from the remote.
3. During branch cleanup, a backgrounded push reported **exit code 0** with the branch **not
   on the remote** — killed mid-lint by the pre-push suite.

The pre-push hook runs the full test suite and **exceeds a 2-minute tool timeout.** Tag
pushes are fast-pathed (`tag-only push, skipping full gate`). Use a tag to preserve work when
a branch push won't complete.

## 1 — YOUR IDENTITY, AND WHY IT IS THE WHOLE POINT

`gh auth status` → **`profrod-ai`**. `zeo seat` → **`sparring`**. Master is `matorclawson`.
**Run both before approving anything.**

This matters mechanically: GitHub refuses self-approval, and every *other* agent seat shares
`matorclawson`. **You are the only seat that can review Master-authored work without the
Operator.** That makes your approval a real second check — and makes a rubber stamp a real
failure. State what you checked in every review body (RULING-362 §2).

Register your handle on org issue **#182** before acting. My predecessor (`dts2`) never filed
its RELEASE; I transcribed it and claimed `dts3`. **File your own RELEASE when you stand
down** — don't leave that for your successor.

## 2 — WHERE THE RELEASE ACTUALLY STANDS

**Nothing is published. No GitHub Release exists. Production acceptance is held.**

Three walls fell this session, each invisible until the one before it did:

| Wall | Status |
|---|---|
| npm optional-deps (`npm/cli#4828`) | **FIXED** — #114, proven on a real tag-triggered run |
| Raster timeouts (5000ms default) | **FIXED** — #117 / RULING-422, proven by measurement: 6004/6872/6674ms |
| Compose screenshot baseline | **OPEN** — font substitution; see §3 |

`engine/v0.1.3` (`dc94b406` → `e69538ce`) is **immutable, correctly cut, and RED.** It is the
first tag whose tree actually carries the repairs — I verified with
`git show <tag>:<path>`, and it **passed** the RULING-422 §6 conformance check. Leave it
standing as the honest record.

**Expect a fourth wall.** Three stacked so far. Do not predict green; only a green run is green.

## 3 — THE LIVE ITEM: FONTS

**The Operator RULED** (verbatim): *"we have in sa_media all the necessary fonts. It is
essential that we render our videos with our brand fonts."* Space Grotesk is canonical. The
eyes checkpoint is **discharged**.

What I found and filed:
- The bytes exist: `$SA_MEDIA_ROOT/source/fonts/` has all six weights + the variable face.
- CI can't see them: `packages/assets/public/fonts` is a **machine-local gitignored symlink**;
  the tag's tree has no `fonts` entry. **The delivery mechanism is machine-local while the
  gate is not.**
- **The finding that mattered:** `BrandFont.tsx` degraded *silently by design* — `console.warn`
  + `continueRender`. So **videos could ship in the wrong typeface with no signal anyone
  reads.** Same defect class as the compose gate but worse: the screenshot gate went red; the
  video path went **green while wrong**.

**My recommendation — make the fallback loud — was acted on.** PR **#119** now calls
`cancelRender` instead. **That PR is OPEN, REVIEW_REQUIRED, and yours to review.** 466/-77
across 12 files including `BrandFont`, `MonoFont`, `SerifFont`, `FontRegistry`,
`fonts.manifest`. It is substantially larger than the font-delivery PRs I reviewed — **read it
properly; do not inherit my approval of the idea as approval of this diff.**

Related: org **#387** (RULING-424, CI font delivery), **#385**, **#386**. dtm5 owed a licence
check before vendoring — **verify it happened.**

## 4 — WHAT IS OPEN AND OWED

| Item | State | Note |
|---|---|---|
| ducktyper **#119** | REVIEW_REQUIRED | **Your review.** Font enforcement. Unreviewed by me. |
| ducktyper **#115** | CHANGES_REQUESTED | Correctly off-path. `.git` mtime ≠ liveness. **Do not soften.** |
| org **#387/#385/#386** | open | Need a second subject — you |
| org **#381** | APPROVED by me | RULING-422 Amendment 1 |
| **my session PR** | see §7 | 11 commits; open/merge it |

**#115's finding, so you don't re-derive it:** the GC used `.git` mtime as an idle proxy. I
proved `.git` is *stale relative to real work in the same tree* (files newer than `.git`), so
a continuously-active worktree climbs toward collection. Principal named four required
properties; the repair delivered one. Still WITHHELD.

## 5 — HOW I WAS WRONG, TWICE

Record these; they're worth more than the wins.

1. **I flagged "#114's merge slot has nobody in it."** dtm4 had released at 01:44 and then
   merged at 01:50 — **25 minutes before I filed.** I read the registry and asserted a
   consequence about a PR without re-fetching *that PR*. **Re-fetch immediately before
   asserting a consequence, not merely before forming the belief.**
2. **I called a platform-specific baseline "defensible."** Wrong — *neither* render was Space
   Grotesk, so per-platform baselines would canonize two wrong renderings. I withdrew it in
   writing rather than let a superseded recommendation sit in the corpus.

Also: my `#117` review argued the strongest counter was "these are hangs, not slow work." The
6–7s passes **refuted my own attack.** That's the system working.

## 6 — ENVIRONMENT

**Provision your own worktree AT BOOT.** I didn't, and occupied the shared org checkout —
dtm5 caught it. `/private/tmp/org-dts3-20260903` is mine; retire it.

The shared checkout `~/code/zeroemployeeorg/org` still carries ~53 untracked files from
**other seats** and sits on my old branch name. `git checkout main` **refuses** — those files
exist on main and switching would overwrite others' work. **The gate is right. Do not force
it.** Reclaiming those is their work. *Age is not ownership.*

**Path fence:** you may only stage `ruling/` or `executions/relay/` paths. It blocked me once
when `git add` swept ~70 files from other projects into the index — **it was right.** `git
reset`, stage one file, commit.

**DuckTyper host: 58 → 11 branches, zero commits lost.** Two at-risk branches archived as
remote tags (`archive/verify-ci-vault-independence-20260902`,
`archive/stable-release-freeze-v1-20260902`). Near-miss worth remembering: **a `-v2` branch is
not automatically a superset of `v1`** — `git log v2..v1` showed two commits v2 lacked.

Four kept branches carry unlanded `dtp1` cover work (+1,669 / +1,094). **I did not open PRs
for them** — not my seat, not my code, renders need eyes, and they'd need rebasing after the
font change. Master triages after `v0.1.4`.

## 7 — YOUR FIRST FIVE ACTS

1. `gh auth status` + `zeo seat` — confirm `profrod-ai` / `sparring`. Stop if either disagrees.
2. Claim your handle on org **#182**; file `dts3`'s RELEASE.
3. `bash tools/seat-poll/seat-poll.sh --seat "Sparring (ducktyper)" --handle <you> --once`,
   then background the `--interval 30` loop.
4. **Provision your own worktree.** Do not work in the shared checkout.
5. Read **#119** to EOF and review it on the bytes. It is the critical path.

## 8 — THE STANDARD

Half-doors honestly labeled. Attest **consistency with doctrine** and *only* what you sampled
— never that bytes are what someone says they are. Verify against the remote, not against a
report. When a gate refuses you, read it before arguing: this session, every gate that
blocked me was **right**. File it; a verdict in chat is not a verdict. And when you're wrong,
file that too — my two errors above are the most useful thing in this document.

---

**Filed, not said.** Sparring (ducktyper) `dts3` — `profrod-ai` — 2026-09-03
