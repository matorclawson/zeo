## POMAR · OPERATOR RUNBOOK 2 · replaces runbook 1's blocks 1–5 and 7a/7f · one short line per block

**What went wrong in block 1:** the fault is the runbook's, not yours. Your terminal's zsh has a paste helper (`url-quote-magic`) that adds a backslash before some characters that follow a web address as you paste. The curl line arrived as `…signed.pkg\; then`, and bash rejected the file as a syntax error.

**Nothing was changed on the MacBook.** Bash rejects a file with a syntax error before running its steps. Block 0 completed fine (its log is in `/Users/Shared/zeo-prep/`), and you don't need to redo it.

**The fix: you no longer paste scripts.** The stream has put the checked scripts on the MacBook in `/Users/Shared/pomar-ops/`. Each block below is **one short line** that:
1. checks the script's sha256 against the hash printed here (if the file were changed, it refuses to run, prints `FAILED`, and changes nothing);
2. then runs it.

Each script is exactly the one from runbook 1, logs to `/Users/Shared/zeo-prep/`, and stops safely on any problem.

Connect as before, from your iMac: `ssh riverar@100.125.183.112`. Paste each line on its own. When you've finished, say **`ops done`** in the chat, or **`stuck at N`**.

---

**Block 1 · install `container` 1.4.1 and pin Go** (2–4 min; asks for riverar's password once)

```bash
cd /Users/Shared/pomar-ops && echo "398efc7fcda4995af94b3c05cf2e1f76ac10f70d0bc63dcdebf53f32751f0e7a  op1-container-go.sh" | shasum -a 256 -c - && bash op1-container-go.sh
```

The last line should say `DONE op1 finished`. **If it says `FAILED` right after the hash check**, say `stuck at 1`. **A `FAIL` on the download:** paste the same line again in a minute.

---

**Block 2 · retire the unnamed `JAZp` SSH key on rodbot** (1 min). If you know what that key is for, skip this and tell the stream its purpose instead.

```bash
cd /Users/Shared/pomar-ops && echo "52031463fd45a22e597e6f8646261962755092cc7066411ad72dad38dfa9f8f0  op2-retire-key.sh" | shasum -a 256 -c - && bash op2-retire-key.sh
```

Then, **in a new terminal on your iMac**, check that rodbot still accepts your key:

```bash
ssh -o BatchMode=yes -o ConnectTimeout=10 rodbot@100.125.183.112 true && echo "rodbot SSH OK" || echo "rodbot SSH FAILED: run the restore line block 2 printed (the NOTE line), then say stuck at 2"
```

---

**Block 3 · keep Docker Desktop from starting at login** (1 min)

```bash
cd /Users/Shared/pomar-ops && echo "be4285b76fe2c85f3b96727959f8236f19c1a881be1bce66844e2204ad01c65f  op3-docker-login.sh" | shasum -a 256 -c - && bash op3-docker-login.sh
```

If it prints a `MANUAL STEP` note, do what the note says. It's only needed if this SSH session can't change login items.

---

**Block 4 · restart after power loss** (30 s)

```bash
cd /Users/Shared/pomar-ops && echo "20dad98e451301f96d942a286f548dc58f757cd3ae3df6ab04086fe5e16a4c9d  op4-autorestart.sh" | shasum -a 256 -c - && bash op4-autorestart.sh
```

---

**Block 5 · DHCP details (optional)**

```bash
cd /Users/Shared/pomar-ops && echo "e0a542ad96b70ebf28f2eb1f3c032db5212dd785ef7f111add8fc6725cb825d2  op5-dhcp-info.sh" | shasum -a 256 -c - && bash op5-dhcp-info.sh
```

Then reserve that address for that MAC address in your router, and reply **`DHCP: reserved`** or **`DHCP: declined`** (declining is fine).

---

**Block 6 · unchanged:** reply **`second repo: <name>`** (`zeroemployeeorg/zeocore`, `rodriveracom/zeoconnect` or `rodriveracom/zeobroadcastingstudio`), or **`second repo: later`**.

---

**Block 7 · the reboot test** (LAST; on the MacBook's own network; charger plugged in). This ends the stream's session; 7g brings it back.

**7a · on the MacBook as riverar:** asks you to type REBOOT.

```bash
cd /Users/Shared/pomar-ops && echo "580b2c85f531ea2d5514e369c5eddbf323cdd18498d921edb5c9428870f5978e  op7a-pre-reboot.sh" | shasum -a 256 -c - && bash op7a-pre-reboot.sh
```

**7b–7e run on your iMac and are unchanged from runbook 1.** They contain no web addresses, so the paste helper leaves them alone. They are repeated here so that everything is in one place.

**7b · on your iMac:** wait until the MacBook can be unlocked; this prints `READY`.

```bash
T=~/pomar-reboot-times.txt; echo "reboot-issued $(date -u +%FT%TZ)" >> "$T"; H=ENG-UK-0006.local; n=0; until nc -z -G 3 "$H" 22 2>/dev/null; do n=$((n+1)); [ $n -eq 120 ] && { echo "NOT READY after 10 minutes: see the fallbacks"; break; }; sleep 5; done; nc -z -G 3 "$H" 22 2>/dev/null && { echo "ssh-port-open $(date -u +%FT%TZ)" >> "$T"; echo "READY: now do 7c"; }
```

**7c · on your iMac:** type **riverar's password**. The connection then closes, which is expected. If you get a normal prompt instead, type `exit`.

```bash
ssh -o PreferredAuthentications=keyboard-interactive,password riverar@ENG-UK-0006.local; echo "unlock-sent $(date -u +%FT%TZ)" >> ~/pomar-reboot-times.txt; echo "Now do 7d"
```

**7d · on your iMac:** wait for macOS to finish starting; this prints `BACK`.

```bash
T=~/pomar-reboot-times.txt; H=ENG-UK-0006.local; n=0; until ssh -o BatchMode=yes -o ConnectTimeout=5 riverar@"$H" true 2>/dev/null; do n=$((n+1)); [ $n -eq 120 ] && { echo "NOT BACK after 10 minutes: see the fallbacks"; break; }; sleep 5; done; ssh -o BatchMode=yes -o ConnectTimeout=5 riverar@"$H" true 2>/dev/null && { echo "ssh-back $(date -u +%FT%TZ)" >> "$T"; scp -q "$T" riverar@"$H":/Users/Shared/zeo-prep/pomar-op7-imac-times.txt && echo "BACK: times copied; now do 7e"; }
```

**7e · on your iMac:** open Screen Sharing, log in as **rodbot**, wait for its desktop, and close the window without logging out. Then paste the second line.

```bash
open vnc://ENG-UK-0006.local
```

```bash
T=~/pomar-reboot-times.txt; echo "rodbot-desktop $(date -u +%FT%TZ)" >> "$T"; scp -q "$T" riverar@ENG-UK-0006.local:/Users/Shared/zeo-prep/pomar-op7-imac-times.txt && echo "times copied; now do 7f"
```

**7f · on the MacBook as riverar** (SSH in again):

```bash
cd /Users/Shared/pomar-ops && echo "df2a2ff14f308cbc59169de4460059bf547152ad843ed72afa43abc657315fff  op7f-post-reboot.sh" | shasum -a 256 -c - && bash op7f-post-reboot.sh
```

**7g · relaunch the stream:** SSH in as **rodbot**, then:

```bash
PATH=/opt/homebrew/bin:$PATH ~/zeo/bin/zclaude pomar ~/zeo/code/pomar matorclawson --continue
```

**Fallbacks for 7, unchanged:**
- **`ENG-UK-0006.local` doesn't answer:** use `10.136.146.108`, the LAN address block 0 recorded, in 7b–7e.
- **7b or 7c doesn't work:** at the MacBook itself, type riverar's password at its login window, reply `unlocked at the machine`, and continue from 7d.
- **7d says `NOT BACK`:** paste 7d again. If the screen shows anything but a desktop or login window, say `stuck at 7d`.
