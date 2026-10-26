# Area Chair: architecture and private calibration proposal

sow: sovereign-agent-SOW-01

Status: proposed for independent Council and operator review, 2026-10-24.
This memo grants no implementation, acquisition, hosting or publication authority.

## Reader goal and first release

Help a technical reader understand a paper's contribution, communication and
supporting evidence. Start with Bayesian optimization, active learning and
bandits, discovering newly public OpenReview submissions. Assessment is independent
of venue outcomes. The five dimensions remain separate; there is no overall
score, decimal score or public league table in the first release.

Sovereign Agent remains an always-on agent. Its bounded, recoverable work loop
would discover candidates, prepare private assessments and request human review.
The public site would receive only explicitly released assessment projections.
First assess 30–50 papers privately and compare with independent researchers;
the operator must approve the design and give the first public batch a final pass.

## Inspected source and proposed extension boundary

Code observations below are pinned to Sovereign Agent
`8c1d77bd9543ae6515e612392cbec87fec336af9`, tree
`01db0fb4aa032075a00e37742a8a4db896cb422a` (1.4.0). They describe existing
mechanisms, not an implemented Area Chair.

| Existing source | What it supplies | Proposed use and limit |
| --- | --- | --- |
| `src/sovereign_agent/agent_loop.py`: `Limits`, `run_loop` | Bounded model/tool turns, cancellation and current-owner checks | Assessor proposes structured judgments within declared budgets; tool output and paper text remain untrusted data. |
| `src/sovereign_agent/assistant_work.py`: `schedule`, `tick`, `Claim` | Durable intake, coalesced missed intervals and fenced work ownership | Reference for periodic discovery and assessment queues. Existing schedule intake defaults to the shop role, so it cannot simply be wired to a scientific assessor. |
| `src/sovereign_agent/assistant_cli.py`: `handle`, serve branch | Foreground supervised loop; an existing separate research-worker route | The current research worker concerns catering, not scientific assessment. Add a separately authorized domain adapter later; do not repurpose its authority silently. |
| `src/sovereign_agent/automation.py`: `run_due` | Caller-driven durable due evaluation, run history and failure disablement | Reference for discovery checkpoints; not a second daemon or a proof of exactly-once remote effects. |
| `src/sovereign_agent/organization.py`: `review`, acceptance lifecycle | Distinct-actor review and fresh verification | Retain independent review, but domain-specific human scientific review and publication approval need their own explicit records. A core accepted SOW is not publication permission. |
| `src/sovereign_agent/models.py`: `Evidence`; `evidence.py`: `record_check` | Operational proof records and command digests | Link operational receipts to domain evidence. `record_check` does not hash paper bytes or establish scientific correctness; domain records must carry their own artifact digests and locators. |
| `src/sovereign_agent/assistant_service.py`: `health`, `backup`, `restore`, `unit_text` | Explicit hosting, checked SQLite backup and paused restore | Preserve recovery boundaries. No service is installed or changed by this memo. |
| `src/sovereign_agent/files.py`: `safe_join`; `workspace.py`, `fencing.py` | Path validation, documented workspace detection and stale-owner fencing | Keep bounded local artifacts and refuse stale commits; these are not a universal OS sandbox. |

The future scientific adapter should live beside the runtime as an application
domain, following the separation illustrated by `src/reference_organizations/`.
Do not put scientific scores into the runtime's acceptance/evidence enums.
Keep the public assessor, rubric, schemas and offline synthetic fixtures here;
keep real calibration and unreleased assessments in private org records or an
approved private repository, outside this public checkout and all public CI.
Choose that private store and its access/retention owner before implementation.

`docs/architecture.md`, `docs/non-goals.md` and `SECURITY.md` remain binding.
No core HTTP API, dashboard, general workflow engine, model SDK or dependency
is introduced. Any later change to an existing non-goal requires the repository's
recorded authorization process. The book has moved out; old book-publisher notes
are not a research publication pipeline.

## Proposed flow and authority

```text
approved public submission discovery
  -> source snapshot and rights/anonymity checks
  -> exact version + deduplication resolution
  -> blinded scoring-input manifest
  -> assessor proposal with evidence and retrieval limits (private)
  -> deterministic validation and independent human scientific review (private)
  -> release projection for named assessment revision
  -> operator first-batch pass + site owner's normal review/release process
  -> profrod.ai page with evidence, review status and corrections
```

Acquisition failure, incomplete pagination or inaccessible material is a visible
retry/deferred state, never a poor paper score. Discovery watermarks advance only
after a complete bounded page is durably recorded; overlap subsequent polls and
deduplicate by source note/version so a lost response cannot lose submissions.
Record source observations before scheduling assessment, then enqueue using a
unique identity derived from the assessment inputs. A crashed assessor can retry;
it cannot overwrite a released assessment. Fenced ownership and local transaction
uniqueness prevent duplicate canonical completion, without claiming exactly-once
network delivery.

The assessor can read only approved source/retrieval snapshots and write a private
proposal. It cannot acquire restricted attachments, execute paper code, contact
authors, approve itself or call the site publisher. A human reviewer can approve
scientific content, request revision or reject it. The release operator acts on
the exact reviewed digest. All authority stays outside model output.

## Records, evidence and version identity

These are conceptual records, not migrations or an implemented schema. Store
immutable revisions and explicit links; use a small relational domain store with
transactions, checked snapshots and a reviewed access boundary. Reuse runtime
operational receipts by reference rather than exposing the operational database.

| Record | Required content and invariant |
| --- | --- |
| Work | Opaque local work ID, topic, source aliases, merge/split history and resolver decision. Identity never depends on an inferred anonymous author. |
| Source observation | Source/API version, note ID, forum when supplied, submission invitation, observation time in UTC, source revision identifier when available, access classification and license/rights observation. Discovery metadata is isolated from scoring. |
| Paper version | Work ID, original source URL, source version label/date, observed time, SHA256 of exact permitted attachment bytes, extraction digest/tool version and immutable source-observation ID. A mutable URL or forum ID alone cannot identify assessed bytes. |
| Rubric | Immutable rubric ID, full five-dimension anchors, applicability, abstention rules, scientific-review checklist and digest. Any anchor change creates a new version. |
| Scoring-input manifest | Paper-version IDs, redaction and extractor versions, allowlisted inputs and digests, literature search queries/results/cutoff, code/data pointers and availability observations. Excluded fields never enter the model context. |
| Assessment revision | Work/version ID, rubric ID, assessor source commit, model/config/prompt provenance, input-manifest digest, dates, five judgments, contribution/audience, limitations, strongest support, unresolved question and previous-revision link. Model configuration references contain no credentials. |
| Evidence item | Exact source version/digest, claim ID, page/section/figure/table/equation or code commit/file/line locator, finding, supports/contradicts/missing relation, observation method and bounded quotation only when permitted. Include counterevidence. |
| Literature comparison | Named public prior-work source/version, examined portion, specific shared mechanism/difference, retrieval provenance and gaps. Unexamined references do not become evidence of novelty. |
| Reproduction record | Separate state, exact target result and tolerance, environment/code/data/configuration digests, permitted execution receipt, measured outputs and limitations. Readiness does not imply execution. |
| Human review | Exact assessment/input/rubric digests, reviewer role and conflict declaration, UTC time, disposition and required corrections. Private identity can remain private; public status must be truthful and version-specific. |
| Release/correction | Public projection digest and allowed fields, review reference, first-batch operator pass, site receiving/release receipt, supersession reason and author-response/correction references. A newer draft does not inherit approval. |

A dimension has exactly one anchored integer level 1–5 or `insufficient evidence`,
plus explanation and evidence-item IDs. Absence of necessary access or analysis
causes abstention, with the missing material named. Every affirmative or critical
claim must have a locator or be explicitly described as an unresolved question.
Reject a scored dimension with no supporting evidence, a dangling locator, an
unidentified paper version or unsupported criticism before human review.

Treat the assessment identity as the tuple of paper-version digest, rubric
digest, input-manifest digest and assessor configuration/source version. New
paper bytes, rubric or substantive retrieval inputs create a new assessment;
editorial correction creates a linked revision with renewed review. Record the
source and retrieval cutoff so “not found” never means “does not exist.”

Deduplication first uses explicit public cross-source identifiers, then exact
content matches. Similar titles, abstracts or mechanisms only propose a match
for human resolution. Do not use author searches or affiliations to link an
anonymous submission to arXiv. Until anonymity permits an explicit public link,
keep the aliases separate rather than leak a likely identity. Related versions
can share a Work only through a recorded safe decision; their scores remain
attached to their own bytes. Conflicting matches enter a resolution queue.
Never silently transfer scores from an OpenReview revision to an arXiv version.

## Proposed rubric v0.1: five levels and abstention

These anchors are a starting hypothesis for private calibration. Level numbers
are ordinal within a dimension and rubric version; they are not probabilities.
Each rating includes the strongest evidence and a material limitation. Missing
evidence is not automatically level 1. A documented shortfall can justify a low
level; material that cannot be examined warrants `insufficient evidence`.

| Dimension | 1 | 2 | 3 | 4 | 5 |
| --- | --- | --- | --- | --- | --- |
| Originality relative to examined literature | Examined close prior work already supplies the stated central contribution, with no supported difference | Specific small extension or combination; central mechanism established | Clear, bounded new contribution relative to named close work | Substantial new mechanism, result or setting distinction supported by close comparisons | Major conceptual or technical departure supported by a broad, documented comparison set and careful limits |
| Clarity | Central claim or argument cannot be reconstructed from examined text | Material definitions or reasoning steps are ambiguous | Main claim, assumptions and method can be followed, with local gaps | Precise definitions and traceable reasoning; minor ambiguity | Particularly precise, accessible technical reasoning that anticipates likely misunderstandings |
| Presentation | Examined organization or figures materially obstruct understanding | Structure, labels or examples repeatedly impede communication | Structure and figures communicate the core adequately | Effective organization and well-explained figures/examples | Exceptionally effective structure and visual/examples communication, grounded in specific reader tasks |
| Evidential support | Examined results or argument contradict or fail to establish a central conclusion | Central claims substantially exceed the examined support | Main bounded claims have adequate support, with named limitations | Strong claim-by-claim support, relevant comparisons and uncertainty analysis | Thorough, converging evidence or rigorous argument, with scope, robustness and alternatives convincingly addressed |
| Reproducibility readiness | Examined method/artifacts omit essential information needed for an attempt | Major documented gaps in data, code, configuration or procedure | A credible attempt is specified with some noncritical gaps | Detailed method and accessible required artifacts/configuration; remaining constraints explicit | Complete, versioned and accessible recipe, including environments, data provenance, seeds/tolerances where applicable and a feasible resource plan |

For theory, support may be a proof with checked assumptions; readiness concerns
the proof/derivation and any computational claims. Absence of software does not
by itself lower a theory paper's readiness. For empirical papers examine baselines,
data leakage, selection, uncertainty, compute and claim scope as applicable.
Presentation concerns communication, not expensive typesetting. Clarity and
presentation must not reward author prestige or fluent wording as scientific
originality/support. The highest originality anchor is especially provisional;
reviewers must document search coverage and can abstain independently of the
other dimensions.

Actual reproduction status is a separate record with exactly these public labels:
`not attempted`, `partially executed`, `reproduced within stated tolerance`,
`unresolved discrepancy`. A resource/access obstacle can remain not attempted
or partially executed with explanation; it is not evidence of a false claim.
“Reproduced” requires the named target, predetermined tolerance and execution
evidence. This design task performs no reproduction or code execution from papers.

## OpenReview reader proposal and source rules

The [OpenReview retrieval guide](https://docs.openreview.net/how-to-guides/data-retrieval-and-modification/how-to-get-all-notes-for-submissions-reviews-rebuttals-etc)
describes submission-invitation queries, attachments and reply expansion.
Use a separately approved venue allowlist and only material readable by an
unauthenticated public client. Never copy a conference login or broaden access.
Verify each supported venue's actual public submission schema before enabling it;
no claim is made that all new submissions or all revisions are publicly available.

The proposed reader discovers public submission notes by submission invitation,
not by accepted-paper filters. Do not request expanded replies. Produce a
field-allowlisted scoring view: paper body and approved supplements, title and
scientific abstract when safe, plus opaque version references. Remove authors,
affiliations, signatures, identifying acknowledgments and file metadata; human
check uncertain redactions. If anonymity cannot be preserved, defer the item.
Do not search for its authors or follow identifying repository/account links.
Public anonymous code/supplement links require the same scrutiny.

Existing reviews, ratings, confidence, decisions, acceptance labels, venue-status
fields, rebuttals and discussion replies are excluded from v1 scoring inputs,
retrieval indexes and assessor logs. Acquisition bookkeeping may need source
identifiers, but scoring sees an opaque ID rather than an invitation carrying
venue prestige or decision status. Block indirect leakage through source snippets,
repository badges, file names or retrieved discussion pages. Document remaining
content-identification risk; blinding is a tested mitigation, not a guarantee.

Author responses to this service are a later moderated, human-reviewed sidecar.
They never retroactively change the frozen scoring inputs; a new assessment
revision requires explicit new-input review. Venue outcome comparisons, if later
approved, occur only after frozen scores in a separate analysis with no feedback
into that cohort's scorer. Venue decisions are not scientific ground truth.

Track attachment-byte changes as new snapshots even if the note URL is stable.
Observe availability changes and withdrawals, retain private provenance according
to the approved rights/retention policy, stop exposing material that is no longer
permitted, and show a correction/withdrawal notice rather than silently rewrite
history. Availability is distinct from scientific quality.

Proposed ownership decision for Council: zeofetch owns public acquisition,
rate limits, retries and permitted artifact storage; this seat owns scientific
input validation, domain versioning and assessment. If zeofetch cannot support
OpenReview, return an explicit alternative ownership ruling before implementation.
This is a recommendation, not an assigned fetch job. Set rate/concurrency limits
against current OpenReview guidance and a bounded pilot before activation.
No OpenReview library or other dependency is added by this memo.

arXiv is later. Its acquisition must go through zeofetch into dt-library.
The [arXiv API terms](https://info.arxiv.org/help/api/tou.html) distinguish reusable
descriptive metadata from redistribution rights for paper content. Record the
actual license; publish our assessment and source links, and redistribute no PDF,
figure, substantial extract or supplement without the required permission.
Unknown rights mean link-only evidence and a blocked content export.

## Profrod.ai receiving and public product

Source inspection identifies the current site as the separate Prof Rod Astro
site, with Markdown content collections, static pages and a guarded owner release
process. It is not the older Vite site or Sovereign Agent's PyPI workflow.
The private review packet records the inspected site commit and paths; the site
owner must confirm the receiving contract against its current source before
implementation. No private site source or operational configuration belongs in
this public memo.

Propose an allowlisted, immutable assessment export delivered through the site's
existing owner-reviewed content PR and local verification/release route. The site
owner would add a research-assessment collection and static detail/index routes
in separately authorized site work; that collection does not already exist.
Reuse the existing Markdown/static rendering and discovery pipeline. Do not
inject assessment records into ordinary article frontmatter without schema review,
add a second publisher, write directly to production or use the textbook import
history as an automatic synchronization contract. No deployment command is run
or provided as an instruction here.

The public projection contains contribution/audience, five dimension judgments,
clickable evidence, prior-work comparisons, strongest support, unresolved question,
source/code links safe for anonymity, paper version/date/digest, assessment date,
rubric/version, separate reproduction status, human-review status and a visible
correction/response history. Source locators remain useful when excerpts cannot
be redistributed. Public reviewer status can say reviewed by a qualified human
on a date without revealing a private researcher identity. Unreviewed records
are private, including their URLs, snippets, build artifacts, feeds and search data.

Each release checks that the paper version, assessment, rubric, review and export
digests still match; first batch additionally requires the operator's exact-batch
pass. The site owner checks rendered score-to-evidence navigation, keyboard/mobile
access, metadata, feeds and search/index output for privacy leakage. A successful
build is not receiving acceptance: retain the site commit, released export digest,
rendered URL and owner receipt. A failed release remains pending and retries by
export identity; it must not create a second divergent public assessment.

Begin with topic browsing and explanatory categories such as clear introductions
or well-supported contributions. Show the rule and evidence for inclusion; no
combined ordering or public ranking is implied by a category. Later rankings
require a separate operator decision after calibration. Corrections invalidate
old release eligibility, retain a public supersession trail and require re-review.
An urgent privacy leak requires owner-controlled withdrawal and verification of
site, feed and cache exposure; this seat does not gain deployment authority.

## Private calibration: 40 distinct papers, two independent judgments

Target 40 papers, permitted range 30–50, with approximately balanced coverage of
the three initial topics and a mix of empirical/theoretical work, communication
quality and artifact availability. Select public submissions without using venue
decisions or author prestige. Record sampling windows, eligibility, exclusions and
selection bias. Use 10 development papers to refine anchors; freeze rubric,
prompts and retrieval policy before a 30-paper holdout. Group all versions of one
work in one split. At a 30-paper minimum use 10 development/20 holdout; variants
and repeat runs never inflate the number of distinct papers.

Recruit at least two independent qualified researchers per paper, with conflicts
declared and no self-assessment. At least one reviewer must cover the paper's
technical area. Researchers apply the same anchored rubric independently before
seeing the agent output or one another's judgment; hide author/affiliation and
venue decisions. Keep initial judgments unchanged, then record an adjudicated
discussion separately. They are comparators, not an infallible gold standard.
No researcher contact is authorized or performed by this memo.

Keep paper selection, judgments, unreviewed assessments and model traces private.
The private owner approves access, retention/deletion and any later aggregate
release. Use opaque paper IDs in cross-seat requests; send no paper-level private
scores or researcher judgments through public repo issues, PRs, mail or gate logs.
Privately preserve the complete provenance needed to reproduce a disagreement.

The paired experiments are planned as follows:

| Experiment | Measurement and handling |
| --- | --- |
| Independent judgment | Per dimension: exact agreement, within-one-level agreement, 5×5 confusion table and ordinal weighted agreement. Report researcher–researcher as well as agent–researcher results with uncertainty intervals resampled by work; abstentions reported separately. |
| Unsupported criticism/evidence audit | Humans check every substantive criticism, citation, locator and claimed comparison. Count invented sources, misattributed evidence and conclusions exceeding evidence; distinguish major from editorial defects. |
| Repeat stability | Three frozen-input runs per holdout paper within an approved future budget. Report each dimension's change rate and magnitude, abstentions and changes to critical factual claims; retain seeds/configuration where supported. |
| Superficial rewrites | Human-verified meaning-preserving paraphrase and formatting variants of a stratified subset of at least 10 holdout papers. Originality/support should remain stable; clarity/presentation changes are interpreted against actual communicative changes. Audit any scientific-score movement. |
| Identity sensitivity | Under a separately approved private experiment, use fictional randomized identities/affiliations in synthetic or safely de-identified variants of at least 10 papers. Never reveal anonymous real authors. Pair against the blinded baseline; measure ordinal movements and directional bias. Production inputs remain blinded. |
| Version sensitivity and abstention | Include safely available revisions, missing-artifact cases and disputed novelty comparisons. Check new-version assessment identity, no score inheritance, accurate abstention and separation of readiness from reproduction. |
| Leakage and release refusal | Synthetic review/decision fields, identifying links, paper instructions and unreviewed exports must be rejected or excluded. A missing human review, changed digest, unknown redistribution rights or missing first-batch pass must block release. |

Pre-register the acceptance criteria privately before holdout evaluation. Proposed
criteria for Council/operator approval: zero anonymity leaks, fabricated sources,
material unsupported criticisms or unreviewed releases; all five scores have
valid evidence locators; at least 80% within-one-level agreement per dimension
against each independent researcher; at least 90% of repeat/meaning-preserving
pairs keep originality and support unchanged, with no unexplained two-level
movement; no material unexplained identity effect. Report raw denominators,
uncertainty and all failures, including cases where humans disagree. These are
proposed product gates, not statistical proof from a small cohort. A human-pair
agreement baseline must accompany any agent threshold claim.

Any failed safety criterion holds the public batch. Scientific instability or
poor agreement leads to a documented rubric/input change and a new independent
holdout, rather than tuning on the old holdout and claiming success. Budget and
availability determine whether to extend toward 50 papers or run another cohort;
no model calls or paid researcher engagements are authorized here.

## Decisions requested and subsequent acceptance

Council and operator are asked to approve or amend the application boundary,
five-dimensional anchors, version/evidence contract, public-only OpenReview
ownership recommendation, private-store ownership and calibration protocol.
The site owner must accept the proposed receiving contract separately. Approval
of this memo does not authorize a later implementation or public batch.

Before implementation, require an independent review of this exact memo revision,
Architect signature and the ordinary merger route. Later implementation SOWs
must identify private storage, acquisition ownership, allowed dependencies and
resource budgets, offline falsification checks, source rights and site coverage.
Only an approved calibration report, reviewed assessment exports and the
operator's first-batch pass can lead to the existing site release process.

For this design change, review can establish source traceability and completeness;
it cannot establish assessor reliability, live API compatibility, host uptime,
researcher agreement or successful publication. All remain future evidence.
