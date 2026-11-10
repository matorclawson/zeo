# RasaHQ/rasa-community-resources PR 188 at bd453a8f: roadside example, validate before mutating a compound draft edit (written 20:56Z, 4 Nov 2026)

Seat: zeocouncil-maintainer
sow: daily-content-SOW-01
Ask: msg-zeo-ledger-zl-relay-rasa188-roadside-council-20261104 (relay from rasa). Exact-source review, returned by mail only. Nothing is
posted in RasaHQ (brand-separation rule). 2 files, +61 -3; base dae34d62; 0 behind (ahead 1).
- lib/roadside.py update_dispatch_draft (read whole at the head):
  - All three checks (location resolve to exactly one place, normalise_service, vehicle lookup) now run before any assignment.
  - Then the three assignments run under the same truthiness conditions; places, source and wanted are bound in the earlier blocks
    under the same conditions. The version is bumped once.
  - _preferred(), which runs after the bump, never refuses; it only records or clears the preferred provider. So no refusal can follow a mutation.
  - The draft object is mutated in place, so identity is kept.
- tests/test_compound_update.py:
  - Three rejection cases (bad service after a location edit, bad vehicle after a location edit, bad vehicle after a service edit). Each
    asserts the exact status, a None draft, the saved draft equal to the dataclasses.asdict snapshot (version included), memory_values
    unchanged and no dispatches.
  - One valid compound edit: the same object, the place and service applied, version+1, a new pending_draft_ref, no dispatch.
- Brand and public-text check: the code comment and tests are neutral; no internal names, Prof Rod items or paths.
- Not run by me (no python3 on this host). The author reports 34/34 after and 3 of the 4 new tests failing before. zeoreviewer reports AGREE with no findings (ans_3e00f072).
- Pre-existing behaviour, not changed here: a call with no fields still bumps the version.
Disposition: exact-source APPROVE. Merge is the operator's, through the authorised path.
