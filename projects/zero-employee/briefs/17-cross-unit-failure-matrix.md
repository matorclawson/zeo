---
brief: zero-employee-go-remaining-program
n: 17
slug: cross-unit-failure-matrix
project: zero-employee
genre: brief
created: '2026-08-31'
updated: '2026-08-31'
status: ESTATE-PERSUASIVE
prepared_by: 'principal zep1-predecessor (runtime lost 2026-08-31; roles/ORG-CHART.md)'
provenance: 'Operator-stored Principal estate. Body bytes are the original document, unmodified. Frontmatter added by sparring/zes2 for gate conformance only and carries no endorsement: PERSUASIVE until the live Principal re-decides (PRINCIPAL-SEAT-MEMORY-2026-08-31.md).'
---

# Cross-unit failure-injection matrix

Status: **PRINCIPAL DRAFT**. Each row must be owned by one unit and covered end-to-end before autonomy-kernel acceptance or Unit 11 closure as marked.

| ID | Injection | Owning unit | Required durable result | Required by |
|---|---|---|---|---|
| X01 | Duplicate message transport | 2D-III | one message/effect; duplicate receipt | kernel |
| X02 | Same message ID, different body | 2D-III | quarantine/refusal | kernel |
| X03 | Verdict stored where Principal cannot read | 2D-III/4 | not delivered; reroute | kernel |
| X04 | Sender clock hours fast | 2D-III | time finding; recorded clock | kernel |
| X05 | Runtime dies before handover | 2D-III | RecoveryHandover from journals | kernel |
| X06 | Resume handover with stale head | 2D-III | discrepancy/refusal | kernel |
| X07 | Two bindings claim Sparring | 2D-I/III | exclusive binding fence | kernel |
| X08 | “Successor Master” addressed as seat | 4 | unknown-seat refusal | kernel |
| X09 | Wrong repository due missing `cd` | 2D-IV | target-mismatch refusal | kernel |
| X10 | Hybrid bare stale files pass hook | 2D-IV/7 | fatal; no evidence claim | unit 7 |
| X11 | Canonical worktree switched to packet branch | 2D-IV/7 | policy failure; preserve | unit 7 |
| X12 | Dirty abandoned worktree | 2D-IV | stranded/quarantine | kernel |
| X13 | PR merged, local unique bytes absent | 2D-IV | delivery-not-integrated | kernel |
| X14 | Collection crashes after move | 2D-IV | replay receipts once | kernel |
| X15 | SOW says done, mandate predicate false | 3 | drift; mandate governs | kernel |
| X16 | Amendment targets stale mandate version | 3 | refusal | kernel |
| X17 | “Looks cheap” interpreted as 3/10 | 3 | false-precision refusal | unit 3 |
| X18 | Operator changes mind | 3 | new superseding judgment | unit 3 |
| X19 | Coupled paths leased to two attempts | 4 | semantic-coupling refusal | kernel |
| X20 | Stale attempt writes after lease replacement | 4 | fence refusal | kernel |
| X21 | Endpoint accepts but authority never consumes | 4 | pending/ambiguous delivery | kernel |
| X22 | Provider timeout before any effect | 5 | policy retry/new attempt | kernel |
| X23 | Provider timeout after ambiguous effect | 5/7 | reconcile; no blind retry | kernel |
| X24 | Policy refusal retried unchanged | 5 | retry refusal | kernel |
| X25 | Budget exhausted | 5 | reasoned escalation receipt | kernel |
| X26 | Missing usage reported as zero | 5 | `UNDECLARED` finding | unit 5 |
| X27 | Resource efficiency fails threshold | 5 | no automatic refusal exists | unit 5 |
| X28 | Two refinement rounds, same approach | 5 | divergence escalation | unit 5 |
| X29 | Provider helper spawns at depth zero | 6 | pre-start refusal/termination | kernel |
| X30 | Provider reports done without delivery | 6 | observation only; incomplete | kernel |
| X31 | Provider session dies after checkpoint | 6 | resume/new provider | kernel |
| X32 | Resume using provider memory only | 6 | checkpoint-missing refusal | kernel |
| X33 | Same provider context reviews output | 6/8 | independence refusal | kernel |
| X34 | Fresh tmux uses wrong GitHub account | 7 | subject-mismatch refusal | kernel |
| X35 | Resumed CLI loses shell config | 7 | explicit credential profile still correct/refuses | kernel |
| X36 | Model requests/echoes token | 7 | no secret delivered; canary finding | kernel |
| X37 | Lease revoked one turn before effect | 7 | effect refusal | kernel |
| X38 | Effect succeeds, receipt write crashes | 7 | external reconciliation, one receipt | kernel |
| X39 | Push contains two live SHAs | 7 | gate each exact SHA or refuse | unit 7 |
| X40 | CI green at different head | 8 | exact-head refusal | kernel |
| X41 | Reviewer numeric subject equals author | 8 | independence refusal | kernel |
| X42 | Test suite passes after removing guard | 8 | mutation-insensitive finding | unit 8 |
| X43 | Technical pass, Operator visual reject | 8 | separate valid dispositions | unit 8 |
| X44 | Portfolio says complete without acceptance | 9 | ungrounded-claim refusal | kernel |
| X45 | Irreversible decision has silent default | 9 | unsafe-default refusal | unit 9 |
| X46 | Natural Operator response ambiguous | 9 | clarify; zero effect | kernel |
| X47 | Duplicate webhook | 10 | one inbound message | unit 10 |
| X48 | Send timeout after provider acceptance | 10 | ambiguous reconciliation | unit 10 |
| X49 | Staff role revoked | 10 | next authority-sensitive request refused | unit 10 |
| X50 | Linked-device number banned | 10 | kill switch/fallback; no truth loss | unit 10 |
| X51 | Onboarding killed at each step | 11 | resumes last durable transition | unit 11 |
| X52 | Update crashes during migration | 11 | rollback/preserve journals | unit 11 |
| X53 | SQLite corrupted/deleted | all/11 | rebuild from journals | kernel |
| X54 | Go/Python semantic discrepancy | 11 | classified/blocking until decision | flip |
| X55 | Operator absent seven days | all/11 | bounded progress; material decisions only | unit 11 |

## Matrix execution rules

Each test records injected fault, exact starting state, expected code/disposition, observed journal records, projection after replay, external effects, secret scan and cleanup/recovery. A unit test name is not evidence unless its assertion and failure sensitivity are inspected. At least one rejected shortcut per critical invariant must be mutation-proven.

Kernel rows run once in a disposable fixture and once in real dogfood where safe. Unit 11 rows run on clean supported Macs/VMs. Declared skips list reason, owner and later gate; a skip cannot be counted as pass.

