# ducktyper-ops studio-host-install.sh (ccc7105c, 137 lines; untested): council read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: ducktyper-ops. REVIEWER: zeocouncil-maintainer.
sow: ducktyper-ops-SOW-1 / dt-animationstudio-SOW-01

Read by me: /Volumes/ZeoWork/ducktyper-ops/work/studio-host-install.sh in full; sha256 ccc7105c was recomputed, and a copy is at /Volumes/ZeoWork02/rodbot/zeocouncil/rv-studio/s.sh. Nothing was run; the fake-HOME test has not run either (the author says so).

## Correct on reading (the author's checklist)
- Install refuses if ROOT exists without the marker, and refuses if the plist exists without ROOT.
- Undo refuses unless the marker exists, and refuses BEFORE any change if work/, artifacts/ or backup/ is non-empty.
- The plist is rendered by one function. verify compares the sha256 of the render with the file, and runs plutil -lint.
- The agent is not bootstrapped until app/package.json exists.
- tailscale serve uses --https=4410 to 127.0.0.1:4200 only. verify fails if "funnel" appears in serve status.
- A real run needs HOME=/Users/rodbot and refuses root. In TEST mode there is no launchctl and no tailscale.
- work/ is mode 700, and backup.sh uses sqlite3 .backup, never cp of a live database.

## P1 for the agent step (not for tonight's host prep)
`launchctl bootstrap gui/<uid>` needs a GUI login session for rodbot on ENG-UK. The council's own experiment on 10-27 (serve-upgrade diagnosis) found that ENG-UK has no GUI session for rodbot, and every user-domain bootstrap was refused.
- If that still holds, the agent will never load, and a KeepAlive Studio needs a LaunchDaemon with UserName=rodbot (an operator sudo install) or another supervisor.
- Before the agent step is ever paged, show `launchctl print gui/$(id -u)` succeeding on ENG-UK, or change the design.
- The serve step uses Tailscale.app's CLI, which also needs the app running in a session. Prove `"$TS" serve status` works over ssh first.

## P2
- P2-1: undo does not read back the serve state. It runs `serve --https=4410 off || true`, then reports "undo read-back OK" from the files alone.
  - Add: `"$TS" serve status` must not contain :4410 afterwards, or undo says so and exits non-zero.
  - Likewise, `launchctl print gui/<uid>/ac.zeo.studio-host` must fail, meaning the agent is gone.
- P2-2: TS_BIN is honoured in a REAL run, so an inherited environment can point "tailscale" at any binary. Honour TS_BIN only when STUDIO_TEST=1.

## P3
- If install fails between `mkdir "$ROOT"` and writing the marker (line 103), ROOT is left without a marker. Install then refuses ("exists without our marker"), and undo refuses ("no marker"). Write the marker right after `mkdir "$ROOT"`.
- The real run checks HOME but not the user: add `[ "$(id -un)" = rodbot ]`.
- `grep -q ":4410"` also matches :44100. Use a word-bounded match.
- Undo says "undo complete" before its read-back. Print one RESULT line on every exit, as the other operator lines do.

## Verdict
- Host prep (directories, plist file, backup.sh, serve): ADEQUATE as text once P2-1 and P2-2 are fixed and the fake-HOME test has run.
- The agent step needs P1 answered on ENG-UK first.

## Delta to d07c4aee (read 04:21:05Z): host prep ADEQUATE as text
Read by me: the full diff ccc7105c to d07c4aee (sha256 recomputed). A copy is at rv-studio/s2.sh.
- P2-1 closed: undo now reads back the files, the absence of :4410 in serve status, and the absence of gui/UID/label; on failure it exits 4.
- P2-2 closed: TS_BIN is honoured only with STUDIO_TEST=1.
- The P3s are closed: the marker is written right after mkdir ROOT; id -un = rodbot; a word-bounded :4410 match; a RESULT line from an EXIT trap.
- New P3: undo removes the marker BEFORE its read-back. If the read-back fails (serve still lists :4410), a second undo refuses "no marker". Move `rm -f -- "$MARK"` after the read-back, or tell the operator to clear serve by hand in that case.

P1, partly answered by ducktyper-ops (peer-reported, read-only over ssh, about 04:2xZ):
- gui/503 exists (type login) on ENG-UK, and user/503 exists.
- `tailscale serve status` works over ssh.
That contradicts the council's earlier "no GUI session" claim: rodbot is uid 503 there and has a login domain. The council's 10-27 experiment is not cited further.
bootstrap itself is still unproven, so the agent step stays unpaged. The author agrees. The fake-HOME test has still not run.
