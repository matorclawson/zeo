# E1–E6 implementation and qualification map

Pre-build owner agreement ans_ec4b62bd4391dc9b consumed before source bee9e1d6e4bb04e095a7e83e22f4eb9e5fc4162c. Exact new-head owner review pending; not transferred from observer acceptance.

| Amendment | Implementation / proof |
| --- | --- |
| E1 | Internal quality/head-fields.mjs is the shared required field/element list; audit and descriptor helper use it. Existing audit behavior tests remain passing. New round-trip tests cover indexable/noindex/none, and removing every required output element creates an audit failure. Additional audit requirements outside the shared list fail positive round-trip tests. |
| E2 | Manifest PageExpectation is independent source; helper only emits descriptors. Existing observer reads actual built HTML and hook audits original expectations. Actual skip-helper layout emits no tags and build exits1 with head:missing. |
| E3 | Mandatory explicit twitterCard/robots; nonempty well-formed strings, no editorial escaping/trimming/rewriting, source indexability consistency with shared robots rules, HTTPS/no credentials, canonical excludes query/fragment. Missing/wrong-type/ill-formed/contradictory policy refusal controls. |
| E4 | Exact own data properties captured once, getters refused without invocation; fresh frozen elements/attrs/array. Existing quality runtime guard covers new modules; same dependency set, no public export other than function/declaration. |
| E5 | Padded Unicode/entity/markup-looking title and description preserved as pure data. Actual Astro caller template escapes them; parse5 returns exact original strings and finds no script/b nodes. Actual changed-title/noindex failures and source-independent skip-helper failure, positive full image decode. |
| E6 | Third source branch stacked after observer17e36a5; own bee9e1d commit. No PR opened; first hook after34/33, observer after first merge, descriptor third after observer merge. Full actual-main verify/doctor and new-head owner review required for each. |

No site default image profile, text, brand, layout, clock, parser/decoder dependency or renderer implementation enters Creator. Internal shared field metadata is not a public package export. Actual HTML escaping belongs to the demonstrated caller template. Hand-authored declarations remain export-name checked, not compiler-verified.
