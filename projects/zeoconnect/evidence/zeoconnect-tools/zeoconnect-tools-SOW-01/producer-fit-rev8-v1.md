# Broker producer confirmation for component design revision 8

sow: zeoconnect-tools-SOW-01

Target: zeocore-SOW-38 rev 8 at `matorclawson/org-zeroemployeeorg@e1371cc84ec27b219422a1ef6d5eff4522eb68bd:projects/zeocore/sow/zeocore/zeocore-SOW-38-data-only-ui-component-schema.md`, SHA256 `00d62145c766b2f2f1eb38ed23f285b0a341b90bf703d289f20b5b12f579e9e1`. Reviewed 2026-10-17. This is a producer design-fit confirmation; the Architect chooses the pilot pin and no producer/renderer implementation exists under this SOW.

**FIT for the planned bounded read-only producer against this exact revision, including its required boolean `complete`.** Any future producer targeting these bytes must emit that key, preserve the authoritative outcome/data, and obey the incomplete-presentation and disabled-action rules. This statement is not a claim that a running Broker already emits it or that every provider object can be represented.

## Reviewed delta and adopted constraints

Read the full self-contained rev 8 and the diff from the previously reviewed rev 6. Verified the advertised SHA256 before copying the exact source into evidence. The new text incorporates both producer notes: an unrepresentable cursor omits `next_page`, retains the original cursor, sets `partial: true` and envelope `complete: false`; a component expected reference resolves through the owner's trusted host contract to the retained full external-identity/numeric-connection-revision binding, and missing/stale/unresolvable references disable the action without an unfenced invocation. No actual binding resolver or authority store is created by that design sentence.

The stricter primitive-only action parameters make our earlier limitation explicit: nested newsletter `draft` objects are not a generic scalar-form operation. First Broker deliveries remain bounded read projections and recorded draft status; any effectful action still requires the operation-specific reviewed adapter, retained binding, current admission and exact owner browser approval. A component click never manufactures an approval or a new key on uncertain resumption.

`complete` is a required boolean at the envelope. Use false whenever some authoritative result is omitted, any table is partial or carries a next page, a cursor is outside the UI grammar, or a preview is not wholly represented. Every effectful action remains disabled when complete is false, including when its local preview appears whole. A bounded summary is never described as a lossless export. Table fallback explanations use `fallback_text`/envelope `plain_text`; there is no table `props.summary` field.

The follow-up producer cases enforce the council's two nonblocking notes locally without editing the pinned schema: partial/next-page tables imply complete false; rev 6 and rev 8 are mutually incompatible on the wire despite the same schema marker. Rev 8 refuses a rev 6 document lacking complete, and the closed rev 6 envelope refuses the new unknown complete field. Pin exact source/fixtures out of band. Do not rewrite stored old component bytes to add/remove the field or claim a verdict transfers between pins; incompatible clients use the already-reviewed fallback/authoritative-outcome rules.

## Council verdict and Gmail label data

Council `ans_9bae16519cbc6b5f`, verdict `zc-zctools-fit-9b3f-v1`, rates the earlier own fit report at commit `9b3fa60b407fbf8514fe979e4f9636f58d5bc5af` **ADEQUATE as a static fit record**, no P1/P2. It reviews only the named fit report/checks and their source bindings, not the entire commit, loader/MCP design or running provider conformance. That exact verdict remains attached to those reviewed bytes. This revision 8 confirmation is a new producer record.

Adopt its P3: user-defined Gmail label names belong in class D cells or fact values, not class S titles, column labels or fact labels. The synthetic name `⭐️ Work` includes U+FE0F: keep the original name as data and show the default-ignorable visibly according to the canonical renderer rule. Use controlled labels such as `Labels`, `ID` and `Name` for short class S chrome. Do not strip or normalize provider names to force them through class S. If a label/data projection cannot satisfy class D or aggregate bounds, use optional presentation fallback and retain original data, rather than changing the provider result.

## Concrete design evidence

`producer-rev8-examples-v1.json` records six synthetic cases: a complete single-label read table with the user name in class D; a partial table with complete false; a negative envelope missing complete; partial/next-page completeness; oversized original cursor fallback without an invented table property; and incomplete effect preview disabling. The full and partial examples contain only data and no actions or provider content. JSON parsing and required-field/type checks establish that the authored fixtures are well formed; they do not replace the future canonical validator or renderer conformance suite.

The schema owner reports council `zc-zcore38-e137-design-v1` DESIGN ADEQUATE and renderer AGREE `ans_ad6170cfd8f46940`, recommending this revision to the Architect. This producer agrees with the bounded design target but does not select a release/package/pilot pin on the Architect's behalf. New Broker capability/model, result persistence/replay, invocation recording/shared application service and full loader/MCP review remain distinct implementation prerequisites.
