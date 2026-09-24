# Issues 717 and 719 — overnight preparation checkpoint 10

Status: PREPARED / UNQUALIFIED. No completion, activation or SHIPPED claim.
Repository: rodriveracom/zero-employee
Local branch: codex/ci-review-reliability-20260921 (not pushed)
Source head: ae10befc191eb26210bbcca534e0221dcf5dc127
Exact patch baseline: 8251771601cb04bdb5ad42e281eb336820c1f3a6 (checkpoint 9)

719: read-only review delivery inspection and Architect facts distinguish
RECORDED, PENDING and HELD. Inspection cannot enter the writer or confer retry,
approval or publication authority. Fixed reason codes omit arbitrary errors;
foreign organizations are excluded, missing endpoint generations become evidence
gaps and projection is bounded. Expected and retained destination IDs differ.

717: startup now checks ownership before reservation and again under reservation
before destructive fencing. Existing/foreign/unreadable custody cannot justify
stopping a venue. Provider scheduling readback requires explicit no_schedule;
missing/null fields cannot confirm unpause. Provider projections allow extra
fields but reject duplicate aliases, malformed UTF-8, trailing JSON and excess
nesting, including ignored fields. Installed policy decoding remains closed.

A separate ObserveDrained primitive requires exact held custody, reads provider
pause, inventories every admitted repository plus containers, then rechecks pause
and custody without stopping service/transport or releasing ownership. It is NOT
connected to Serve. C1 remains incomplete: normal shutdown/observation failure
still enters destructive cleanup. Durable pause intent, unknown-response/auth
holds, independent transport custody and supervised drain remain required.

Validation: gofmt/whitespace/static commit checks only. Compilation, behavioral,
race/process/crash and real workflow/model qualification remain UNRUN. Fixtures
use synthetic provider/SSH/process/pipe boundaries and do not prove real workflow
survival. No new binary/profile/venue installed, model invocation, live admission,
source push, activation or deployment. Latest full issue readback contained no
new elder ruling; named venue delegation remains required under ruling 5754861521.

Both prior ed1e4b96 request and 82517716 draft are obsolete for this exact head.
Remaining scope includes C1, act9, current-head PR132 App attestation, reserved
operational acts, publication bridge, full resource/usage accounting and the
complete accepted 717/719 orchestration/work-ledger program. This packet does not
narrow completion to the prepared changes.

## Current scope record

