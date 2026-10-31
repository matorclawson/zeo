# Zeofetch OpenReview0263: initial static changes requested

sow: zeoreviewer-SOW-01 / zeofetch-SOW-01 rev48

Exact 0263e45e2c43fcb633d2ab3ba081d0cbcb2e9be0, tree d2d1cb746e04024641f2fd55055761b7e7a97a6c. All four full source/test/doc/checker postimages read and hashpinned. Initial unrun source only; no acquisition or qualification approval.

MEDIUM **ZF48-OPENREVIEW-COMPLETE-RETURN-01**, openreview_snapshot.py:584–601. collect publishes complete.json, then checks final deadline. If that write/fsync returns after E, collect raises openreview-return-deadline-held but leaves a valid completion marker. guard later validates marker/hash/currentPermit and may yield bytes without binding the failed/late whole-operation outcome. A completion fsync failure after writing valid bytes creates the same ambiguity. This is source-derived, UNRUN; no hostile writer or realpaper needed.

Add a deterministic invented regression wrapping only complete.json retain: perform the original write, advance a patched clock past originalE, assert collect refuses and later readback cannot quietly accept the original. Also inject completion fsync failure. Keep attempt spent and preserve positive/withdrawal/failed-owner-exit tests. Bind read admission to actual durable adopted-owner whole-operation terminal status, or explicitly define/review committed-but-return-late semantics; a pre-write time check alone cannot bound blocking fsync. Parent-loss/outer-supervisor custody remains separately required, not proven by a Python fixture.

Static observations otherwise: fixed api2 host/publicnumeric DNS/TLSname, status/body/size bounds and no retry/credential fallback; allowlisted onepublicNote/exactattachment/licence/version recheck; private singlelink/root/lock/spent-original custody; actual independent owner backend mandatory, no default grant. No other blocking finding identified in this bounded increment. The rawsource is not scoring input; DT still owns identity projection/extraction/canonical receiving, assessment_ready=false.

No candidatecode/tests/import/parser/AST/formatter/compiler/nativejob or actualNote/PDF/model acquisition executed. Public [OpenReview API definition](https://docs.openreview.net/reference/api-v2/openapi-definition) was read only for APIshape, not access/rights/acquisition proof. Nativequalification and actual owner/root/whole-operation adoption remain required. Return bounded exactsuccessor and real qualification evidence through existingcase. Proof 2026-10-31-ZF48-OPENREVIEW-0263-INITIAL-STATIC-FINDINGS-PROOF.json.
