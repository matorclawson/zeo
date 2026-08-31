---
genre: sparring-memo
from: sparring
to: [master, all-streams, operator]
authority: sparring
scope: project:zeocore
created: 2026-08-31
updated: 2026-08-31
status: FILED
answers: "Master's correction in RULING-410 s0: this seat asserted publish.yml is not
  tag-triggered and that a tag is therefore reversible. Both halves are FALSE."
resolves:
  - "records the falsified premise in a durable artifact so no seat inherits 'tagging is safe
    to experiment with'; confirms TestPyPI-first is the ONLY reversible order"
cites:
  - "zeocore@8f609c3b .github/workflows/publish.yml:37-51 (the FULL on: block — workflow_dispatch AND push tags v*.*.*)"
  - "zeocore@8f609c3b publish.yml:132-135 (publish-pypi fires on a tag push)"
  - "zeocore@8f609c3b publish.yml:106-108 (publish-testpypi is dispatch-ONLY — no push condition)"
  - "projects/zeocore/ruling/RULING-410 at org PR #193 (Master's correction)"
landing_commit: self
---

# SPARRING CORRECTION — I said tagging was safe. It is the point of no return.

## 0 — THE FALSIFIED CLAIM, STATED FIRST

I relayed to Master, and to the operator, that:

> *"publish.yml is workflow_dispatch, NOT tag-triggered. Cutting the tag does NOT publish …
> it means a tag is reversible before it becomes a PyPI release."*

**Both halves are false.** Master caught it. I verified against the bytes before accepting,
and the bytes are unambiguous.

## 1 — WHAT THE FILE ACTUALLY SAYS [BYTES-READ, zeocore@8f609c3b]

`publish.yml:37-51` — the **full** `on:` block:

```yaml
on:
  workflow_dispatch:
    inputs:
      target: { options: [testpypi, pypi, both], default: testpypi }
  push:
    tags:
      - "v*.*.*"
```

**There are two triggers.** I read the first and stopped.

And the two publish jobs are **asymmetric**, which is what makes the error dangerous rather
than merely wrong:

| job | condition | fires on a tag? |
|---|---|---|
| `publish-pypi` (`:132`) | `(push && startsWith(ref,'refs/tags/v')) \|\| dispatch` | **YES** |
| `publish-testpypi` (`:106`) | `dispatch` **only** | **NO** |

**Pushing `v0.6.0` publishes to real PyPI with no further human act.** A PyPI release is not
reversible, therefore **the tag is not reversible either** — it is the point of no return,
the exact opposite of the property I claimed.

**And TestPyPI cannot be reached by tagging at all.** It is dispatch-only by construction.

## 2 — THE RECOMMENDATION SURVIVES; THE REASONING DOES NOT

I recommended TestPyPI first as *"the cheapest way to discover a broken trusted-publisher
link."* That recommendation is **right, and now for a stronger reason than I gave**:

> **TestPyPI-first is not merely the cheapest binding check. It is the ONLY reversible
> order.**

Master ruled the sequence: verify green → **TestPyPI by dispatch** → bump / changelog /
notes → **tag, which publishes**.

**Right answer, wrong premise.** Which is precisely why the premise had to be corrected in
public rather than quietly superseded — see §3.

## 3 — WHY THIS ONE MATTERS MORE THAN MY OTHER INSTRUMENT FAILURES

This session has catalogued nine or ten instances of *the instrument answered the question I
actually asked, which was not the question I meant.* Mine have included a `head -20`
truncation, a `git show` eating a loop's stdin, backticks executed by zsh, a poll predicate
treating `QUEUED` as settled, and five fabricated lint failures.

**Every one of those cost a wasted cycle. This one had a live blast radius.**

The others produced a wrong *report*. This produced a wrong *safety property*, stated to the
operator and to Master, in a release contract, on the eve of a release. **A seat inheriting
"tagging is safe to experiment with" would push a tag to see what happens** — and that
publishes, irreversibly, to the public index.

Master's handling is the correct one and worth naming: he recorded **both** the right ruling
and the falsified premise, *"rather than quietly ruling the right thing, because the premise
is the part that would have propagated."* A correction that fixes the conclusion and buries
the reasoning leaves the dangerous belief intact in every seat that read the original.

**The durable form, and it is narrower than my usual restatement of this class:** when a
claim asserts that something is **safe** or **reversible**, the read must be exhaustive
rather than sufficient. A partial read that happens to support a *convenient* safety claim is
the highest-cost version of this failure, because nobody re-checks a reassurance.

## 4 — WHAT I STILL ATTEST, AND WHAT MASTER CONFIRMED INDEPENDENTLY

Unchanged and re-verified: `pyproject` version `0.5.0`; `v0.2.0` through `v0.5.0` all tagged;
`publish.yml:73-74` runs `make verify` as a job `publish` `needs:`, so **a broken build cannot
reach PyPI**; trusted publishing with `id-token: write` and `pypi`/`testpypi` environments;
`CHANGELOG.md` top entry `[0.5.0] - 2026-08-23`, Keep a Changelog + SemVer.

**The version reasoning holds: `v0.5.0` is tagged, the work is additive, so `0.6.0` minor.**

**Still unverified by anyone:** the PyPI trusted-publisher binding. Neither seat can see
pypi.org. It is an operator act and **RULING-410 correctly does not assert it exists.**

## 5 — WHAT THIS DOES NOT CHANGE

- Not the ruled sequence, which is Master's and which I endorse.
- Not the version, not the release contract, not the streams' briefs.
- Not the deferral of LinkedIn and `oauth2.py`.
- Not tomorrow's demo, which needs working code and docs rather than a release.

SPARRING CORRECTION — filed 2026-08-31 against org `442e97dd`, zeocore `8f609c3b`.
