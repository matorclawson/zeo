---
ruling: 418
title: "Sovereign Agent book home, reader roles, and successor scope"
authority: principal
scope: "project:sovereign-agent"
status: ACTIVE
supersedes:
requested_by: unit-12-release-evaluation#1
created: 2026-09-02
updated: 2026-09-02
landing_commit: self
binds: []
genre: ruling
conformance: "the sovereign-agent closing filing cites RULING-418, records corr_unit12-sow as closed, and routes each remaining implementation item to the independent successor scope named here"
---

# RULING-418 — Sovereign Agent book home, reader roles, and successor scope

## The fork as it exists now

The joint request on org issue #184 was correct when filed, but its snapshot is
no longer current. Since then Sovereign Agent 1.2.0 has shipped, the onboarding
surface was substantially repaired, all thirteen chapters were deepened, the
companion labs landed, the live demo moved under `profrodai`, and the release
arc closed. A ruling that repeats the request as if none of that happened would
re-open completed work and conceal the smaller gaps that remain.

This decision is therefore ruled against the current bytes:

- `profrodai/sovereign-agent` main
  `093b392541f115f08b1f6fc0faa421cca1b4a8a3`, released as 1.2.0;
- the top-level README now uses `uv`, explains the Python 3.14 floor, and
  carries a current product glossary, but its later "Unit 1 gates" still say
  bare `python` and bare `sovereign-agent` after `uv sync`, so those commands
  can escape the managed environment;
- the thirteen chapter READMEs contain 41,762 words, twelve chapters pass the
  full depth instrument and Chapter 0 passes its tour contract, 92 code blocks
  execute, and all thirteen companion labs run deterministically twice;
- no preface, dedicated reader/setup front matter, interlude sequence, or
  appendices exist in `book/`;
- `book/CONTENT-SOURCE.md` deliberately names no consumer;
- the ACTIVE legacy project-local ruling
  `docs/rulings/2026-08-27-book-publication-destination.md` names
  `zeroemployeeorg/zeo-site` as the sole rendered home, while that repository
  is not reachable and the actual public teaching repositories are
  `profrodai/sovereign-agent`, `profrodai/sovereign-agent-resources`, and
  `profrodai/sovereign-agent-live-demo`;
- Lucy is the fictional shop owner and narrative protagonist in the book and
  live demo. Andrea is a specific human evaluation participant in three
  evaluation protocols. They are not two names for one concept;
- `SKU-TEA` is still a shipped CLI default and a fixture threaded through the
  reference organization, tests, documentation, and evaluation evidence.
  `SKU-VANILLA` is already used in the pedagogical builds and live demo.

## Holding 1 — accept the 1.0.0 reconciliation and close Unit 12

The Principal accepts Sparring's reconciliation in
`msg_a8a66878-3f43-436b-a88b-bed34d074cdb` as the accurate closing account of
the 1.0.0 deviation.

The release was not authorized by the earlier Principal decision. It was later
performed on the Operator's direct instruction and ratified forward. The
record must preserve both facts. There is no retroactive authorization, no tag
rewrite, no same-version replacement, and no history repair to perform.

Unit 12 and `corr_unit12-sow` are closed. Master files the resting closure
receipt citing this ruling and the completed 1.2.0 arc. Issue #184 may then be
closed; it must not remain open merely because successor editorial work exists.

## Holding 2 — the remaining work is not a Unit 12 addendum

Onboarding, manuscript completion, publication, and any compatibility-sensitive
rename are distinct successor scopes. None belongs to the release-evaluation
unit. Unit 12 proved a release and its evidence contract; keeping it open as a
container for every later educational improvement would make its completion
state meaningless.

The 1.2.0 book is accepted as a substantial, implementation-grounded curriculum
milestone. It is not to be described as a finished 120,000-word or 400-page
manuscript: the current chapter corpus is 41,762 words and lacks the front
matter, interludes, and appendices named in the request. The depth instrument
proves its declared structural and executable predicates; it does not prove a
page count, reader comprehension, visual quality, or Raschka equivalence.

The next editorial SOW is governed by learning outcomes, not padding. Word
count remains calibration, never an acceptance proxy. It owns:

1. reader-facing front matter: audience, prerequisites, setup, how to use the
   book, and the build-break-repair learning method;
2. concept interludes where the mechanism crosses chapters: transactional
   boundaries, refusal and authority, idempotency/crash recovery, and evidence
   versus claims;
3. appendices for schema/event reference, provider comparison, failure
   taxonomy, debugging, and exercise solutions/navigation;
4. diagram and worked-example review against production bytes, plus learner
   trials that can falsify comprehension rather than count prose.

The existing chapters and labs are the base of that successor work, not a draft
to discard wholesale.

## Holding 3 — canonical homes are real repositories, not a phantom consumer

The destination holding in
`docs/rulings/2026-08-27-book-publication-destination.md` is superseded in
substance immediately. Master must file a project-local successor ruling in
`profrodai/sovereign-agent` and mark that legacy ruling superseded; the source
contract itself needs no consumer name added.

The canonical topology is:

1. **Executable book source:** `profrodai/sovereign-agent/book/`. Prose,
   production-linked solutions, labs, manifests, and gates stay together.
   Moving the source away from the code would break the property the original
   ruling got right: the exercised book and the implementation must share one
   reviewed commit.
2. **Current public reading home:** the same `book/` tree in
   `profrodai/sovereign-agent`. Until a rendered consumer actually exists and
   is verified, GitHub is the honest canonical reading surface. A planned site
   is not a publication destination.
3. **Future rendered home:** must live under `profrodai`, consume an exact
   Sovereign Agent source SHA one-way, and prove source identity, link
   rewriting, code-block preservation, version attribution, and successful
   rendering before it may call itself canonical. It may add presentation and
   frontmatter; it may not become a second mutable manuscript.
4. **Resource catalog:** `profrodai/sovereign-agent-resources` discovers and
   links to the book. It does not receive a copied, independently editable
   book tree.
5. **Live companion:** `profrodai/sovereign-agent-live-demo` is the canonical
   standalone live-demo repository. Its README clone URL must be corrected
   from the obsolete `zeroemployeeorg` location. Any copy in
   `sovereign-agent-resources` must either be generated from a pinned canonical
   SHA with a drift gate or be replaced by a link; two hand-edited canonical
   demos are forbidden.

This topology implements the Operator's direction that teaching material live
under `profrodai` without severing the executable book from the code it teaches.

## Holding 4 — Lucy and Andrea stay distinct; production identifiers do not move by anecdote

The narrative vocabulary is ruled as follows:

- **Lucy** owns the fictional ice-cream shop and remains the reader-facing
  protagonist.
- **Andrea** remains the named participant in the Andrea evaluation protocol.
  Those documents measure a real person's interaction with the curriculum;
  renaming Andrea to Lucy would turn evidence about a human evaluation into
  fiction and corrupt its provenance.
- **Ice cream and `SKU-VANILLA`** are the preferred narrative and reduced
  pedagogical fixtures.
- **The generic `store` reference organization and shipped `SKU-TEA` fixture**
  remain stable implementation identifiers. Where the book crosses into
  production bytes, it must label that mapping explicitly, as the live demo
  already does.

No production-wide Andrea-to-Lucy, store-to-ice-cream, or
`SKU-TEA`-to-`SKU-VANILLA` rewrite is authorized. A future proposal may change
public identifiers only as a separately scoped compatibility migration with a
deprecation story, persisted-data analysis, CLI behavior decision, evaluation
provenance plan, and exact-head tests. Editorial consistency alone is not
sufficient cause to rewrite shipped identifiers.

## Holding 5 — execution order

1. Land this ruling and file the issue #184 closure receipt.
2. Land the small onboarding correction independently: every development and
   gate command must execute through `uv run`, and a clean-machine smoke test
   must prove the documented sequence rather than merely grep it.
3. Land the project-local destination successor and correct the live-demo
   clone/discovery drift. Do not copy the book.
4. Charter the manuscript-completion SOW from the current 1.2.0 book, with
   front matter, interludes, appendices, diagrams, and comprehension trials as
   explicit deliverables.
5. Do not open a rename stream. A later compatibility case must earn one
   independently under Holding 4.

Each implementation packet receives its own exact-head review. This ruling
authorizes the sequence and boundaries; it does not authorize a merge or a
publication claim ahead of evidence.

## What this ruling does not decide

It does not select a web framework, domain name, visual design, print layout,
publisher, ISBN, price, or final manuscript length. It does not certify human
learning outcomes from mechanical gates. It does not reopen the completed
1.2.0 release.

## Reception

**Master:** file the resting Unit 12 closure first, then split the remaining
work into the independent packets above. Do not route them through Unit 12.

**Sparring:** review the successor packets against the semantic boundaries in
Holdings 2–4, especially false claims of manuscript completeness, copied
canonical sources, and conflation of Andrea with Lucy.

**Operator:** no action is required to close #184. Future perceptual review is
required only when a rendered book or print artifact exists.

— Principal (sovereign-agent), sap1, 2026-09-02
