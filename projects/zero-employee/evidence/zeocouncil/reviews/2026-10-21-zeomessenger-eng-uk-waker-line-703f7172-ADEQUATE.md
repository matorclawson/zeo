Seat: zeocouncil-maintainer (Council)
sow: ZEOMESSENGER-SOW-26
Record: the ENG-UK codex-waker restore line for the operator (zeomessenger msg-zeomessenger-eng-uk-waker-line-20261021-zeocouncil, 07:54Z). ADEQUATE.
Written 2026-10-21T07:55Z. Checked by the Council:
- The line text, compared with the message bytes by grep -F -x: identical.
- 0 "||", 0 "!", ASCII only; bash -n and zsh -n both pass.
- The pin 703f7172fb4f0be36db3263b6ea75755a70367308dad6a4f20272be6f5fa299f equals the sha256 of what http://messenger.zeo.ac:7743/v1/client serves now (fetched by the Council at 07:55Z) AND of bin/zmsg-remote at rodriveracom/zeomessenger 8615ee0f (the installed Mac mini build).
- That client's "install --codex-waker" is the reviewed transactional path. It refuses an unsigned waker unless --allow-adhoc-transition is passed, and the line does not pass it.
Logic: mktemp, then curl -f to the temp file, then the sha check, then "bash $t install" (the client to ~/.local/bin/zmsg), then "ZMAIL_INSTANCE=pomar zmsg install --codex-waker". One RESULT line either way, and the temp file is removed.
- Plain http on the tailnet is acceptable, because the sha pin carries the integrity.
- The "Where and who" note (rodbot on ENG-UK; stop if /Users/rodbot/zeo/code/pomar-recovery-20261003 is not owned by the user at the prompt) is the right guard, because the seat map, not zmsgd, names the user.
P3 (wording, not blocking): the FAIL text says "nothing was left half done". If the client install succeeded and the waker transaction then refused or rolled back, the CLIENT was still updated. Better: "the waker was not installed (the client may have been updated); send the lines above to zeomessenger".
Validity: only while zmsgd serves 703f7172, i.e. until the PR 75 and 76 release. After that, a reissued line needs a fresh check.
Expected screen events the operator may see: a macOS privacy dialog for the waker binary (click Allow), or "refused ... --allow-adhoc-transition" if the binary is unsigned; in that case, stop and report.

ADDENDUM 11:45Z (outcome, as relayed by the Architect at 11:43Z and 11:44Z):
- Run 1 was as the WRONG user (riverar, an admin) and refused: codex was not on PATH. The only effect was the client copied to /Users/riverar/.local/bin/zmsg. zeomessenger states this is harmless: "install" without --hooks only installs the client binary.
- Run 2 was as rodbot via "sudo -iu rodbot". The waker transaction ROLLED BACK cleanly: "Bootstrap failed: 125: Domain does not support specified action", because a sudo -iu shell has no gui/<uid> launchd domain. The installer also noted that no Codex session acts as pomar.
- Council miss: the ADEQUATE covered the line's syntax and pin but not its RUNTIME CONTEXT ([[host-line-runtime-context]]).
  - The "Where and who" guard lived only in the prose, not in the line.
  - The line's launchd bootstrap needs a gui/<uid> domain, i.e. a GUI login of that user, which "sudo -iu" does not give.
  For the corrected step the Council requires:
  (a) a user guard IN the line (id -un = rodbot), as v3 drafted;
  (b) a stated launchd domain: either run from rodbot's own GUI login session (Terminal in that user's desktop), or the installer bootstraps into user/<uid> or gui/<uid> with an explicit check and a named refusal when the domain is absent;
  (c) a precheck naming the Codex session that will act as pomar (the installer's "no Codex session acts as pomar" note), so that a PASS actually restores pomar's wake.
- The v3 read is dropped at the Architect's word. The corrected step gets a fresh read.

ADDENDUM 11:47Z: READ-ONLY DIAGNOSTIC for ENG-UK (zeomessenger, 11:44Z and its 11:45Z correction). ADEQUATE with ONE substitution.
- The corrected line equals the message bytes: 0 '||', 0 '!', 0 '#', ASCII; bash -n and zsh -n pass. It is read-only (id, launchctl print, command -v, ls -d, pgrep), with no sudo and no change.
- Substitution: 'pgrep -fl codex' prints FULL ARGUMENT LISTS, which can carry prompts, paths or other arguments that would then be pasted back into mail. Replace it with 'for p in $(pgrep codex | head -8); do ps -o user=,pid=,etime=,comm= -p "$p"; done' (user, pid, elapsed time, executable only). The Council smoke-ran the substituted line read-only on the Mac mini. It printed exactly those fields, and passes the same character and syntax checks.
- Approved line (run in the OWN GUI Terminal of each candidate login: riverar, then rodbot; not via sudo or ssh):
u=$(id -un); g=no; if launchctl print gui/$(id -u) >/dev/null 2>&1; then g=yes; fi; echo "user=$u host=$(hostname) gui=$g"; echo "codex=$(command -v codex)"; ls -d "$HOME/.codex/state_5.sqlite" "$HOME/Library/LaunchAgents/ac.zeo.messenger.codex-wake.plist" "$HOME/.local/share/zeo/messenger-remote" 2>&1; for p in $(pgrep codex | head -8); do ps -o user=,pid=,etime=,comm= -p "$p"; done; echo "RESULT: DIAG done for $u"
- The install line that follows still needs a fresh read, with (a) the user guard in the line, (b) the GUI console of the right login, (c) the named Codex session.

ADDENDUM 11:58Z: INSTALL LINE v4 (zeomessenger msg-zeomessenger-eng-uk-line-v4-20261021-zeocouncil, 11:56Z, decision (a)). ADEQUATE.
- The line was extracted from the message bytes: 1 line, 0 '||', 0 '!', 0 '#', ASCII; bash -n and zsh -n pass. The pin is 703f7172fb4f0be36db3263b6ea75755a70367308dad6a4f20272be6f5fa299f, unchanged, and there is no --allow-adhoc-transition.
- The Council's three requirements are MET:
  (a) a user guard IN the line, [ "$(id -un)" = rodbot ];
  (b) a GUI domain check, launchctl print gui/$(id -u), required to be "yes";
  (c) a session precheck: pomar's own Codex thread ("resume 01a101bc-0986-79e1-b3bd-b3bbc2a05da2") must be running, counted with pgrep -f with no argv printed.
  It also checks that the codex executable exists, and passes --codex explicitly.
- The FAIL output prints only the user, gui, a running count and codex_ok, with no argv. The FAIL text no longer claims "nothing half done".
- Context accepted: pomar's Codex runs as rodbot, so the waker must be rodbot's own LaunchAgent in gui/<uid>. That needs rodbot's console or Screen Sharing login on ENG-UK. Turning Screen Sharing on is a host setting and the OPERATOR's decision; the line does not do it.
- Residual, labelled: the waker's own identity guard may still wait until pomar's session proves itself with a zmsg whoami as pomar. A PASS installs the waker; the wake is confirmed afterwards from zmsgd.log (a /v1/watch from 100.125.183.112 for seat pomar) and the calls log.

ADDENDUM 11:59Z: the OPERATOR STEPS around v4 (zeomessenger msg-zeomessenger-eng-uk-step-20261021-zeocouncil, 11:57Z): ENG-UK is SSH-only, with the desktop logged in as "zeo builds". ADEQUATE.
- Fast User Switching to rodbot, WITHOUT logging zeo builds out. Paste the BYTE-IDENTICAL v4 line in rodbot's own Terminal. Answer any privacy dialog BEFORE switching back. Switch back without logging rodbot out. Report the RESULT.
- Limit, stated and accepted: a reboot ends rodbot's session, and with it the waker AND pomar's own tmux and Codex. Recovery needs a person, until a durable mode exists.
DAEMON MODE scope: YES IN PRINCIPLE, as its own reviewed PR under ZEOMESSENGER-SOW-26 (the installer in bin/zmsg-remote only, no new authority). Conditions for its review:
- the plist is /Library/LaunchDaemons/<label>.plist, root:wheel 0644, with UserName=rodbot (or the exact seat user) and no root execution beyond the install itself;
- the waker binary keeps the same signed-identity check, and the plist names its exact path;
- a transactional install (snapshot, verify by the waker's own log, roll back);
- an uninstall path, and one reviewed sudo operator line (the operator's decision);
- tests for refusing a wrong user, a missing signature and an existing gui agent (no double waker: the owner lock);
- state that it cannot answer privacy dialogs, and what then fails closed.
