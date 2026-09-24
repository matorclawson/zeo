Prepared head ae8459351bbf080dca04cc53e30044f6e2c2fb79, not yet qualified.
Includes full message-process/replay/reference closure changes from30639bbf,
plus a56a00b3 request command,465f2893 actualsocket admission,ae845935 docs.

ledger.ask uses existing canonical peer/provider/endpoint/session/workpacket lane
and verb admission. AskCommand is closed ID/question/reason/evidence data, no
caller attribution, status or recipient authority. Question IDs match corpus
stream#n#question grammar (alnum/underscore/hyphen <=64). It appends a SOW
revision kind ruling-request with RULING-REQUESTED and OPEN open_questions entry,
claim/question text,reason,evidence, fixed requested_from architect. IDs cannot
be reused while retained; max128entries; terminal SHIPPED/CLOSEOUT/SUPERSEDED/
VOIDED/STALE items refuse new asks. Historical revisions remain immutable.
Newkind recognized by SOW codec/dispatcher/writer; rev/global lineage preserved.
SHIPPED and CLOSEOUT commands refuse current OPENquestions; HANDOVER retains them.

Storage tests exact replay,duplicateid refusal, premature shipping/closeout refusal,
message between requests,separateSOWlineage,allquestionsretained,handover,strict
caller-authority/duplicateJSON/invalidID refusal. Actual managedsocketfixture adds
separate ask mode: open/ask/replay/duplicate/foreign/ship/close/handover, freshclone
3records canonicalmasterseat andunresolvedArchitectquestion. Originalmessage/read/
largechunk socket scenario retained unchanged via sharedsetup.

This records a request only. Organization-scoped Architect answer admission,
ledger.rule, answer/request links, provider delivery and routing remain unfinished.
Other kinds,projections,mirrors,distillation,reusableindexes and broader717719
acceptance remain. No liveactivation/charter/controller/worker/owner/credential/
act9/native/powerloss actions. Existing venue qualification delegation persists.
