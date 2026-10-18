# Second pre-push block — inherited git author identity collapses the digest author boundary

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING
**Seat:** Master console `zeoruntime-master-g4`, identity `matorclawson`
**Work repo:** `rodriveracom/zero-employee` · **Branch:** `master/zeoruntime-repo2`
**Head:** `7aed8f4472f80abd663a68b1c5189a9acfb07701` — unchanged, clean, **not pushed**
**Relates:** delta verdict `runtime-master-delta-4bacf1a-7aed8f4-master-v1.md` (stands, unchanged)

## Disposition

**PR NOT opened. Branch NOT pushed.** The guarded push was refused by the pre-push hook a
second time, on a **different** failure than the relay one. No hook bypass, no `--no-verify`,
no source edit, no environment modification for the push.

Classified per the C1 correction, not repeating my earlier mistake: **this is a candidate
defect in commissioned managed push behavior.** The suite cannot pass from the seat the
commission requires to push it. It is *not* a regression introduced by `7aed8f4` — the delta
is clean and my verdict on it stands — but the head as a whole still cannot satisfy the
commissioned push.

## The delta itself is vindicated

The hook ran the full suite (1168 collected) with the live `ZEO_RELAY_ROOT` inherited, and the
live registry afterwards still holds exactly the six console records, nothing foreign. The
relay isolation held under real full-suite conditions, not just my focused 29. That is stronger
evidence for `7aed8f4` than my delta review could produce on its own.

## The new failure

```
2 failed, 1165 passed, 1 skipped in 45.92s
FAILED tests/test_digest_item4.py::test_digest_walks_the_author_boundary_not_a_clock_window
FAILED tests/test_digest_item4.py::test_digest_rulings_and_sows_filed_sections
```

1165 + 2 + 1 = 1168, matching gate18's 1167 passes + 1 skip. Exactly two gate18-green tests
are red here, and both are in the same file.

Observed assertion: the `--- RULINGS FILED ---` section contained **both** rulings —
```
    RULING-001-x.md          <- seat-a's SEED, must not be "filed this session"
        r1
    RULING-002-y.md
        A test ruling filed this session
```

## Cause — complete chain, textual

`src/zero_employee/cli.py:891-895` bounds a session by **author name**:

```python
me = _git("log", "-1", "--format=%an").strip()
bound = None
for line in _git("log", "--format=%H %an").splitlines():
    h, _, an = line.partition(" ")
    if an != me:
        bound = h
        break
rng = f"{bound}..HEAD" if bound else "HEAD"
```

The `two_author_repo` fixture builds the two-author shape with repo-local config
(`_git(r, "config", "user.name", "seat-a")` then `"seat-b"`). But this managed console exports:

```
GIT_AUTHOR_NAME=matorclawson
GIT_AUTHOR_EMAIL=261499607+matorclawson@users.noreply.github.com
GIT_COMMITTER_NAME=matorclawson
GIT_COMMITTER_EMAIL=...
GIT_CONFIG_GLOBAL=/dev/null
GIT_CONFIG_COUNT=9   GIT_CONFIG_KEY_0=user.name   GIT_CONFIG_VALUE_0=matorclawson
```

`GIT_AUTHOR_NAME` outranks repo-local `user.name`, so **every** fixture commit — seat-a's seed
and seat-b's two — is authored `matorclawson`. `an != me` is therefore never true, `bound`
stays `None`, `rng` becomes the whole of `HEAD`, and the seed commit is swept into "this
session". That produces exactly the two observed failures: `total: 3` where `2` is asserted,
and `RULING-001-x.md` present in the FILED section.

**Production digest logic is not at fault.** The author-boundary walk is correct for a real
repo with real distinct authors, and must not change. The gap is fixture isolation.

## Why the existing guards do not cover it

`tests/conftest.py:39-45` `_GIT_LOCATION_ENV_VARS` strips only **location** variables —
`GIT_DIR`, `GIT_WORK_TREE`, `GIT_INDEX_FILE`, `GIT_OBJECT_DIRECTORY`,
`GIT_ALTERNATE_OBJECT_DIRECTORIES`. `_ZEO_IDENTITY_ENV_VARS` covers `ZEO_SEAT`,
`ZEO_INSTANCE_ID` and friends. The new `_no_inherited_relay_root` covers `ZEO_RELAY_ROOT`.

**Nothing clears git *authorship* identity** (`GIT_AUTHOR_*`, `GIT_COMMITTER_*`) or git's
config-injection channel (`GIT_CONFIG_GLOBAL`, `GIT_CONFIG_COUNT`, `GIT_CONFIG_KEY_n`,
`GIT_CONFIG_VALUE_n`). Any fixture that constructs multi-author history is exposed.

This is the same disease as the relay defect — a managed console's ambient environment
overriding what a fixture explicitly sets — on a second vector. It is the second-instance
exposure: the first case could not reveal it.

## Why gate18 was green and this is red

Gate18 ran from the Principal session, which does not export a seat-bound git authorship
identity. The managed Master console does, precisely because the guard binds its commits to
`matorclawson`. So the gate passes everywhere except the one seat commissioned to push —
which is why this surfaces only at the real push, exactly as the relay defect did.

## A second observation, recorded not actioned

Running these tests directly from the console shell fails *differently*: the guarded `git`
shim refuses `git init` (`CalledProcessError`, exit 1), so the fixture never builds. Under the
pre-push hook — invoked by git, past the shim — real `git` is reached and the failure is the
assertion above. Any future fixture-isolation work should account for both invocation paths;
the hook path is the one that matters for the commissioned push.

## What this seat did not do

- No `--no-verify`, no hook bypass, no push of any kind. No remote branch, no PR.
- No source edit; `7aed8f4` verified clean at halt.
- No environment modification for the push. The identity variables above were **read** with
  `printenv`, never unset or altered.
- No forbidden-verb probe against the real remote (the C2 commitment held).
- The advance review at `4bacf1a` was not reopened.

## Held for Principal

I am holding at `7aed8f4`, clean. The remedy is Principal's to choose and lies outside a
no-source-edits commission. Awaiting either a further test-only candidate — for which I would
run the same independent delta review — or explicit instruction.
