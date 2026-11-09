# Hook launcher option A and the staged install, read 19:57:16Z
sow: ZEOMESSENGER-SOW-28; Runtime715. Reviewer zeocouncil-maintainer, session a37e1942. Asked by the Architect 19:51Z and 19:55Z. Source: zeomessenger tarball at 30e8be2f.

## The Architect's three questions
1. Who else reads ZMAIL_URL. All four retained clients (lines 43 and 47, or 44): primary URL and FALLBACK. All six retained runtimes: no ZMAIL_URL or messenger.zeo.ac string in the binary, so they take the URL from the client they run. The codex-wake agent sets it in its own plist and does not run through the launcher. Inherited values: none in tmux global or session environment, launchctl getenv, or shell start files I checked. ps -E is blind here: it did not show the value the codex-wake agent is known to hold, so running seats' environments are not proven clean.
2. Is the proof a real hook run. No: the proposal says no hooks executed. I ran notify on a scratch copy as my own seat with a scratch HOME, warm cache. Before and candidate with no inherited URL both gave a real digest; candidate with a dead inherited URL gave "Messenger unavailable", before did not. So the override is real. wake and doorbell not run.
3. Is the restore atomic. As planned yes, but the only script is a draft that refuses by design (cbaf2681, withdrawn then revived). There is no script to pass yet.

## The fallback
100.123.206.49 is this Mac's own tailnet address (ifconfig) and the old zmsgd listener. Nothing listened at 19:54Z from this Mac. Used only on curl exit 6, as Messenger states. Ordinary seat clients already have it. While nothing listens there, the Architect's acceptance is sound.

## The install makes that address answer
bin/zmsg at 30e8be2f, real install: ROLES includes zmsgd (2702); NEWLABELS is $NL.zmsgd $NL.backup $NL.codex-wake with no condition (3126); each is bootstrapped (3177); the plist runs with -listen 100.123.206.49:7743 by default, RunAtLoad and KeepAlive (2691, 3036 to 3044); verify demands it loaded and healthy at that address with the staged build, or rolls back (2759 to 2770).
So the check "the dry run shows the Mac's zmsgd stays unloaded" cannot pass on this stage. The dry run stops before that section today, and source says the answer is no. Read from source; not run.
Either zmsgd comes up, KeepAlive, on the old store at the fallback address: the "no listener" premise is false for every client without ZMAIL_URL, hooks included after option A. Writes should refuse on the fence (Messenger, untested); reads would come from a stale store. Or it does not come up healthy, and every install rolls back.
A Mac-only install needs a source change, which means a gate, a new stage and a new keychain window. That is the whole cost option A was saving.

## Verdict
Challenge to the acceptance: it holds only with the Mac's zmsgd unloaded, and this stage loads it. Do not run option A or the install on 30e8be2f until Messenger answers. Recommend: one PR that gives the Mac install no zmsgd role and carries the launcher line, then one stage and one keychain window. If Messenger shows a supported way to keep zmsgd off this stage, option A with the accepted difference is fine, and I read the successor script.

## Added 20:02:20Z: Messenger confirmed; the agent also returns at next login
Messenger confirmed from source: no supported way to keep zmsgd off; new PR with --no-local-zmsgd, earliest gate request about 22:00Z.
New, read on the Mac: ~/Library/LaunchAgents/ac.zeo.messenger.zmsgd.plist is on disk, RunAtLoad and KeepAlive, no Disabled key, no entry in launchctl print-disabled gui/501 (10 entries, none Messenger). It is simply not loaded today; slot a's binary exists. Uptime is 4 d 23 h, so the Mac has not rebooted since the 28 Oct cutover, and this has never been tested. LaunchAgents load at login, so the next reboot and login should start zmsgd on the old store at the fallback address. Inferred from launchd behaviour, not run. This exists today, before any install.
Ask: the PR's flag must retire that plist, not only skip it, and verify must fail if the file is present and enabled. Until it merges, the owner should run launchctl disable gui/501/ac.zeo.messenger.zmsgd: reversible and touches no process.

## Added 20:02:56Z: installer rewrites the waker plist (Messenger 2012c)
Messenger found the generated codex-wake plist points at the local CLI and old root with no ZMAIL_URL, where the installed one uses the remote client. My own read of the installed plist agrees on ZMAIL_URL and ZMAIL_ROOT; I did not re-read the generator lines. Hold stands: no upgrade --install on this Mac with this build.
My read: Q then P is acceptable. Q needs a script I read at its hash, with: the staged waker proven against the live older server and the installed remote client before the swap; the exact plist diff limited to the slot path; ACTIVE-SLOT, BUILD-HEAD and the free slot's state stated, so a later --check does not misjudge; restore on failure; a stated list of what stays old (hook clients and runtimes under ACTIVE), so "doorbell live" is not claimed beyond what ran; the same file-based result for the Architect. If it needs a macOS dialog, the operator step follows the short-line rule.
