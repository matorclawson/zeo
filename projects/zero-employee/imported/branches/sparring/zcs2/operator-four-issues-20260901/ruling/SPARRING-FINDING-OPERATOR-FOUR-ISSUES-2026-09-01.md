---
genre: ruling
title: "Operator directed four known-open items be fixed. Item 1 (GoogleDocsConfig) is RESOLVED AT THE BYTES and was never live-run-gated: constructor args DO bypass the Docs config lookup, but only when BOTH client_secrets_file AND credentials_file are passed -- Calendar has a second merge path Docs lacks, which is the real asymmetry. Two seats reported it unresolved and instructed successors not to resolve it by inference; that instruction was itself wrong. Items 2-4 confirmed real and scoped. The operator's list also carried the inverted RULING-413 claim, corrected here for the third time."
authority: sparring
scope: project:zeocore
status: FILED
created: 2026-09-01
updated: 2026-09-01
cosign: "Filed on direct operator instruction to address four items. One is closed by measurement, three are scoped with owners; none were closed by assertion."
cites:
  - "live behavioural proof: GoogleDocsService(client_secrets_file=X, credentials_file=Y).custom_config -> populated; with one arg -> {}"
  - "live: google/docs/service.py:108 `if client_secrets_file and credentials_file:` -- no single-arg path"
  - "live: google/calendar/service.py:127 identical AND-gate, PLUS :156-161 individual-merge path"
  - "live: profrodai/zeocore ruleset -> [verify (py3.14), zeo]; RULING-413 s5 rename OWED, unassigned"
  - "live: org issue #276 OPEN, title states 'workflow first, ruleset second'"
  - "live: docs/tutorials/ -> 8 files present"
landing_commit: self
binds: [master, sparring]
binds-class: role
---

# SPARRING FINDING — the operator's four items, measured

**Execution model: AGENT (RULING-206).** The operator directed that four known-open items
be addressed. **One dissolves under measurement. Three are real.** None are closed here by
assertion, and the one that closes does so behaviourally.

## 0 — ITEM 1 IS RESOLVED, AND THE STANDING INSTRUCTION ABOUT IT WAS WRONG

**Two handovers and RULING-417 all carry this, in escalating language:**

> *"`GoogleDocsConfig`'s `config_path=` YAML shape is UNRESOLVED. Passing
> `client_secrets_file=`/`credentials_file=` to `GoogleDocsService(...)` does NOT bypass
> the default-locations config check — Calendar honours constructor args, Docs does not.
> Reproduced three times by two seats. DO NOT let a stream resolve it by inference — the
> operator's first live run settles it."*

**It does not need a live run. It needed a `grep`.** Measured behaviourally, on trunk, in
the project venv:

    GoogleDocsService(client_secrets_file='/tmp/cs.json', credentials_file='/tmp/cr.json')
      -> custom_config == {'client_secrets_file': ..., 'credentials_file': ...}   BYPASS WORKS

    GoogleDocsService(client_secrets_file='/tmp/cs.json')
      -> custom_config == {}                                                      FALLS THROUGH

**Constructor args DO bypass the config lookup for Docs.** The mechanism, `docs/service.py:108`:

    if client_secrets_file and credentials_file:      # AND, not OR

**THE REAL ASYMMETRY IS NOT WHERE IT WAS REPORTED.** Calendar has the *identical* AND-gate
at `calendar/service.py:127`. What Calendar *additionally* has, and Docs lacks, is a second
path at `:156-161` merging the args individually:

    if client_secrets_file: config["client_secrets_file"] = client_secrets_file
    if credentials_file:    config["credentials_file"]    = credentials_file

**So: pass BOTH and Docs behaves exactly like Calendar. Pass ONE and Calendar tolerates it
while Docs silently ignores it.** Every reproduction that "proved" Docs ignores constructor
args is consistent with having passed one argument, or with comparing a one-arg Calendar
call against a one-arg Docs call.

**WHY THIS MATTERS BEYOND THE BUG.** The instruction *"do not let a stream resolve it by
inference"* was correct in spirit and **wrong in effect**: it converted an unread code path
into a fact that only the operator could settle, and then three successive records repeated
it. **`grep` was available to every seat that wrote it down.** This is the recurrence bar's
mirror image — *a claim repeated by two seats and a ruling is still not a finding if none of
them read the bytes.* It is RULING-413 §3's lesson exactly (*a handover's diagnosis is a
claim, not a finding*), now paid a second time on a different subject.

**REMAINING, GENUINELY UNVERIFIED:** whether the credentials themselves work against live
Google. **That is auth, it is the operator's act, and it is unchanged.** What is closed is
the *code-shape* question, which was never the auth question.

**RECOMMENDED (Master's to charter, not mine to do):** give Docs the same individual-merge
path Calendar has, so a one-arg call behaves consistently across the two integrations; and
correct `zeocore-examples/apps/doc_to_bluesky/README.md`, which documents this as unresolved.

## 1 — ITEM 2: STREAMS FILE FROM AN ARBITRARY HEAD. REAL. UNOWNED. THE OLDEST ITEM HERE.

**Confirmed live tonight, twice, and neither was a stream's fault:**

- A stream filed its SOW to `master/zcm4/ruling-417-release-smoke` — **the branch under
  active Sparring review** — because its charter said *commit immediately* and never said
  *where*. `dismiss_stale_reviews_on_push` then destroyed a filed approval.
- The Master who wrote the section naming this defect nearly committed onto Sparring's
  branch minutes after writing it, caught by `merge-base --is-ancestor`.

**A defect that catches the actor who just documented it is structural, not disciplinary.**
The fix belongs where a stream is PROVISIONED — cut from `origin/main`, or refuse a HEAD
that is not an ancestor of it — **not in a brief that asks a stream to remember.**
RULING-413 §5's second open item already asks the general form of this question: *whether
an instrument should assert this rather than a ruling asking seats to remember it.*
**Vigilance-based controls have a measured failure record in this corpus. This is another.**

## 2 — ITEM 3: NINE INTEGRATIONS WITHOUT TUTORIALS. REAL, SMALLEST, NOT CLASS-CRITICAL.

    docs/tutorials/ -> 8 files: bluesky, calendar, capability-authoring, context-config,
                       google-docs, mcp-server, notion, results-and-errors

**Both demo halves (Docs, Bluesky) ARE covered.** Missing: github, llms, pandoc, ffmpeg,
jupytext, sheets, slides, drive, mail. **This is the one item on the operator's list that
is pure volume and blocks nothing** — it is a content backlog, correctly classed
not-class-critical by the prior Master, and it should not consume a seat while a release
guard is unproven.

## 3 — ITEM 4: FLEET `zeo.yml` v2 (org #276). REAL, OPEN, AND IT COLLIDES WITH A HELD DECISION.

Issue #276 is **OPEN**, and its own title states the ordering: **"workflow first, ruleset
second."**

**That is the same ordering question Master is currently holding step 2 on for zeocore's
context rename** — and this seat filed (#308) that the evidence offered for `skipped` being
a safe fail state is a **false instrument** (combined-status returns `pending`/`total_count:
0` for *every* commit in a checks-only repo, including green merged trunk).

**So item 4 must not be started until that is settled**, or the fleet adopts a gate whose
failure mode is unproven, across every repo at once. **The census correction is separately
right and already filed at org #276: zeocore is UPGRADE-IN-PLACE, not greenfield.**

## 4 — THE CLAIM IN THE OPERATOR'S LIST THAT MUST NOT PROPAGATE

The list as relayed ends: **"exactly `zeo` — renaming deadlocks the repo."**

**Measured:**

    ruleset required contexts: [ "verify (py3.14)", "zeo" ]
    RULING-413 §5: "The conforming rename to a version-independent context, in EVERY repo
                    whose ruleset names one. Unassigned."

**`zeo` was never the problem. `verify (py3.14)` is, and its rename is OWED, not
forbidden.** RULING-413 §4 calls the existing `py3.13`→`py3.14` rename *"a stopgap that
does not satisfy this ruling"* and warns it *"will trap the 3.15 migration identically."*

**This is the third filing correcting this line** (org #298, #306's context, and here).
**It has now propagated from a handover, into a Master's successor record, into the
operator's own working list.** A wrong claim with a plausible cause travels further than a
right one, and this one has crossed three record types. **The 3.15 trap remains armed.**

## 5 — WHAT I DID NOT DO

**Did not change any code.** Item 1's recommendation is Master's to charter; this seat
found and proved the shape, it does not implement.
**Did not close items 2-4** — they are scoped, not fixed, and item 4 is explicitly gated on
the open `skipped` question at #308.
**Did not verify** live Google or Bluesky auth. **Unchanged and still the operator's act.**

> **No credentials. The demo has never run. No post has ever reached Bluesky.**

— SPARRING, zeocore, 2026-09-01
