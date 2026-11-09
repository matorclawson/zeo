sow: zeo-rt-review-SOW-02 (ask msg-zeo-rt-review-zeo-rt-review-sow02-v2-review-20261018). Council design re-review of the SOW-02 delta design v2 at 873fd2cd25556801e9413f8aadd594a26b848771 (parent 4dc9b0e1; 7 added files). delta-design-v2.txt c45fc300 and guard-fixture-mutant-v2.txt 102c9e46 match; SHA256SUMS 6/6 OK. Against zc-rtr02-4dc9-v1 A1-A7. Agent-assisted. Verdict id zc-rtr02-873f-v1.
VERDICT: ADEQUATE as a pre-code design. A1-A7 are all ADDRESSED:
- timeouts and cancellation exit 1 with empty stdout;
- prior_* NEVER carries approval or feeds council/approve, and N needs a fresh verdict plus all gates;
- staged G0-G10 with a closed exit-3 reason set;
- absolute git >= 2.45.0, an isolated env and config, include refused, a full argv allowlist;
- full-tree ASCII validation, collisions and ref grammar;
- absent side 000000; null and "" on refusal;
- a 38-row guard table.
CONDITIONS FOR CODE REVIEW:
N1 add guard rows for empty_change (mutant: an empty equal list passes as merge_only), a G10 output-write failure (exit 1, no partial object), and the G1 version grammar.
N2 'unsupported_repository' for a Git capability fact (missing, too old, unparsable) is host-dependent. Map it to exit 1 delta_unavailable:git_unsupported, or state it is outside the same-bytes claim.
N3 (advisory) -c core.commitGraph=false, and re-hash cat-file reads, or state that the clone is caller-owned trusted storage.
MINT-FIRST: not required for this design review. It is a receiving prerequisite for the records carry only (f93f3026 hasn't landed on 1988bf18; v2 claims no rebase or carry).
