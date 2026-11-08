sow: zeo-rt-pr-SOW-02

# Static fixture matrix and resolved Open boundary

This is a documentary fixture specification, not executable tests or passing evidence. Runtime ans_56cef8eccd13f9ac explicitly authorizes this independent work while source start remains HELD. No source, gate, formatter, borrowed profile, reader writer or publication admission is granted. Approved source observation is clean base482801237e5f1901ca7af9565c14b95c1b7f3434 in /Volumes/ZeoWork/zeo-rt/worktrees/prlint-sow02-20261018.

## M2 is resolved

Architect ans_63d21304631f1d03 rules Open must not create with a nil/unadopted authoritative SOW reader or missing required inputs: REFUSED or UNAVAILABLE, never successful UNVERIFIED Open. Council ans_eeaeb09da807a358 and Runtime ans_56cef8eccd13f9ac confirm this supersedes Council M2(a) and its dependent P3 advice. Historical proposal SHA2560393290b1dd9e32ce6ab8d59cada3c6403d1500efd3931b0237f0a4c69ef6797 stays unchanged; it records the earlier pending state.

Proposed exact mapping for re-review: explicit policy refusal or resolver error => Open exit3; missing/unadopted required reader, missing required rule or required info/skipped => Open exit6, created=false, no CreatePR. Lint still produces a complete diagnostic document with readiness=unverified and exit7; do not encode this diagnostic classification as a transport error from Lint. Open must inspect classification explicitly before effects. Unknown-create recovery retains original outcome; unverified classification cannot justify a second create or new implicit publish. Existing-PR lookup cannot bypass required binding or receipt checks. This mapping awaits Council/Runtime reporting agreement, not authority to start source work.

## Required inventory

Council source/policy contract is pinned to rodriveracom/zeocouncil@da4b94602999db38a8ca7379a6e96fa5d11a3280 and its internal/lane/precheck.go. Config SHA2563b90a8917cb8b3d5d57a4a404a44e32b184da555e2694afa9f69da76a5d04847; policy SHA2560515d5fb675667e8055e1a06356ad070d259f510b84ca5d22dd06d3e700d23d7. Source pins do not prove installed equality. Consume Council results; do not copy its engine. Required inventory includes one_ready_pr even though its intake flag is false.

Each row below defines five separate synthetic fixtures: set only that rule to ok, info, skipped, absent or refuse against an otherwise complete all-ok envelope. For ok the expected lint result is ready/0; for info, skipped or absent it is unverified/7; for refuse it is refused/3. Open creates zero PRs for info/skipped/absent (proposed exit6) or refuse (exit3). The all-ok control is synthetic: current real architect_own info and nil resolver cannot satisfy it or establish actual admission.

| Fixture prefix | Rule | Source | Concrete incomplete/refusal input to preserve |
| --- | --- | --- | --- |
| R01 | unlisted_repo | Council | repository not served; no guessed config scope |
| R02 | no_installation | Council | installation read error, skipped read, or explicit no installation |
| R03 | draft | Council | draft info is not ready; retain original diagnostic |
| R04 | base_ref | Council | non-main base refused by Council |
| R05 | not_fork | Council | absent head repository; wrong fork refused; exemptions remain owner policy |
| R06 | prefix | Council | absent/unlisted seat prefix; do not substitute branch-derived identity |
| R07 | architect_own | Council | current unopened commit provenance info remains unverified |
| R08 | title | Council | title not asked, empty, control character, invalid UTF-8 or over limit |
| R09 | body_sow | Council | body not asked or no SOW line; presence is not minted binding |
| R10 | one_ready_pr | Council policy | another ready PR refused; partial/failed read and skipped read unverified |
| R11 | clone_origin | local | wrong fork/push URL or pushable upstream refused |
| R12 | body_sow_grammar | local policy | absent/malformed/conflicting SOW line; exact line1 requirement separately retained |
| R13 | commit_sow_grammar | local policy | unreadable/incomplete range, missing line or bounded range exceeded |
| R14 | sow_resolves | local owner reader | nil/unadopted reader unverified; actual resolver error or negative result refused |

R01.ok through R14.refuse are 70 fixture specifications, not 70 test results. Do not synthesize actual policy refusals from missing reads; preserve Council diagnostic and classify completeness separately.

## Boundary and precedence fixtures

| ID | Input / trigger | Required observable result |
| --- | --- | --- |
| B01 | malformed invocation plus any other condition | usage2; no create |
| B02 | malformed JSON/schema or mismatched repo/branch/head identity plus refusal | unavailable6 before refused3; no create |
| B03 | duplicate rule id, including same-result duplicate | unavailable6, no successful classification or create |
| B04 | unknown rule result value | unavailable6, never coerced to ok or ignored |
| B05 | one explicit refusal plus required info/skipped | lint refused3; preserve both diagnostics; Open refused3 |
| B06 | multiple missing/unknown required inputs | lint unverified7; deterministic ids, no invented ok; Open unavailable6 |
| B07 | exact all-ok synthetic control and complete binding/head observations | lint ready0 only; does not grant full-gate receipt or live create authority |
| B08 | extra recognized optional diagnostic | retain it; no invented required policy; explicit refusal still refuses |
| B09 | nil resolver with ok body grammar | sow_resolves unverified; lint7, Open6, zero creates |
| B10 | resolver error versus negative lookup | retain existing refusal behavior; lint3/Open3 |
| B11 | missing sow_resolves after body grammar failure versus success | explicit grammar refusal wins3; otherwise missing binding unverified7 |
| B12 | one_ready_pr partial/read failure/skipped | unverified7, Open6; no waiver invented |
| B13 | another ready PR / same-branch recheck | other-branch refusal retained; same branch alone proves neither exact head nor binding |
| B14 | local head changes immediately before CreatePR | refuse before create; precheck echo is no atomic freeze |
| B15 | remote/local head mismatch | refusal remains; no new implicit push or qualification |
| B16 | existing PR returned before required binding checks | no early successful exemption; verify required owner checks first under agreed seam |
| B17 | create outcome unknown / response parse failure | retain original unknown state and recovery checkpoint; no duplicate create or claim of success |
| B18 | lint or Open dry-run with incomplete inputs | diagnostics only, zero create/sign/gate/publish; dry-run is no admission |
| B19 | zeo pr hook check branch-only skipped inventory | existing hook behavior unchanged; no new completeness exit7 imposed |
| B20 | body has same valid SOW line twice or line not first | policy requires exactly one and body line1; current grammar may accept repetition, so fixture must expose this gap without silently changing shared policy |
| B21 | two commits cite distinct minted SOWs | do not invent all-commit equality rule; require coverage of each and current adopted commit policy, ask owner about cross-SOW range |
| B22 | missing installed config, main config readable | name checked-against-main limitation and missing installed input; never claim installed equality |
| B23 | unsupported required-rule inventory or config provenance | name unsupported contract; do not guess a serve config digest from file hashes |
| B24 | operational failure1 or existing not_found4 path | preserve existing meanings; do not recast as readiness. Only comparable classification order is2/6/3/7/0 |

Fixtures must assert original diagnostic preservation and effect counts, not just booleans. Future admitted execution needs baseline pass plus meaningful failing cases; no mutation kill can be inferred from this static table. Candidate tests, race/full gates, formatting and receipt publication remain owner-admitted work only.

## Reporting proposal needing an explicit decision

Keep schemas zeo.pr-lint/v1 and zeo.pr-open/v1 only if Council/Runtime accept additive fields. Proposed Document fields: readiness enum ready/refused/unverified; unverified_rules array of ids in inventory order, then any owner-approved additional required ids. lint.ok is true only when ready. Rules/provenance remain unchanged. Proposed Open carries the same fields inside existing lint, avoiding a second conflicting top-level classification. A missing required input cannot produce created=true or a successful existing-PR shortcut under M2.

Proposed RESULT examples with distinct placeholders:

```text
RESULT zeo pr lint unverified rules=<rule_count> refused=0 unverified=<unverified_count>
RESULT zeo pr lint refused rules=<rule_count> refused=<refusal_count> unverified=<unverified_count>
RESULT zeo pr open failed unavailable=required-inputs unverified=<unverified_count>
```

Lint exit7 is not ready: unverified. Preserve usage2, malformed/unavailable6 including duplicates, refusal3, then unverified7, then ready0; operational1/not_found4 retain their existing verb paths. JSON goes to stdout and RESULT/diagnostics follow existing framing. Help/docs must document the final owner-agreed mapping. Questions for Council: confirm nested-only Open classification and exact RESULT tokens; confirm missing-input Open6 while explicit resolver-error Open3; define optional extra-rule and mixed operational-error handling without changing hook semantics. No successful create-on-unverified example survives M2.

## Work and review state

SOW records merged via org PR916. Historical proposal is carried in Ledger org PR920, head5260ac28aae8b9f283c0e268f784dfb1b540dcec, independently observed OPEN on this check. Its exact-byte documentary verdict is separate from approval of this new matrix or future source. No source PR, worker, gate or admitted publisher is claimed. Source worktree remains at approved base48280123; previous source candidates remain frozen. Next executable source outcome still needs explicit Runtime source-start/venue plus Council reporting re-review.
