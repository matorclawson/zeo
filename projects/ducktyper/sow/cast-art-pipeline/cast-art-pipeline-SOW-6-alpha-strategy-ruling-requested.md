---
sow: cast-art-pipeline
project: ducktyper
n: 6
rev: 1
schema_rev: 17
incarnation: 22a35201
created: 2026-08-23
updated: 2026-08-23
supersedes: 5
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: ce1826c
last_head_work_repo: 46507b36
requested_by: cast-art-pipeline#5
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
done_when: "Master ruling selects one alpha strategy and names its required isolation checks before any further paid provider call"
restaufwand: 1
ledger:
  - claim: alpha-strategy-options-reverified-against-source-and-current-provider-docs
    state: FINDING
    commit: self
    check: "This SOW cites the stale branch base, the live adapter/request and alpha-gate byte paths, and Recraft's official removeBackground endpoint documentation; no provider call was made"
    gate: "source and official-doc decision audit"
open_questions:
  - id: q1-alpha-strategy
    status: OPEN
    question: "For the next single paid identity-lock proof, should opaque output be post-processed through Recraft removeBackground before normal staging, or retained only as quarantined diagnostic material for SAME HAND review?"
    options:
      - "A: provider-native removeBackground, alpha-gated again, then normal candidate review"
      - "B: opaque diagnostic only, outside the candidate manifest and impossible to promote"
    lean: "A, but only as an explicit, separately reviewed second paid operation with independent alpha and review-path tests; it preserves the sticker-candidate contract while making the provider's documented capability falsifiable."
next_three_acts:
  - "Master rules q1-alpha-strategy; cite RULING-352's STYLE LAW and preserve the no-silent-gate-weakening constraint"
  - "Rebase or reconstruct the unmerged cast-art work onto current DuckTyper trunk before editing the alpha path; SOW-5's worktree is stale"
  - "Implement the selected path with no provider call until request-shape, alpha, cache/provenance, and candidate-review isolation tests are green"
---

# SOW — alpha-blocked paid-candidate path: decision required

## Ground before decision

SOW-5's stated worktree is `/private/tmp/ducktyper-work-session-20260822`.
It contains `a4ad81ef`; its merge-base with `origin/main` is `cd140379`, while
current DuckTyper trunk is `46507b36`. The SOW-5 commits (`5bff9777` and
`964f7247`) are ancestors of that archived branch but not of current trunk.
Therefore this is not an authorization to copy the branch's code into trunk;
its adapter is historical evidence only and any implementation must first be
rebased or reconstructed against the current tree.

The historical adapter's actual contract is nevertheless precise:

- `src/adapters/recraftImageAdapter.ts:135-175` constructs a multipart request
  with exactly one canonical default image, `recraftv3`, and strength at most
  `0.2`; it rejects non-default sources, extra reference inputs, and stronger
  requests before a provider call.
- `src/adapters/recraftImageAdapter.ts:184-196` decodes the downloaded result
  with Sharp and throws when it has no alpha channel or is opaque. Its
  `generate()` calls that assertion before `mkdir`/`writeFile` at lines
  `276-285`; an opaque response therefore never enters the staged manifest.
- `test/recraftImageAdapter.test.ts:293-307` gives that alpha rejection a
  synthetic opaque-PNG proof. This is an instrument proof, not evidence that
  a provider background-removal response preserves the operator's required
  hand/style.
- `src/core/candidateContactSheet.ts:187-270` renders every selected cache
  entry and begins every SAME HAND verdict as `null`; it currently has no
  opaque/diagnostic category. A diagnostic inserted into the ordinary manifest
  would be rendered as an ordinary candidate, so "diagnostic only" requires a
  separate store or an explicit manifest category plus a default-deny filter.

SOW-5's direct live fact is that its one corrected proof returned opaque and
was refused before staging. It also records six operator `SAME HAND=false`
verdicts. Per RULING-352, no mechanical result may substitute for that visual
verdict; palette passing is not style approval.

Recraft's current official endpoint reference documents
`POST /v1/images/removeBackground`: multipart `file` input (PNG/JPG/WEBP,
under 5 MB, 256px--4096px dimension), with URL or `b64_json` response. Its
official pricing reference lists background removal at $0.01 / 10 API units
per request. This establishes capability and a second paid-operation cost; it
does not establish that the output will have acceptable edge treatment or the
same hand.

## The ruling fork

### A — provider-native background removal, then ordinary candidate review (lean)

After the identity-lock image-to-image response is detected as opaque, send
that returned raster to Recraft's documented `removeBackground` endpoint. Only
the processed response that independently passes the existing alpha assertion
may enter the normal staging manifest. It then still must pass the unchanged
palette prefilter and receive operator `SAME HAND=true` in the required
canonical-adjacent contact sheet before any future promotion action.

Required fences before any paid experiment:

1. An explicit option/version in cache key and provenance that distinguishes
   raw generation from background-removal processing; a cache hit must never
   conceal or replay a second billable operation.
2. Stubbed request-shape proof: multipart `file`, no remote image URL, correct
   endpoint, and no generated candidate file written before alpha validation.
3. Behavioural alpha proof for both an opaque generated response and an opaque
   removal response, plus a transparent removal response that stages exactly
   once. The falsifier is an opaque processed response reaching the manifest.
4. A single authorized paid A/A-quality probe, reviewed by the operator next
   to the canonical references. The falsifier is `SAME HAND=false` or visible
   cut-edge damage; either result rejects the candidate and does not promote.

Benefit: preserves the existing normal-candidate invariant (transparent before
staging) while testing a provider-native capability that is documented for this
exact operation. Risk: it is a second paid transformation and segmentation may
damage the sticker outline or hand; alpha is necessary, not sufficient.

### B — opaque response retained only as a quarantined SAME HAND diagnostic

Keep the ordinary alpha gate exactly as it is. Write the opaque return, if
retention is needed, only to a diagnostics namespace not addressed by
`CacheManifest.entries`; it must never be accepted by the candidate contact
sheet's default selection or a future promotion command. A separately labelled
diagnostic sheet may put it beside canonical references solely for an operator
`SAME HAND` comparison.

Required fences before any paid experiment:

1. A type/path distinction that makes an opaque diagnostic unrepresentable as
   `CacheEntry`, plus a test that ordinary candidate rendering rejects or
   excludes it.
2. A promotion-path default-deny test, added with any future promotion code,
   proving diagnostic material cannot become a registry asset even after a
   reviewer records a verdict.
3. Explicit metadata that the operator verdict diagnoses generation style only;
   it is not a transparency approval and it cannot waive RULING-352.

Benefit: lowest semantic risk to the promotion path and distinguishes a style
diagnosis from a shippable sticker candidate. Cost: produces no candidate that
can progress, and it still incurs the original paid generation call.

## Requested ruling

Choose A or B. The stream's lean is **A**, restricted to one separately
authorized proof and all four fences above. It is the only option that can
produce a reviewable transparent candidate without weakening the alpha gate,
but it must be treated as a paid, lossy image-editing experiment—not as an
automatic repair. If cost containment or segmentation risk outweighs that
experiment, choose B; do not silently stage opaque output.

## Boundaries held

No paid provider call, asset generation, Quackster action inference, alpha-gate
change, promotion change, or DuckTyper code edit was made in this tranche.
All decisions/ruling-requests this session are filed in the SOW chain: yes.
