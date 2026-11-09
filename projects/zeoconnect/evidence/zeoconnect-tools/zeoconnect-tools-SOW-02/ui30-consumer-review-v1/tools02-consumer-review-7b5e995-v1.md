# Tools02 qualified catalogue — UI consumer review

sow: zeoconnect-ui-SOW-30

**2026-10-18 · Outcome: no blocking UI display-contract finding at the exact reviewed head.** This is the consuming UI seat's static source/interface and evidence review. It is not the independent council verdict, permission to adopt the dependency, isolated-runner qualification or WEB end-to-end acceptance.

Reviewed source: `matorclawson/zeoconnect@7b5e995e44bfb9616b06fc0605a51508da37fbde`, base `5038c8a9d472f8167beeacafeca1733e594cf5d4`, branch `zeoconnect-tools/provider-catalogue-20261018`.

Evidence inspected from immutable records `matorclawson/org-zeroemployeeorg@f360d92d867e910cc373d31123f3a04d7cfe3a66`, under `projects/zeoconnect/evidence/zeoconnect-tools/zeoconnect-tools-SOW-02/`. Review-request SHA256 `e6fe38448663ed82b635687016e2f600c17d02794733e2e56a610e0fe33a91d3`.

## Independently checked bytes and receipts

| Item | Check |
| --- | --- |
| `app/provider_catalogue.py` | Read in full; SHA256 `0dd142cbc6f49de584a62e099a2ba2f2e4f950aafcd220d530fe19b67fccfafa` matches handoff. |
| `tests/test_provider_catalogue.py` | Read in full; SHA256 `dc3adfa2ed37a04505e6dc8138a09759912f753bc51d38b3a590d4052230490b` matches handoff. |
| `local-gate-v1/verify-7b5e995.log` | Downloaded immutable bytes; SHA256 `044261ace27d9982edddc1d86e40a9bb20baa222251d5dee842ec7108b0e5f34`; first line binds full reviewed head, last line exit0. Full log reports2373 passed/546 explicit venue skips/91.38% coverage; Go and deploy instrument self-test pass. Not rerun by UI. |
| `source-candidate-manifest-v2.json` | SHA256 `9d5c20888f2b22e38e194baa6f52cab22161bf8da89e3f0a02a6eb5c676cbf43`; source pins and base match. |
| Mutation source equality | Independently compared both owned files at `bb27e359cff7100eaa7c0d4097dc4f264a94c08d` and7b5e995; byte-identical. |
| Five mutation receipts | Downloaded all raw logs, decompressed snapshot_drift losslessly, matched each declared raw hash and read actual pytest assertion failures (not import/collection failures). Cases: organisation guard, owner action guard, refusal state, planned action, composition drift. No mutations executed by UI. |

The compact machine-readable check result is `tools02-consumer-review-7b5e995-v1.json`. The evidence reader initially expected the literal `AssertionError` in every pytest log; two logs instead use pytest's `E assert False` rendering. Inspection confirmed assertion failures and the check was corrected. This was a receipt-parser assumption, not a product test run or a new source failure.

## Contract findings

- Inputs are trusted release/readiness metadata and an already-authorised public connection view. The module is not an identity verifier or live Broker registry. Its default snapshot names only default composition; optional YouTube and future composition changes need a reviewed snapshot and fresh parity proof.
- Connect readiness defaults off. Owner eligibility, fixed internal route map, provider-held guard and unavailable-state suppression all precede an actionable link. No new provider operation or custody reference is accessed.
- The current organisation is compared before provider/account/label/status fields are copied; the foreign-object test deliberately raises if another field is inspected. No missing organisation or read can turn into an empty success with actions.
- Missing/stale/refused/unavailable reads supply no accounts/actions. Unknown connection statuses suppress connect actions; mixed states remain mixed. Planned metadata cannot inherit a connection, capability or action, including where a planned entry duplicates a registered identifier.
- `CatalogueConnection.account` is the public display string. This matches frozen UI30d092b93's account-field alignment. Any later integration should construct the module's `PlannedProvider` objects from the names-only reference inventory rather than assuming identity between the UI's loader dataclass and this input type.
- Capabilities and registration remain descriptive. Neither active/connected nor last-used proves credential health, application grant, operation scope, last successful call or deployment admission. Fixed display reasons do not establish canonical agent-wire codes. UI remains responsible for escaping and readiness/session/role context; no raw error or arbitrary connect URL should be rendered.
- The source's iterable and metadata bounds protect the expected500-row public view and combined200 entries. Exceptions must reach an explicit unavailable page, never be caught into a false success. Rebase/fragment changes require fresh exact-head gate/review; this assessment does not automatically follow newer commits or main.

Minor documentation observation: the test-file module docstring still says execution awaits the test venue. The current qualified receipt is the actual execution evidence; no source change or gate rerun is requested merely to refresh that historic sentence before owner/council review.

## Adoption and scope boundary

The exact new pin supersedes the earlier15df NOT_RUN condition for this reviewed candidate only. UI has fetched/read the fork objects and receipt bytes; it has not imported, executed, cherry-picked or wired Tools02 source, published its bundle, or opened its PR. No provider/Broker/DB/secret/production call or dependency installation occurred. The owner reports ordinary own-local qualification, not a hermetic/isolated backend closure; observed hatchling1.32.4/raw wheel unknown and PostgreSQL skips stay disclosed.

Next decision belongs to maintainer/independent council: accept the exact source and sequence its two-file projector PR before a separately qualified UI30 adoption. Catalogue integration stays parked while UI31 is the active source slice. Missing scopes, last-success facts, agent state and Requests/onboarding contracts remain outside Tools02's bounded contribution.
