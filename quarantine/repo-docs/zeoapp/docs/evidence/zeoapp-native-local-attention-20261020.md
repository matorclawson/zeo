# Native reading without organisational acknowledgment

sow: zeoapp-SOW-34

The Architect assigned the independent correction first. Actual App34 rev2
requires it to remain exclusive until actual merge; the broader conversation
backend/client follows that merge. No web backend implementation is included.

Previously, selecting an Architect message ran markChosenRead, which posted to
Messenger ack and refreshed. This patch removes that automatic task and the
transport mutation named markArchitectRead. Opening/reading has no acknowledgment
path. A message in the visible reader has an explicit Mark read in this session
action. Local indicators are in memory, labelled session-local, and clear on App
restart. They are neither shared human attention nor organisational state.

A local mark binds the message id and exact displayed body bytes. A successful
action must still match those bytes in the current projection; a delayed click
from an older body cannot mark a newer unseen body. A successful
refresh retains only exact currently-present matches; new arrivals or changed
bytes remain locally unread. It never marks a background arrival. Historical
acknowledged/answered states are retained byte-for-byte in the service projection;
they do not imply a local read mark. No journal, private recovery file or server
record is rewritten. Offline explicit local marking is allowed.

Authored native regression cases cover: thread opening makes no write; explicit
read and offline read issue no HTTP request or outgoing-journal write; historical
acknowledgments stay acknowledged; refresh preserves exact local marks but not a
new arrival/changed body; a new App session has independent local marks. The old
positive test requiring a read-to-ack POST is removed. These native cases and all
compilation/GUI/full-gate checks are NOT_RUN pending the actual admitted venue.
Source make ci-static and git diff --check PASS on the edited tree; these are
source checks, not behavioural/native qualification. No original a7 replay, new
native actor, installed profile or release is claimed.

Native entry points remain the existing architect-mailbox store and gateway
suites in make test / make verify, only in the admitted ENG-UK zeobuild route.
The source-only entry point is make ci-static. No gate definition was changed.

This narrow correction does not change legacy explicit answer semantics: the
legacy server reply path can itself acknowledge an answered parent. General
conversation append is the separately assigned Messenger patch; do not describe
this reading correction as solving that send path or as a browser release.

Next: independent exact-head review, admitted native qualification and actual
merge. Record that merge before starting deferred App backend/client code.
