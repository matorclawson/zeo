# Bring back ZBS and POMAR (Claude seats), then let them update themselves

**Created:** 2026-10-06 · **Status:** advisory runsheet from the external adviser. The operator decides. **Not run by the adviser:** this session can't execute commands. Every line below is built from launch lines that worked before (matormini table, zclaude-mbp v2, the POMAR ssh line).

The idea: you do only the parts that need you at the keyboard, which are starting the session and pasting one message. After that, each seat fetches, checks its own state and reports. You don't run git.

---

## Part 1: ZBS on matormini

Do this in **matormini's own Terminal or Screen Sharing, not over SSH**, so the keychain is unlocked.

**Step 1. Check the folder name and that nothing else is working in it.** The folder name has an old typo (`broacasting`), so check it before using it. The second line looks for a Claude or Codex process already running in that folder. It should print nothing.

```bash
ls -d /Volumes/AIPEMedia1/code/zeroemployeeorg/*zbs*
ps -axo pid,command | grep -E '[c]laude|[c]odex' | grep -i zbs
```

If the first line prints a different folder name, use that name in step 2. If the second line prints anything, stop: something is already working there.

**Step 2. Start the tmux session with a plain shell, set the seat and enter it.**

```bash
tmux new-session -d -s zbs -c /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
tmux set-option -p -t zbs @zeo_seat master
tmux attach -t zbs
```

**Step 3. Inside the session: load the seat, check it, and start Claude.**

```bash
exec zsh -l
```

You should see `Seat verified: master -> matorclawson (gh + SSH)`. Then:

```bash
/Volumes/ZeoWork/bin/zclaude zbs "$PWD" --continue
```

If Claude says there's no conversation to continue, run the same line without `--continue`. If it asks you to log in, use `/login`. That one step is yours, because it's a credential.

**Step 4. Paste the update message (Part 3) into the ZBS seat.**

To leave the session running: press **Control-b**, then **d**. To come back later: `tmux attach -t zbs`.

---

## Part 2: POMAR on the MacBook (eng-uk-0006)

**Step 1. Connect and open (or create) the pomar tmux session.** Run this from matormini's Terminal. The session starts with a plain shell, so `/exit` inside Claude won't kill it.

```bash
ssh -4 -t rodbot@eng-uk-0006.local '/opt/homebrew/bin/tmux new-session -A -s pomar'
```

**Step 2. Inside that session, check that no Codex or Claude is already working on Pomar.** Codex has been working on Pomar this week, and two agents must never edit the same checkout. This should print nothing:

```bash
ps -axo pid,command | grep -E '[c]laude|[c]odex' | grep -i pomar
```

If it prints a Codex process, stop. Tell me what it printed, and we'll choose a separate worktree for the Claude seat.

**Step 3. Start the seat.**

```bash
~/zeo/bin/zclaude pomar ~/zeo/code/pomar matorclawson --continue
```

If Claude says it isn't logged in, the cause is usually the keychain being locked over SSH. Unlock it, then run step 3 again:

```bash
security unlock-keychain ~/Library/Keychains/login.keychain-db
```

It asks for rodbot's Mac password. If Claude still isn't logged in, use `/login`.

**Step 4. Paste the update message (Part 3, with the POMAR addition) into the POMAR seat.**

---

## Part 3: the message to paste into each seat

Paste this into ZBS, and also into POMAR. Pomar additionally gets the paragraph below it.

> Operator here. You have been offline since about 2026-09-30. A lot changed while you were away; ZEO-RT continued on Codex. Do this yourself, start to finish. Don't ask me to run anything.
>
> 1. Run your boot check (CLAUDE.md §1) and confirm the seat: `echo "seat=$ZEO_TMUX_SEAT account=$ZEO_TMUX_ACCOUNT"`. On matormini expect master / matorclawson.
> 2. Run `git fetch origin`. Report:
>    - your branch and HEAD;
>    - how far you are ahead of or behind `origin/main` (and your own upstream);
>    - any dirty or untracked files.
> 3. If your tree is clean and only behind, fast-forward with `git merge --ff-only`. If it is dirty or has diverged, change nothing and report it. No stash, reset, clean, rebase or force-push.
> 4. Catch up on what happened. Read the latest comments on rodriveracom/org-zeroemployeeorg issues #763, #769, #734 and #779, plus your own SOW chain. Then summarise what affects your stream.
> 5. File a dated status SOW with a resting status:
>    - what you found;
>    - what you did;
>    - your proposed next step.
>    Lint it, then commit it by explicit path and push that SOW. Only your own SOW is pushed: no code pushes, no merges, nothing destructive.
> 6. Reply here with a five-line summary and the SOW path.

**POMAR addition (paste after the message above):**

> Pomar context: PR51 merged into main at `2cadf31847b43921dc328e5542d810ffd6bd227d`. It adds the Codex app-server 0.160.0 dynamic tools and `pomar.controller/v1`:
> - the `inbox`, `ack` and `answer` tools;
> - host-proxied `/v1/environments/{id}/agent/controller/requests` plus `/{request_id}/reply`.
>
> The exact contract is in org issue #769, comment 6009506688. The operator wants the same capability for Claude Code seats. For now, **recon only, no build**:
> - read PR51 and the contract;
> - then add a FINDING section to your status SOW, covering:
>   (a) what the Codex bridge actually does, citing files and lines;
>   (b) the Claude Code mechanism that would give a Claude seat the same three tools against the same controller endpoints. The obvious candidate is an MCP server; verify it against Claude Code's current documentation, not from memory;
>   (c) what can be shared unchanged with the Codex path, and what can't;
>   (d) the decisions the operator or ZEO-RT must make before building.
>
> Note that the latest supplied Pomar `make verify` log failed the 85% storage guard. Report whether that still blocks your gate on this host; don't clean anything up.

---

## Afterwards

When both seats have replied, send me their summaries. The next step is the Claude Code version of the bridge, which should be built from Pomar's FINDING, not from my guess. A one-command seat menu (`zt`: list the zeo tmux sessions, pick one, start the missing ones) is drafted and can follow once these two are back.
