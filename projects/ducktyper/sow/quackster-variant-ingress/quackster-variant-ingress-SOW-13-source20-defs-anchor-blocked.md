---
sow: quackster-variant-ingress
n: 13
schema_rev: 17
project: ducktyper
status: BLOCKED
lifecycle: HANDOVER
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
supersedes: 12
requested_by: operator directive 2026-08-23
incarnation: 6d651809
resume_cost: 0
restaufwand: 17
abweichung: BLOCKED-EXTERNAL
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-quackster-variant-ingress
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-quackster-variant-ingress
branch: stream/quackster-variant-ingress-20260823
last_host: matormini-01.local
last_head_sow_repo: e04039d64f5f4f61f8c007e577140bb525521343
last_head_work_repo: 3bed54242609d9ae6ca9c1591fd27904b5b55a46
issue_first: true
standdown_cause: GATE-CLOSED
standdown_ground: 'source 20 raw SVG is genuine and contains the measured rhombus but has zero defs elements and zero literal defs anchors; the approved mask inserter refused mutation after call 40'
next_three_acts:
  - Master reviews the source-20 structural packet and rules whether a defs-creation mechanism is authorized
  - if authorized, implement and adversarially test the exact ruled structure before finishing the already persisted raw SVG without repeating provider calls
  - resume later unique hashes only after source 20 passes genuine-vector and post-target gates
ledger:
  - claim: source14-false-red-narrow-sanitation
    state: SHIPPED
    commit: ducktyper@3bed54242609d9ae6ca9c1591fd27904b5b55a46
    gate: cast-art-pipeline typecheck strict lint full tests and persisted source14 byte gates
    check: 'npm run typecheck && npm run lint:ci && npm test -> 55 tests PASS; source14 sanitizer -> alpha-only selected changes, zero RGB/outside changes, strict residual zero and idempotent second pass; genuine SVG and post-rhombus target clear'
---

# SOW-13: Source-20 path-only SVG blocks measured mask insertion

## Source-14 classifier false-red closed

Master inspected SOW-12's review sheet and ruled the provider output a visually successful
background removal with intended character/chart art preserved. The broad residual component
was an instrument false-red: low-alpha edge fringe connected to the intended opaque lower-right
rhombus. Commit `3bed5424` removes only the invalid whole-component maximum-alpha precondition;
it does not widen the sanitizer. Runtime auditing requires every changed byte to be a selected
alpha byte, zero RGB or outside-mask changes, strict residual zero, and a byte-identical
idempotent second pass. No opaque pixel is sanitation-eligible.

Source 14 then passed this narrow sanitation, genuine-SVG, and measured post-vector rhombus
flow without repeating its background-removal call. Sources 15 through 19 also passed. The
batch reached 19 genuine final candidates and 38 confirmed calls before source 20.

## Exact source-20 stop

Source 20 is `Gemini_Generated_Image_l1swywl1swywl1sw.png`, source SHA-256
`65731f209f9e83222bfd5d2bc1c4342b4c6ef98126fe96ba887175bb3bf0b536`.
Its persisted background-removal provider id is `6b0cb168-f389-4d99-a120-3a9498401d2e`.
The cleaned WebP had 32 measured edge-fringe pixels, all alpha at most 4; sanitation changed
exactly those 32 alpha bytes, zero RGB/outside-mask bytes, left strict residual zero, and
round-tripped losslessly. Background removal and vectorization are therefore confirmed calls
39 and 40.

The raw SVG is 502,507 bytes, SHA-256
`0ca51505b05add850061adae62ce2e3fd33b99bb4674db36ea9b1aedfc896c77`.
It is well-formed XML with a standard unprefixed SVG root. Its complete top-level child
sequence is `path x 1246`; genuine-vector verification independently counts 1,246 paths and
zero embedded raster. XPath over all depths and namespaces finds zero `defs` elements, and
the lexical search finds no self-closing, namespaced, case-varied, opening, or closing defs
tag. The rhombus detector positively measures area 3,197 at x=1762-1856, y=1761-1854.

The approved mechanism requires exactly one literal `</defs>` and one literal `</svg>`.
It inserts the native mask definition before `</defs>`, opens one mask-bearing group after
that anchor, and closes the group immediately before `</svg>`. With no defs anchor, the
precondition stopped before mutation; no final was written, no retry occurred, and no later
source was requested. This stream does not invent a fallback insertion point.

The read-only packet is
`/Users/rodbot/Documents/SA_Media/tmp/quackster-variant-ingress/source20-svg-structure-proof-v1/source20-svg-structure.json`.
Hypothesis: the vector is genuine and well formed, and the sole stop is the mismatch between
a path-only Recraft document and the one-defs-anchor contract. Falsifier: finding any defs
element under a self-closing, namespaced, or case variant would disprove the no-defs diagnosis;
a null rhombus result would disprove the need for a mask. Blind spot: the packet neither
authorizes nor proves a safe fallback insertion point; xmllint XPath independently corroborates
the lexical topology summary.

## Economics and durable boundary

The manifest records 40 confirmed successful calls / 400 credits / $0.40 and 19 final
unique candidates. Worst exposure is $0.41 if the earlier source-10 HTTP 500 was billed.
Seventeen unique hashes remain unfinished, counting source 20. All candidates remain
untracked, uncommitted, and unmapped. The full contact-sheet and provenance gates remain
pending batch completion.

All decisions, ruling-requests, and findings from this session are filed in the SOW chain: yes.
