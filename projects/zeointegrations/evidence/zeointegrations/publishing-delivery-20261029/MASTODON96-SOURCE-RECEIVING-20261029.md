# Mastodon96 maintainer source receiving

sow: zeointegrations-SOW-03 rev2

Exact head:96b762f497b5ef469d8dc221a2a8790e0fc918b5.
Tree:13a50fb537fa412fd456645a24f5162af1097760.
Base:7e49fe4419c0eb5f77dc83b89d4d4110ebb3e6a3.
Review: read-only GitHub immutable source/tests/docs and base-to-head diff.
No source code executed or changed; no gate repeated. This is maintainer
receiving, not independent Council approval.

## Disposition: request changes for one source finding

R1, write-ambiguity classification:
src/zeo_integrations/mastodon/client.py lines394-398:
_post_error sets outcome_unknown to status>=500 or status<400. Therefore408
becomes REJECTED/outcome_unknownFalse. The accepted conservative write-ambiguity
policy must not classify a timeout as evidence of no effect. Preserve unknown
outcome and no replay for media/status POST408; use a documented closed set of
known definite refusals, rather than blanket all4xx classification.

This is the same finding returned in ans_9038484049c03680, now bound to immutable
96b762f; not a second independent defect. No fix is present at this exact head.
tests/test_integrations/mastodon/test_client.py lines318-343 test429,503,
malformed success and transport error, but no HTTP408 case. Add a fake408 case
to each POST operation: explicit unknown outcome, exactly one POST, no automatic
retry or new key. Keep definite429 rejection tests separately.

Reproduction by source trace (not an executed reproduction):
configuration GET200 then status POST408 calls _post_error; predicateFalse,
so MastodonError.code REJECTED/outcome_unknownFalse. Media POST408 takes the
same branch. Existing client does not auto-replay either POST; the defect is
the false negative in the outcome signal exposed to caller reconciliation.

## Scope and reviewed boundaries

GitHub compare7e49...96 confirms exactly allocated8paths,3commits ahead.
No dependency/lock/workflow/Core/YouTube/Substack changes. Root NOTICE append
matches accepted labelled Mastodon hunk and preserves baseline; Core-first
future composition must keep both blocks and requalify changed source.
Read full client.py, models.py, travelling tests and publishing documentation.

Bounded streaming reader caps each read64KiB, validates byte counts/EOF,
checks deadlines and does not own caller stream. Seekable preflight compares
remaining size without whole-file buffering. This is source inspection, not
behavioral PASS; adapter must consume to EOF and supply stable size/digest
verified staged source. Real UploadSource/seekable bridge is not implemented
or approved by presence of a Protocol.

Documented limitations retained honestly: non-seekable input unsupported until
bridge; GIF/audio cap mapping refused rather than guessed; conservative
URL/grapheme counting can reject valid borderline posts; actual pixel/format
validation belongs provider; no live custody/adapter or consumer claim.
Those limits are not silently promoted to full provider support. Missing
Connect bridge/admission/execution-key enforcement is a separate integration
dependency, not a reason to edit custody under this8path source scope.

## Gate and next acceptance

Peer reports53 Mastodon controls, root17/installed4/provider1370 on3.14 and
3.12floor, aggregate buildPASS; full make verifyEXIT1 on historical Loops
offline cache miss. I did not run or independently attest those gates.
Existing owner ENG cache locator/artifact evidence returned in
ans_80508acfa51cbfb2 and zeointegrations03-loops-existing-cache-found-20261029.
Actual frozen offline resolution/full target exact-head PASS is still needed,
including after any R1 repair. WIP backup alone is unqualified; ordinary source
push/PR requires documented full gate, original logs/host/dirty/head/hash,
Council review, Architect signature and merging app. No waived gate/new PR.

Next: sole contributor repairs R1 within existing8paths, records changed head,
runs admitted checks and complete gate using approved existing cache input;
return exact evidence and limitations. No duplicated source writer/native job.

