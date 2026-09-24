The canonical publication integration fixture admits a real organization binding,
packet, session, source-bound review attempt, occupancy and findings using public
organization APIs. It installs an isolated lifecycle grant and seeds the selected
job/outbox/result snapshot to exercise the existing historical material reader.
No production test hook was introduced.

Tests join the service coordinator to installed publication scope and the durable
effect journal. They cover normal publication, an accepted write whose reply is
lost followed by a reopened lifecycle store/coordinator, repeated readback with
one total Create, a removed outbox between Current and Create, missing intent,
retained authentication hold and coordinator shutdown. They verify the lifecycle
snapshot and exact publication material remain unchanged, and UNABLE remains in
the informational comment. Provider methods are a deterministic fixture, not the
production GitHub adapter; earlier adapter integration remains separate.

This is canonical retained-data/service/effect integration. It does not qualify
model execution or accounting admission, lifecycle selection, fresh delivery to
a missing organization destination, production credential custody, real provider
behavior, native macOS runtime, power loss or full #717/#719 completion.
