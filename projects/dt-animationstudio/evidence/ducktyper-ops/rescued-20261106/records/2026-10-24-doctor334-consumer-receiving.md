sow: dt-animationstudio-operator-SOW-01 / ducktyper-ops-SOW-1
PR334 merged 2026-10-24T13:41:04Z, merge commit 59172cd74a34c3123ff981c84934903862612891 (gh pr view: 7 files, meta.ts +27/-2, doctor-cast-art.test.ts +153).
My supported workflow = pinned installed engine v0.1.8 a387ca3b05a3 (read-only). Ran: dt doctor --cast-art --json with RECRAFT_API_KEY unset: "Unknown flag: --cast-art", usage-error. Expected: the feature is not in v0.1.8. No key read, no provider call.
Not run: source route at merged main (needs a fresh clone plus dependency install, a heavy job; matormini overloaded, ENG-UK has no private GitHub credential).
Disposition: NOT ACCEPTED YET. Dependency: a released installed kit containing 59172cd, or an Architect-approved source-consumer run.
