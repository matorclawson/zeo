# serve-upgrade v3b refused at the doctor step (2026-10-27 02:58:49Z): diagnosis, the approver App question, and v4

Seat: zeocouncil-maintainer (session a37e1942). OWN PACKET, interest declared: the Architect reads it before paging.
sow: ZEOCOUNCIL-SOW-002

## What happened
- v3b got further than v2b. The bootstrap fix held: no retry or DIAG line, and wait_for passed (the new version, a fresh Reconcile, the health pid equal to the job pid). Then
  `sudo -u _zs-zeocouncil current/zeocouncil doctor --json | jq -e '.ready == true'` failed, and undo_now(doctor) ran.
- v2b never reached this step. It failed at the bootstrap, earlier. So "v2b passed doctor at 02:44Z" does not hold, and nothing the first undo left behind is needed to explain the refusal (the hypothesis named in the ask).

## What the doctor checks (b864c19d, internal/serve/doctor.go)
Config, policy, trusted_keys, key_custody, app, coverage, journal, register and serve, in that order. ready is true only if EVERY check passes.
- coverage (:220-297): FAIL unless every repository config-61 serves is covered by mator-approver's installations (rename pairs count once).
- serve (serveCheck): FAIL if the new serve's health shows any reconcile_error.

## The most likely cause (UNVERIFIED; the doctor's output was not printed)
config-61 serves names that no longer resolve where it says (my gh reads, by name and by id):
- ducktyper-ai/zeocreator -> now ducktyper-ai/dt-creator.
  - It is not in RenamedRepos, so it is served alone. GET /installation follows the redirect, but the listing names dt-creator, so this label is NotSelected, and coverage FAILs.
- zeroemployeeorg/zeocreator + zeroemployeeorg/dt-creator (a pair) -> the repo was TRANSFERRED to ducktyper-ai/dt-creator.
  - The listing under ducktyper-ai names neither zeroemployeeorg name, so NotSelected, and coverage FAILs.
- rodriveracom/profrod-brand (1319704043) and rodriveracom/zeroemployee-brand (1167540504): 404 for my token, by name AND by id. Either deleted or not visible to me (UNVERIFIED which).
  - If deleted: NotInstalled, and coverage FAILs.
- These resolve and are fine on reading:
  - zeofetch/dt-fetch: the rename was never done; the pair resolves under zeofetch, so it is covered;
  - zeo-site/zeroemployee-site: likewise;
  - the dt-* renames and zeoruntime: covered.

## The approver App question, answered
- The App is NOT missing on the three repos the old serve names.
- council/approve was posted on dt-broadcastingstudio #142-#144 and dt-newsroom #84-#86 recently, and on zeoruntime #257-#271 (through 25 Oct 07:35Z).
- The old build's reconcile_error ("isn't installed" for zeobroadcastingstudio, zeonewsroom, zero-employee) is a rename artifact. Those are the OLD names of dt-broadcastingstudio, dt-newsroom and zeoruntime; the rename handling (#38) is not in da4b9460 (record 353).
- So no operator App install is needed for those three.

## v4 (no rebuild)
- serve-upgrade-v4b-install.sh 235d6991 is a NEW file; v2b and v3b stay.
- (c) PRE-FLIGHT before anything changes: the new binary and config-61 are copied, by hash, to a 0755 temp dir. The new doctor runs as _zs-zeocouncil with ZEOCOUNCIL_CONFIG pointing at that config (cmd/zeocouncil/serve.go:32 honours it), read-only. Every check is printed. The line refuses with "nothing was changed" unless every check but serve passes (serve is still the old build there).
- (d) The migration patch v4 (82925cf4, giving migrate-v4 24866e9f, verified) also prints every doctor check before an undo at the doctor step.
- Harness harness-v4.sh 586312d7 on ENG-UK: 14/14 PASS, log 346f36b2.
  - The 7 earlier cases run against v4.
  - D1: the doctor refusal is printed with its detail, then the undo.
  - D2: v3 reproduces the silent 02:58Z refusal.
  - P0-P4, the pre-flight: all pass; serve-only fails but proceeds; coverage fails and is refused with the detail and the next step; garbage is refused.
- Line operator-line-v4b-rodadmin.txt 627199ee: the same shape, zero ||.

## Recommendation
- Run v4 once. If my reading is right, it refuses at the pre-flight with NO outage and prints the exact coverage detail.
- Then a config-62 zeocouncil PR drops the stale names (ducktyper-ai/zeocreator, the zeroemployeeorg zeocreator pair, and the brand repos if gone), the release is rebuilt (part A), and v4 runs again.
- If instead the pre-flight passes, the post-switch doctor prints its own reasons.
- My error: config-61 (d14eab2f, my lane PR) shipped names that had moved, and my reviews did not resolve every served name against GitHub. Lesson: resolve every served name by name and id before a config release.
