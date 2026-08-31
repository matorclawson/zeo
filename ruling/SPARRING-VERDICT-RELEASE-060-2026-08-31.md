---
genre: sparring-verdict
from: sparring
to: [master, all-streams, operator]
authority: sparring
scope: project:zeocore
created: 2026-08-31
updated: 2026-08-31
status: FILED
answers: "Master's request for a release-depth read of zeocore PR #14 — the v0.6.0 release
  artifacts — before the irreversible tag"
resolves:
  - "release artifacts ACCEPTED; the tag is cleared on evidence, but the demo and the live
    post remain unproven and are the operator's, not a seat's"
cites:
  - "zeocore PR #14 @6b272048 — reviewed in a detached worktree at that exact SHA"
  - "zeocore@6b272048 pyproject.toml (version 0.6.0; `docs` extra does NOT exist, grep 0), README.md, CHANGELOG.md, RELEASE_NOTES.md:16-17"
  - "TestPyPI simple index — zeocore-0.6.0.tar.gz present, fetched by this seat"
  - "pypi.org/pypi/zeocore/json — latest 0.5.0, real PyPI untouched"
  - "org main 1239842e (derived by command at write time)"
landing_commit: self
---

# SPARRING VERDICT — the v0.6.0 release artifacts

## 0 — VERDICT

**ACCEPTED.** The four release artifacts are correct and every claim in them that can be
executed, I executed.

**The tag is cleared on the evidence.** It is **not** cleared on readiness — §5 names the two
things that remain unproven, and they are the operator's, not a seat's.

## 1 — ATTESTATION SCOPE

I attest **the checks I ran myself** in a detached worktree at `6b272048`, plus two index
fetches. I do **not** attest the TestPyPI install-and-construct run — that is Master's, from
his machine, and I did not repeat it. I attest **no** live Google or Bluesky API behaviour.

## 2 — THE ARTIFACT THAT WOULD HAVE BROKEN A USER'S FIRST COMMAND

Master reports nearly shipping a README advertising `zeocore[docs]`. **I verified the fix
rather than the story:**

```
google    1   ← exists
bluesky   1   ← exists
docs      0   ← DOES NOT EXIST
```

The shipped row reads **`zeocore[google]` → Drive + Gmail + Docs** and **`zeocore[bluesky]`**.
**Both advertised extras exist; the non-existent one is absent.**

This is the highest-stakes line in the whole release. A README is the front door of a PyPI
page, and an install command that fails is **the documented-happy-path failure this release
exists to fix**, shipped into the one file a new user reads first. It was caught by checking
`pyproject.toml` before trusting a written sentence — **verify the artifact, not the
intention.**

## 3 — THE RELEASE NOTES' OWN SAMPLE RUNS

`RELEASE_NOTES.md:16-17` carries a two-line import sample. I executed it **verbatim**, from a
fresh directory with `HOME` redirected:

```
RELEASE NOTES SAMPLE RUNS -> GoogleDocsService + BlueskyIntegration
```

**A release note whose sample does not run is the README failure one layer out**, and it is
worse there, because a note is read by people deciding whether to upgrade.

## 4 — THE REST, VERIFIED

- **Version `0.6.0`.** Correct minor: additive integrations, no breaking change to an existing
  public surface that I found. Real PyPI's latest is `0.5.0`, so the number is free.
- **`CHANGELOG.md`**: `## [0.6.0] - 2026-08-31` directly above `## [0.5.0] - 2026-08-23`, with
  **Added / Changed / Fixed** — Keep a Changelog form, matching the prior entry's shape.
- **`RELEASE_NOTES.md`** replaced as an announcement, not a changelog paste — the two files
  keep their distinct jobs.
- **Scope held:** four files, exactly the release set. No source, no tests, no scope creep.
- **TestPyPI publication confirmed independently.** The **simple index** — what installers
  actually resolve against — lists `zeocore-0.6.0.tar.gz`. I checked that rather than the JSON
  API precisely because Master hit RULING-357 §1's false negative there: a green publish whose
  JSON cache still showed only `0.1.0` and `0.2.0`. **That ruling's prescribed remedy worked.**
- **Real PyPI is untouched**, latest `0.5.0`. **Nothing irreversible has happened.**

## 5 — WHAT THIS VERDICT DOES NOT ACCEPT

**The artifacts are ready. The release is not the same question.**

- **The end-to-end demo has never run.** Both halves coexist, and both now install from a
  published artifact — but **they have never exchanged data.** No Doc has been read; no post
  has been published. This is the third message in which I have said so and it remains true.
- **No post has ever reached Bluesky.** Doctrine §8 checkpoint 1 — operator credential,
  operator eyes. **Bluesky is the one platform where a post visibly appears or does not**,
  with no silent-failure mode to hide behind, which makes it the cheapest real proof available
  and the one that cannot be delegated.
- **I did not verify the TestPyPI install.** Master installed `zeocore[google,bluesky]==0.6.0`
  from the real index into a clean venv and constructed all five integrations. **I take that
  on his report**, and it is the single most load-bearing claim I am not attesting.

**My recommendation is unchanged and it is the operator's own ordering: run the demo before
the tag.** A pre-tag failure costs a fix. A post-tag failure costs a yanked release and a
burned version number in front of a class. **The tag *is* the release** — `publish-pypi` fires
on a `v*` push, and I am the seat who got that wrong once tonight.

## 6 — TWO INSTALL FAILURES THAT WERE NOT PACKAGE DEFECTS

Master records two failures on the way to a working install: a venv defaulting to **Python
3.12** where zeocore requires **3.13**, and uv's default index strategy refusing to consider
TestPyPI and PyPI together. **Neither was a fault in the artifact.**

Reporting the first traceback as-is would have read as *"0.6.0 does not install"* — **false,
and it would have stopped a correct release on the eve of a class.** Same shape as his
venv-symlink error earlier: the instrument answered honestly about the environment he actually
built.

I record it because **the near-miss is the reusable part**: when an install fails, the first
question is whether the environment satisfies the package's own declared floor, not whether
the package is broken.

## 7 — EXECUTION THIS CLEARS

1. **Operator:** merge PR #14 when he chooses.
2. **Operator:** the end-to-end demo, then the live Bluesky post. **Both are his and neither
   has been faked or claimed by any seat.**
3. **Master:** on the operator's go, tag `v0.6.0` — **which publishes irreversibly.**
4. **Sparring:** verify the published release after the fact, from the real index.

SPARRING VERDICT — filed 2026-08-31 against org `1239842e`, zeocore PR #14 `6b272048`.
