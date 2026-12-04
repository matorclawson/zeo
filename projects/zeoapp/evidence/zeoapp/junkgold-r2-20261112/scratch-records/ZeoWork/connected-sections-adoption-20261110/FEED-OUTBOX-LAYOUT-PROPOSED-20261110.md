sow: zeoapp-SOW-34 rev15. Architect ans_78eb19524db2dd1a assigns one transport owner zeoconnect-ops regular-update; this is the concrete proposed local input layout, not install/publication proof.

Canonical private parent /Volumes/ZeoWorkCS/zeo-evidence/zeoapp/connected-feed-outbox-20261110 exists owned current Mini rodbot user,0700; each profile subdirectory0700 exists. Producer-owned fixed leaves (only the named producer replaces that profile):
- commitments/commitments.json — zeoagenda-maintainer
- controlling/controlling.json — zeocontrolling
- seat-observations/seat-observations.json — zeocontrolling, source canonical ORG-CHART from Runtime
- repositories/repositories.json — zeocontrolling
- messages/messages.json — zeomessenger, only authorised operator-addressed mail bodies; separate bridge identity registered via Runtime

Each source is a regular owned0600 file, UTF8 strict-schema projection; write a new0600 temporary in the same directory, fsync contents, atomic rename to the fixed leaf, fsync directory. No producer writes another profile, sets future observed timestamps, supplies credentials, mutates App config, schedules a process or writes production feed root. Existing tasks/alerts v3 input locations and byte shape remain on the Ops route unchanged; do not create duplicates here.

Ops regular-update owns transport, candidate validation, target current raw SHA CAS, previous and receipt handling. It reads an opened bounded/no-follow input snapshot; computes and records exact raw input digest; preserves source observation timestamps/nulls/coverage. A transfer receipt is not fresh source or successful App consumption. No input source_sha256 becomes target CAS. A changed target fails closed pending fresh current digest. Invalid/missing/stale inputs must remain visible; stale readable observations are never stamped current. Source rows and private bodies never enter logs.

Before installation all publications go ONLY to App-owned ENG acceptance root /Users/rodbot/zeo/seat-gates/zeoapp/connected-sections-acceptance-20261110/feeds (rodbot503/0700, file0600). App executes staged candidate tests; this layout grants no other seat access to our ENG identity. Qualified production target, Pomar runtime/Node and scheduling need existing install/config/rollback approval and reviewed Ops job. No App push endpoint or new transport is added.

Acceptance: Ops confirms or narrows this input layout to fit the existing job; each producer supplies a validated exact projection and source receipt, App independently validates/publishes on ENG and returns CAS/read-back evidence; only after reviewed release/config/backup+restore/rollback/attendance does Ops target production.
