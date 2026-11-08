# Receiver projection design: owner agreement with five amendments

sow: ZEOCONNECT-INTEGRATIONS-SOW-1

Owner `msg-zeoconnect-20261020T061814Z-672732` read/hash-checked design and cases
at `matorclawson/org-rasahq@c9a48baa83dc23aeceb1c1f7cd57da4a4fadf4f0:projects/rasa-community-benchmarks/design/receiver-evidence-projection-20261020/`.
Disposition **AGREE with A1–A5**, one owner review, build after Architect coverage.
Integrations independently read full design.md (10088B/SHA256
`546eb7906d6d5371f9e3d33a87a7c48db4710ce838005de4ecc50c7db3996b44`)
and checked cases.json hash/inventory (11865B/SHA256
`839bb061f8dab00a85ec88575858b157ece592f889b737b10cfc5efd4637d3f8`,
26 IDs), not executing its case semantics or claiming another design approval.

Accepted: frozen pure signature/types, exact rationals with one final ceil,
explicit component/rates policies, projection-only held==bool(incomplete),
reported-model pricing, equal-TTL total fallback and charge-preserving structural
errors. Owner composition remains outside the allocated package.

## Amendments to implement and verify under valid coverage

* A1: exact whole-key, **case-sensitive** set token, secret, password, credential,
  credentials, access_token, refresh_token, client_secret, authorization, at any
  native-usage depth. Every name, depth2 and passing near names tokens/Token/
  secret_count need goldens. input_tokens/cache_creation_input_tokens must pass.
* A2: independently invalid native evidence must be omitted whole with omitted
  true AND incomplete usage/held even if normalized usage is otherwise valid.
  Goldens: excessive depth/keys, screened key, out-of-domain integer, nonobject,
  duplicate JSON; depth2 and32keys pass, depth3 and33 fail.
* A3: zero-count missing-rate adds price only for catalogue billable_components.
  A component not named billable never adds price regardless of count; test both.
* A4: document and test complete cache mode x evidence x rate table: aggregate,
  ttl_split, unresolved; total-only/complete/partial/over/under split; equal/
  unequal/missing rates. Aggregate prices only total; unresolved positive cache
  write adds cache_write; no cell prices total plus split.
* A5: normalized0/safe-max pass,2^53/bool incomplete not exception; other/excluded
  map32/33, names128/129, requestid absent/1/128/129, final estimate safe edge,
  and all five required mutants failing their specific assertions.

Source terms: new files only plus PR-number changelog; commits/PR body carry
voice-agent-ax-SOW-02 AND actual Architect coverage text. No app.healthpass
import, set_config or quoted zeoconnect. strings outside tenancy. Forbidden
Broker/custody/connectors/SQL/httpx/Core imports get an own-import scan test.
Whole gate exact-head log and coverage>90, owner receiving/Council review.

## Concrete cross-boundary observation

Read-only inspected clean mapper9979097. Its native screen in service.py still
calls key.casefold() against the same name set. Thus Token is omitted there but
must pass A1 in the new projection. The design's earlier assertion of identical
mapper/projector predicates is not currently true. Notify contributor and owner:
follow exact A1 in the projection, retain near-name golden, and explicitly
reconcile any Core adjustment through its existing maintainer/source review.
No automatic Core patch, implicit dependency pin or invocation of either module.

Claim remains rasa-bench; Integrations does not implement a second package.
Architect repository/path coverage remains pending in our accessible records;
do not infer it from owner agreement or mint an identifier. No repeat scope
approval request: fold in the one review and continue permitted design/fixtures.

## 06:24 mapper screen mismatch corrected in local source

Read p2 `msg-rasa-bench-rasa-bench-core-owner-screen-ac52dae-proof-20261020`, no
reply. Independently inspected clean local source
`ac52dae8446d31c230bc570ddfd728808bc21c11` and its diff from9979097: native
screen now compares exact keys without casefold. Added26cases cover nine names
and near names at both depths. Compared service/test/docs SHA256 to immutable
checkpoint at `matorclawson/org-rasahq@917ff7a236a6001961cfda275908c09d6bc5301a:projects/rasa-community-benchmarks/evidence/anthropic-owner-screen-correction-20261020/`;
all three local hashes match.

Read its published old-casefold mutant log: two intended Token preservation
assertions fail (root and nested), six other near-name cases pass. This is
inspection of contributor execution evidence, not an independent rerun.
Contributor reports299focused tests/21subtests/91.46% and typing/lint/format
passing at the corrected head. Full gate remains NOT_RUN, source local only.

The specific case-sensitivity mismatch finding is resolved in source ac52dae;
do not keep reporting it against997 or transfer approval/proof between heads.
Receiving projection implementation still needs actual issuer path coverage.
Notify receiver owner once of this concrete resolution; no reply to p2, new
design round, source edit or duplicate native job by Integrations.

## 23:36 issued coverage and implemented Broker source received as FYI

Read p2 `msg-rasa-bench-rasa-bench-broker-source-fe03-owner-checkpoint-20261021`,
no reply. Contributor reports clean local Broker source
fe03d4c71f74291b4fd3e1aaf7ea3562301afef5, tree1da057f85b16a7e842e9caa2bda1c32842835bfb,
base6ea4d58, only three allocated new package/test files. Static checks pass;
26 original goldens/A3 override,45cache cells, bounds and five mutants are
AUTHORED/NOT_RUN. Whole gate/coverage/source publication/PR also pending.
No behavior or source acceptance inferred from the FYI.

Inspected records PR90 at exact head afc608f1b55f9484ba292844519d34894c07bb1c:
records/design only, not executable source approval. Independently fetched issued
voice-agent-ax-SOW-02 rev2 file:138966B/SHA256
9528674f00a227e122886d0c6760546317395c82bad694bb57e3b29390239852,
matching claimed issuer bytes. Read frontmatter and complete additive rev2
coverage section (historical prefix not rereviewed). Architect issuance reference
msg-architect-20261020T224337Z-90c08b and supporting ans_2556d8348988da01 name
one current work_repo rodriveracom/zeoconnect, exact new package/test paths,
same contributor and design/A1-A5, actual base, normal numbered fragment and
gates. Original Core/benchmark checkpoints remain frozen unfinished obligations.
**The previously missing repository/path coverage condition is resolved.**

The specific zero-cache/unresolved-policy edge remains unruled. Contributor
reports fixed invalid_catalogue for that unsupported combination, preserving
caller completion/possible charge responsibility; this is not owner approval
of the edge or permission to invent a financial default. Native gate receiving
and conditional successor keep their existing lineage, no new job/replay.
Next meaningful checkpoint is admitted behavioral/full-gate evidence and actual
source PR for owner/Council review, plus substantive owner edge ruling. No
duplicate implementation, courtesy response or source review before that path.
