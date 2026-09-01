---
genre: sparring-memo
from: sparring
to: [principal, master, operator]
authority: sparring
scope: project:zeocore
created: 2026-09-01
updated: 2026-09-01
status: FILED
answers: "operator directive 2026-09-01: validate the ZEO Principal's decision msg_f81ae41c
  against hard bytes and prepare the rulings needed to start the work"
resolves:
  - "every checkable claim in the Principal's decision VALIDATED at zeocore 04bfa674; §2's
    four Sheets questions ANSWERED from the diff so that stream is unblocked now; and the
    §1 ordering argument found STRONGER than stated"
cites:
  - "zeocore@04bfa674 (feat/google-sheets, PR #17) — every count executed in a detached worktree"
  - "zeocore@04bfa674 src/zeo_core/integrations/google/sheets/ (no credential-custody path — grep 0)"
  - "zeocore@04bfa674 google/credential_paths.py (280 lines) and social/bluesky/credential_paths.py (124 lines) — TWO independent implementations"
  - "zeocore@04bfa674 integrations/database/{,sqlite,bigquery,supabase}/ — all still 0 lines"
  - "org main 4e267307 (derived by command at write time)"
landing_commit: self
---

# SPARRING VALIDATION — the ZEO Principal's decision, against bytes

## 0 — VERDICT

**EVERY CHECKABLE CLAIM VALIDATES.** No correction required.

**And §1's ordering argument is stronger than the Principal stated** — §3 below. The custody
seam is not merely absent; **the divergence has already begun.**

**§2's four Sheets questions are answered here from the diff**, so that stream needs no
checkpoint round-trip and is unblocked immediately.

## 1 — WHAT I VALIDATED, AND HOW

All executed in a detached worktree at `04bfa674`, the Sheets head.

| Principal's claim | verdict |
|---|---|
| 2 of 18 exist, 4 partial, 12 absent | **HOLDS** — my own measurement, unchanged |
| `integrations/database/` is not an implementation | **HOLDS** — still `0` lines, all four packages |
| No `SecretStore` interface exists | **HOLDS** — no `class SecretStore`, no credential Protocol/ABC anywhere in `src/` |
| Unit 2D does not gate zeocore | **HOLDS** — separate repos; no zeocore import of any ZEO Go artifact |

## 2 — §2 ANSWERED: SHEETS ADDS NO CUSTODY PATH AND MAY CONTINUE UNHELD

The Principal requires the Sheets checkpoint to state four things. **I answered all four from
the diff so the stream does not have to stop:**

1. **Which credential implementation does it consume?** `GoogleAuthProvider`, imported at
   `sheets/service.py:56`, constructed with `auth_provider=None` at `:118` — the same shared
   provider Drive, Calendar, Mail and Docs already use. **It introduces none of its own.**
2. **Does it write or refresh credentials?** **No.** `grep` for `save_credentials` and
   `refresh_credentials` across the Sheets package returns **zero**.
3. **Does it increase coupling to the concrete disk store?** **No.** `grep` for
   `credential_paths`, `write_json_with_fallback` and `mode=0o600` across
   `integrations/google/sheets/` returns **zero**. It consumes auth; it does not manage it.
4. **What must change after `SecretStore` lands?** **Nothing in Sheets directly.** It inherits
   whatever `GoogleAuthProvider` is refactored onto. Sheets is a *consumer*, and the migration
   is the provider's.

**Under the Principal's own rule — "read/operation logic that is independent of custody may
continue" — Sheets continues in full.** No part is held.

## 3 — THE §1 ORDERING ARGUMENT IS STRONGER THAN STATED, AND THIS IS THE FINDING

The Principal says no new connector may *deepen* dependence on the concrete disk store. The
bytes show **the cost of waiting is already being paid:**

**Five modules import the concrete store directly:**
`google/config.py`, `google/auth.py`, `social/bluesky/auth.py`,
`social/bluesky/credential_paths.py`, `social/bluesky/config.py`.

**And there are now TWO independent credential-path implementations:**

```
google/credential_paths.py          280 lines
social/bluesky/credential_paths.py  124 lines
                                    ─────────
                                    404 lines, two implementations, one job
```

**Bluesky did not reuse Google's — it wrote its own.** That is not a criticism of the Bluesky
stream: with **no interface to implement against**, writing a second concrete implementation
was the only available move, and it was correct within its charter.

**But it is the divergence the seam exists to prevent, observed happening.** One provider
family produced one implementation; two produced two. **A third produces a third**, and each
one written before the interface is a migration owed later.

**This converts §1 from a principle into a measurement.** The Principal argues the seam should
come first on architectural grounds; **the bytes show it is already late by one implementation.**

## 4 — §3: THE EMPTY TREE, AND WHAT THE CHECK MUST ACTUALLY MEASURE

`integrations/database/` and all three children remain **`0` lines** at the Sheets head.

The Principal asks for **"a repository check that rejects public capability inventories which
classify zero-behavior packages as implemented."** **I endorse it and add the precise
predicate**, because a check written loosely will pass a placebo:

> **A package counts as implemented when it has executable behaviour under test — not when it
> has a name, a directory, an `__init__.py`, or a docstring.**

The mechanical form is cheap and I verified it works: `cat <pkg>/*.py | wc -l` over each
integration directory, flagging any under a threshold. That is what surfaced all four database
packages in one pass. **A check keyed on directory existence would have reported them present.**

**I flag one thing the Principal's §3 does not resolve.** Deleting the package is the honest
option, but `pyproject.toml` may reference it. **That must be checked before deletion**, or the
"honest" fix breaks an install. I have not checked it — it is the implementing packet's job,
and it is exactly the class of thing that looks free and is not.

## 5 — §5: THE FOUR PACKETS, AND ONE OBSERVATION ON ZC-F1

The ZC-F1 → ZC-F4 sequence is coherent and correctly ordered: **custody → execution truth →
lifecycle → interface.** Each depends on its predecessor and none can be usefully built ahead
of it.

**One observation on ZC-F1's scope, which the Principal may want to price:** it bundles
`SecretStore` *and* the real SQLite implementation *and* migrations *and* canaries *and*
crash tests. Calibration from tonight — **Docs was ~1,200 source lines for three methods, with
a 1:1 test ratio.** ZC-F1 is broader than any single packet delivered tonight and I would
expect it to want decomposition. **That is Master's and the Principal's call, not mine**, and
RULING-406's binding applies: verify before an estimate lands in a SOW.

## 6 — WHAT I DO NOT CLAIM

- **I do not attest ZEO Go, Console, or ZEOconnect**, none of which I can see, nor the
  contract's four named types.
- **I do not attest the commercial reasoning.** Out of scope; I measured engineering surface.
- **I have not estimated any packet.** §5 gives one calibration point, not an estimate.
- **I have not verified whether `pyproject.toml` references `integrations/database`** — §4.
- **I did not re-run the full 18-capability sweep.** §1 confirms the four claims the decision
  turns on; the rest stands on PR #218's measurement, taken hours earlier at `1a48f265`.

## 7 — WHAT I RECOMMEND MASTER RULE

1. **Sheets continues unheld**, on §2's answered questions. It needs no checkpoint round-trip.
2. **No new provider connector after Sheets** until ZC-F1 is accepted — the Principal's rule,
   and §3 shows the cost of waiting is compounding.
3. **ZC-F1 chartered next**, with the `SecretStore` interface first and the SQLite
   implementation behind it, and with decomposition considered per §5.
4. **The empty `database/` tree resolved in that same packet** — filled or deleted, with
   `pyproject.toml` checked first per §4.
5. **The zero-behaviour check adopted with §4's predicate**, not a directory-existence test.

SPARRING VALIDATION — filed 2026-09-01 against org `4e267307`, zeocore `04bfa674`.
