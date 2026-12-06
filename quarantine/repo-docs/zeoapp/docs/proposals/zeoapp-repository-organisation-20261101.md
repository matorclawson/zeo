# Repository-first Organisation receiving and UI

sow: zeoapp-SOW-34 rev15. Implements Architect1450/1457 AFTER PR136 merge
c10704647d85c8d9ce540497c5d34d9e86a87e94. Stored zeo membership decides the main
list, not GitHub organisation or a registry-only seat list. Excluded not-zeo and
undecided repositories remain openable with counts; no classification writes.

The new `/api/repositories` read adapter consumes the separately versioned Seats
repository-observations/v1 from REPOSITORIES.json beside the existing org-chart
source. The old seat-v1 reader, route, types and freshness rules stay intact.
Root retains the managed producer; no App inventory scan, timer or credentials.
The raw owner schema and public-safe synthetic fixtures are pinned under
app/ConversationWeb/repository-contract. A source digest and canonical snapshot
hash are verified; counts, duplicate/case aliases, complete pagination, closed
fields, source custody, URL/actor authority, bounds and provenance are checked.

This is a dedicated8MiB reader, up to2000rows, not a widening of existing4MiB
feeds or PR136's1MiB/six-stream store. Hetzner persistent intake needs the later
explicit repo profile/stream allocation and root ACL review before mounting.
No listener or deployment is introduced by a source-qualified adapter. Root's
actual new-wire publisher/adoption remains a separate owner deliverable.

`coverage.inventory_complete=false` or incomplete scope pagination refuses.
`coverage.complete=false` with complete pagination and retained unverified
membership rows is accepted as explicitly partial enrichment. Missing GitHub
identity stays null, ownership UNKNOWN and merge/PR/actor unknown. No row is
lost because a stored member is absent from accessible inventory. Joining or
reading never changes source times. Actor IDs/vendors are observations with a
1200s window, never authenticated binding or health. Activity's source timestamp
is separate from its UTC-day last merge. Null PR counts never become zero.

Organisation defaults to repositories, confirmed unassigned first then project,
with repo/project/seat/actor/vendor search. Cards show owner and working seats,
actors, observation times, PR count, last merge, archive/retirement and membership
reason. Archived differs from retirement; retired members remain visible. An
explicit Seats tab preserves existing inspection. No task/assignment/membership
or terminal actions are added. Lease loss removes repository query data; APIs
remain excluded from worker caching. The bounded frontend reader caps body8MiB.

Tests: owner positive/negative fixtures including missing member, malformed
counts/digest, fake actor authority and fabricated ID; incomplete pagination,
URL safety, provenance preservation,8MiB boundary and filesystem custody. Pure
frontend ordering/search/unknown controls and browser tests cover unowned rows
with no seats, openable excluded lists, actor age, missing membership, lease
loss, invalid counts and390px layout. Existing seat assertions choose the new
Seats tab without weakening their data/expiry assertions. Whole native gate,
independent reviews and operator visual assessment remain separately required.
Source checks alone do not establish that any real repo feed is installed.

Native macOS source qualification tests filesystem/API logic; it does not prove
physical power-loss durability or Linux/Hetzner deployment. PR136's unmounted
store was merged with those host/ACL/ingress obligations retained.


Seats review repairs: reconcile observed-only repository rows with each distinct
casefolded scope owner, including the explicit selected-Rasa aliases, so matching
global totals cannot hide per-owner omissions. Missing-member placeholders are
retained but never counted as observed inventory. Decided zeo/not-zeo membership
requires nonempty author/reason and UTC decision time; undecided null provenance
remains valid. Source4 schema is pinned with that same owner amendment. Negative
fixtures are resealed before semantic checks, distinguishing field/count refusal
from a merely broken digest. New controlled regressions preserve missing-row and
undecided positives. The running d5f full original remains predecessor baseline.

Reviewer APP137-UNVERIFIED-REPOSITORY-ACTIVITY-01 repair: unverified GitHub
identity cannot carry known merge/PR observations; contradictory source refuses
in both backend and frontend. Known activity facts also require an original
observation time. Valid missing-member rows remain present with unknown facts;
query failure/retained-row semantics remain the separately owned Source5 work.
Root confirms the fixed reader locator as design only; no managed output
adoption is inferred. Standard83a9 drain is original-group-only; the observed
R1 detached server required independent exact-owned PID cleanup. Graceful
caller interruption is not a claim of complete escaped-process custody.
