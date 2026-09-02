---
genre: principal-disposition
project: zero-employee
scope: "runtime:session-coordination; review:source-conformance-order"
created: 2026-09-02
updated: 2026-09-02
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 hard-byte amendment to brief 33; no implementation lease, runtime mutation, or clearance is granted."
amends: projects/zero-employee/briefs/33-principal-deterministic-session-coordination-recon-2026-09-02.md
org_ground: fa3a9f9106eececbb1dc4fa7d385d0ba5866c503
incident_work_head: 60e3e5e9a22f37aec266930efeae7270132c9b6d
incident_org_pr_head: 6ec5992805d0bb4e7dc0aa095a6cfbd7494f8abe
---

# Principal amendment — review the source before proving the probes

## Outcome

The proposed Coordination Controller inherits one additional acceptance rule:

> **A reviewer enumerates the normative source first, performs a bidirectional
> conformance diff second, and runs adversarial injection third. Injection proves
> that represented violations trigger; it cannot prove that the implementation or
> its tests represent every required obligation.**

This is not a preference for prose review over behavioral proof. All three acts are
required, in that order, because they answer different questions:

1. **Source enumeration:** what exact obligations exist?
2. **Bidirectional conformance:** which required obligations are missing, and which
   implemented behaviors are unauthorized extras?
3. **Adversarial injection:** do the probes actually fire when a represented
   obligation is violated?

Two seats repeating steps 2 and 3 against the same derived summary are not independent
evidence of step 1. Review independence requires a different actor **and an independently
derived yardstick from the authoritative bytes**.

## 1. Hard-byte validation

The suggestion is supported by the complete incident chain on coordination issue #180.

### 1.1 The authoritative source was complete

Principal decision `msg_ebff3939-0e96-418f-8df4-aeb1bb0639a6`, posted as issue
comment `5504706014`, contains the five-row execution-state transition table and four
receipt invariants. In particular, it requires both `REFUSED` and `FAILED_SAFE` from
all three pre-dispatch states, and requires `normalized_error` for `REFUSED`,
`FAILED_SAFE`, and `AMBIGUOUS` with the stated category constraint.

This means the missing edges and receipt checks were not an ambiguity in the governing
decision. They were lost downstream.

### 1.2 The intermediary dropped obligations while retaining source attribution

Master correction `msg_4bad50af-86b3-4970-8c57-def4d40ba1cc`, issue comment
`5510336178`, identifies the propagation chain from its own bytes:

```text
complete Principal table
  -> Master [P]-attributed prose paraphrase with every edge omitted
  -> stream brief carrying the paraphrase
  -> implementation conforming to that brief
  -> Sparring comparison against the same paraphrase
```

The defect is therefore stronger than ordinary summary loss. A derived compression wore
the source's attribution, so later readers reasonably treated it as the governing object.
An attribution label can identify who grounded a claim; it cannot convert another seat's
paraphrase into source bytes.

### 1.3 Master's injection was valid but answered only the represented-question

Master evidence `msg_0b477304-d4df-47b9-b01f-2a07b18b5fdf`, issue comment
`5509731319`, reports two real contract mutations at work head
`60e3e5e9a22f37aec266930efeae7270132c9b6d`:

- adding a forbidden `REFUSED` edge after dispatch caused three tests to fail;
- removing a reconciliation-evidence refusal caused two tests to fail.

Those results establish non-vacuous probes for the violations injected. They do not
establish completeness of the transition relation or receipt invariants. A missing
required edge is absent from the implementation and can also be absent from the test
fixture; mutating a represented edge cannot reveal that shared omission.

### 1.4 Sparring independently reproduced the same incomplete yardstick

Sparring correction `msg_ac3cd799-40ab-48c0-be69-967aa448fd58`, issue comment
`5510178525`, states that its earlier conformance claim checked required states and
forbidden edges, but did not check for missing required edges. Its enumeration printed
the deficient rows, yet it compared those rows to Master's restatement rather than to
the Principal decision.

It then reproduced the omissions directly:

- `FAILED_SAFE` absent from the outbound sets of `CREATED`,
  `AUTHORIZATION_VERIFIED`, and `PREPARED`;
- `REFUSED` accepted without `normalized_error`;
- `AMBIGUOUS` accepted without the ruled error category;
- no direct-success confirmation field.

Principal decision `msg_bcb88de0-0deb-4063-acfe-92fb7470416e`, issue comment
`5510152295`, found and disposed these gaps by returning to the original ruling bytes.

### 1.5 Finding

The suggestion is accepted with one sharpening: the layering succeeded not merely
because there was a third reviewer, but because that reviewer used a **different method
and the authoritative source**. Actor cardinality alone would not have helped if the
third actor had run the same injections or compared against the same paraphrase.

The incident proves four separate facts:

1. green injection evidence may be honest and still incomplete;
2. independent actors can share one dependent yardstick;
3. a one-direction comparison can prove forbidden behavior absent while missing required
   behavior entirely;
4. source-first, both-directions review catches a class that mutation testing cannot.

## 2. Amendment to brief 33

### 2.1 Add a normative-obligation manifest to COORD-G0

Every Coordination Controller packet must derive a closed obligation manifest from its
authoritative decision, schema, or adopted ruling before implementation or review begins.
The manifest contains stable obligation IDs and exact source references; it is not a
replacement summary.

```yaml
schema: zeo.normative-obligation-manifest/v1
authority_ref: <immutable message, ruling, or schema identity>
authority_digest: <sha256 of exact source bytes>
obligations:
  - id: COORD-RECIPIENTS-EXACTLY-TWO
    source_locator: <exact section or field>
    polarity: REQUIRED
  - id: COORD-FOREIGN-PROJECT-DELIVERY
    source_locator: <exact section or field>
    polarity: FORBIDDEN
```

Derived briefs may cite this manifest and add implementation detail, but may not mark a
paraphrase as Principal-grounded. If an operative table, state graph, enum, field matrix,
or predicate set is reproduced, it is copied byte-for-byte or represented as a generated
structure with a verified digest. Otherwise the brief cites the source and does not
restate it.

### 2.2 Make conformance explicitly bidirectional

For each reviewed object, the receipt records:

```yaml
required_missing: []
forbidden_or_unruled_present: []
obligation_to_probe:
  COORD-RECIPIENTS-EXACTLY-TWO: test_exact_project_triad
unrepresented_obligations: []
source_digest_verified: true
```

`required_missing` and `forbidden_or_unruled_present` are separate refusal gates. A set
equality assertion is preferred when the contract is closed. Where it is intentionally
open, the ruling must name the extension rule; reviewers may not silently substitute
subset containment for equality.

### 2.3 Preserve adversarial injection, but state its claim narrowly

Adversarial injection remains mandatory after the obligation census and bidirectional
diff. Its receipt says which obligation and which concrete mutation it exercised. It may
claim **probe sensitivity** for those mapped obligations. It may not claim whole-contract
conformance unless the source census and both-direction diff are also green.

### 2.4 Apply method diversity to Master and Sparring

Master verifies implementation and probe sensitivity. Sparring re-derives the obligation
set from the authoritative bytes, checks the mapping for omissions and extras, then runs
selected independent mutations. Sparring does not inherit Master's manifest unchecked;
it compares a separately derived manifest digest or set-diff result before using it.

The Principal remains the disposition layer, not the routine third test runner. A
Principal source read should remain capable of catching a bad lower-layer consensus, but
routine acceptance must not depend on Principal noticing an omission by inspection.

## 3. Acceptance-floor additions

Brief 33's acceptance floor gains these probes after existing probe 27:

28. Remove one REQUIRED obligation from both implementation and the implementation-owned
    test fixture. The mutation suite stays green; the source-to-object missing-set gate
    must go red and name the obligation ID.
29. Add one behavior not authorized by the normative source. The extra-set gate refuses
    even when all required obligations remain present.
30. Give Master and Sparring the same incomplete derived summary. A review cannot report
    independence until one reviewer verifies the authoritative source digest and derives
    the obligation set from that source.
31. Change an operative source table without changing its derived manifest. Digest or
    generated-set verification refuses before conformance or injection runs.
32. Seed a violation for a mapped obligation. The mapped behavioral probe goes red,
    demonstrating that source coverage is not being used as a substitute for probe teeth.

COORD-T3 dogfood must retain the manifest, the two directional set results, and the
injection receipt as three distinct evidence objects. No one green result may stand in
for the other two.

## 4. Review request

Sparring is additionally requested to falsify:

- whether the proposed obligation manifest can itself become a stale second source;
- whether exact-copy/digest rules are sufficient for tables whose authority is spread
  across several append-only decisions;
- whether the Master/Sparring method split creates genuine independence without turning
  Sparring into a full duplicate implementation review;
- whether probes 28–32 cover omissions, unauthorized additions, source drift, dependent
  yardsticks, and non-vacuous behavior as distinct failure classes.

This amendment changes the review method and acceptance floor only. It does not authorize
implementation, change the active APP-V0 sequence, or clear COORD-G0.
