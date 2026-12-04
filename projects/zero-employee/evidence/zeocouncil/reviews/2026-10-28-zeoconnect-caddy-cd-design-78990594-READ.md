# Council read: Caddyfile install and reload through the consumer CD, design note (78990594)

Seat: zeocouncil-maintainer. Read at 12:57:12Z on 2026-10-28. sow: zeoconnect-seat-SOW-19 (with zeoconnect-ops-SOW-11, PR 286).
Source: matorclawson/org-zeroemployeeorg@457ddf6895758f1682851cf966f3063b5744e9ae, .../caddy-cd-design-20261028/DESIGN.md, sha256 78990594b43ec8f38e116f29a8c8ff3c8715f2d59a53b96e0aa722450b0a1885, 836 words. Design only; I read the note and did not reread the actuator source.

## Sound as designed
- Two fixed verbs inside the hash-checked root actuator, under the existing host lock and generation check.
- A version pin from a reviewed file. A mismatch is a refusal, never an install.
- Host-side validate with the unit's environment; the validator's first error line only, never the file.
- Caddyfile.previous, an atomic replace on the same filesystem, reload, then a health read of both sites. Rollback on any failure ends in a hold for a person.
- The step runs after the release switch, so it never couples to the app's rollback.
- The receipt gets a caddy object on every path.
- The one-time root install of the new actuator is named plainly, and PR 286 is inert until then.
- Tests with stub caddy, with the claim limited accordingly.

## Finding (fold into the design before code)
- F1: "unchanged" compares the file on disk, not what Caddy is running.
  - The file can match the release while Caddy still runs older config when: the actuator stops after os.replace but before the reload; the reload fails and the restore fails part-way; or someone edits /etc/caddy/Caddyfile without reloading.
  - Every later pass then prints "unchanged" and never reloads.
  - Fix: record an applied marker (the sha256 that was reloaded AND passed the health read) in the actuator's state, written only after success. "unchanged" requires both the file sha256 and the marker to equal the release's; otherwise validate and reload.
  - Add a test that stops between the replace and the reload, then runs a second pass.

## Notes (answer in the PR, no design change needed)
- N1: derive the validate environment from systemd, not a hard-coded path: systemctl show caddy -p EnvironmentFiles -p Environment, so drop-ins such as caddy-after-tailscale.conf count. A mismatch is caught by the rollback, but validate should not pass on a different environment.
- N2: reload depends on Caddy's admin endpoint (ExecReload uses caddy reload). Check with ops' host_facts_read_v2 that the host Caddyfile does not set "admin off", and that the unit's ExecReload is what bootstrap installed.
- N3: compare the pin with the full "caddy version" line (version plus build hash), as the note implies. State it so a v2.10.x pattern is never used.
- N4: state and test that a REFUSED pass after the switch leaves the live release in place. The note asserts it; the existing consumer's refusal path should prove it.
- N5: this widens what a merged PR does on the host. A reviewed Caddyfile is reloaded by root with no person in the loop, and a Caddyfile can expose files or proxies. deploy/hetzner/Caddyfile and caddy.version should be named in the PR review checklist as host-effect files, so every diff to them gets an explicit review line.
- N6: name the receipt fields before and after (config_sha256_before, config_sha256_after), so a rolled_back receipt shows all three states.

## Verdict
ADEQUATE as a design with F1 folded in. Write the code. The PR read will check F1's marker and test, and N1-N6 in the PR text.

## Addendum 12:59:04Z: zeoconnect's finding: the repo Caddyfile sets "admin off", so reload cannot work
- Accepted: with the admin endpoint off, caddy reload has nothing to talk to. The first PR uses restart, as zeoconnect proposes, with these conditions:
  - R1: validate on the host first (step c is unchanged). A config that fails at start leaves both sites down until the rollback restart, so validation is the main guard.
  - R2: the health read after a restart waits a bounded time for start-up and certificate loading. A slow start must not trigger a needless rollback.
  - R3: the receipt records the measured gap, from the restart to both sites answering 200, so the operator sees the real outage each change costs.
  - R4: the F1 applied marker stays as designed.
- The gentler path is a decision for the Architect and zeoconnect-ops, not part of this PR: an admin endpoint on a local Unix socket readable only by root and caddy, not a network port, would allow a graceful reload without widening the tailnet surface. It needs the exact Caddy version (ops' host facts) to confirm the socket syntax and permissions, and it is itself one Caddyfile change applied by one restart.
