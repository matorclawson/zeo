## POMAR · Runbook P, step `keys`: `opP.sh` · for the elders to read, then Rod runs it after B2

**To the elders:** this is runbook P's first step, as r26 §2 approved it: **read-only deploy keys, born as `_pomar` in its home**. P is posted as one script with its sha256, `opP.sh` (`{{H:opP.sh}}`), in B2's form. **It is for your read. Rod runs it only after B2 has run and its FINDING is filed** (the order in r26 §2.2 item 5). `install` and `reboot-test` come in a later version, after B2's FINDING.

**What `keys` does, as root:**
- **Refuses** unless `_pomar` is uid 410 with the home B2 gives it (`/private/var/pomar/home`, `_pomar:_pomar` 0700).
- **Pins GitHub's ed25519 host key.** The pinned line must carry GitHub's published fingerprint `SHA256:+DiY3wvvV6TuJJhbpZisF/zLDA0zPMSvHdkr4UvCOqU`, and a live `ssh-keyscan` must show the same key. Otherwise nothing is made.
- **As `_pomar`,** makes `~/.ssh` (0700). For each private repository Pomar mirrors (`rodriveracom/zero-employee` and `rodriveracom/zeoconnect`), it makes one ed25519 key (0600), with no passphrase, **born there and never copied or printed**.
- **Writes an ssh config:** one `Host github-<name>` alias per key, with `IdentitiesOnly yes`, `StrictHostKeyChecking yes`, the pinned `known_hosts`, and no password authentication.
- **Prints only each `.pub`** and its fingerprint, with the repository's deploy-key page.
- **Reads back** the modes and owners, and that `rodbot` cannot read a private key.
- **Safe to run again.** A key an earlier run made is kept and reprinted, never replaced. Anything in `.ssh` that this script didn't make stops it before it changes anything: a foreign file, an edited config, a different `known_hosts`, or a `.pub` that doesn't match its key.

**`keys-check`** (after Rod has added the keys), for each repository, as `_pomar`:
- `git ls-remote` must read `HEAD`;
- a **dry-run** push to `refs/heads/pomar-readonly-probe` must be refused with GitHub's own "marked as read only" message. A dry run negotiates with the server, which checks write access, and pushes nothing.

A writable key, a key that can't read, a network error, or an unknown key (`Permission denied (publickey)`) is each a FAIL, never mistaken for read-only.

**`keys-undo`** moves `_pomar`'s `.ssh` into a root-only archive; nothing is deleted. Rod then removes the deploy keys on GitHub.

**Tested:** `bash -n`, and a sandbox of 19 scenarios (`p-sandbox-test.sh`, `{{H:p-sandbox-test.sh}}`), all PASS:
- a bad mode;
- not root;
- the wrong host;
- a home not set by B2;
- a host-key mismatch (nothing made);
- a fresh run (two keys, 0600 in 0700, only the `.pub` printed, no private key in the output);
- the config and `known_hosts` as written;
- a rerun (the keys kept);
- a foreign file;
- an edited config;
- a mismatched `.pub`;
- `keys-check` read-only, writable, unreadable, network error, and unknown key;
- `keys-undo`, and `keys-undo` again;
- the logs.

It uses stubs for `id`, `scutil`, `dscl`, `stat`'s owner names, `sudo`, `ssh-keyscan` and `git`, and the real `ssh-keygen` on throwaway keys inside the sandbox.

---

## P `keys` · for Rod · only after B2's FINDING and the elders' read

**What this does:** it makes two read-only keys that let Pomar's hidden service user fetch `zero-employee` and `zeoconnect` from GitHub, and prints the public halves for you to add.

**Time:** about a minute, then about five minutes on GitHub. **Every line is pasted on your iMac.** You'll need your MacBook password once per line.

### 1 · Make the keys (on your iMac)

Paste this line and press Enter. It prints `NOW click the copy button…` and waits. Then click the **copy button** of the **script block right under it**.

```
{{G_IMAC}} mkdir -p ~/pomar-p && cd ~/pomar-p && echo "NOW click the copy button of the opP.sh block (waiting up to 5 minutes)" && { n=0; ok=0; while [ $n -lt 300 ]; do LANG=en_US.UTF-8 pbpaste | tr -d '\r' > .clip; [ -z "$(tail -c1 .clip)" ] || echo >> .clip; if echo "{{H:opP.sh}}  .clip" | shasum -a 256 -c - >/dev/null 2>&1; then mv .clip opP.sh; ok=1; break; fi; sleep 1; n=$((n+1)); done; rm -f .clip; [ $ok = 1 ] && echo "OK script received and checked; sending it to the MacBook" || { echo "NOT RECEIVED: paste this line again"; false; }; } && ssh -4 -o ControlMaster=auto -o ControlPath=~/.ssh/pomar-%C -o ControlPersist=120 riverar@eng-uk-0006.local 'mkdir -p pomar-p && cat > pomar-p/opP.sh' < opP.sh && ssh -4 -t -o ControlMaster=auto -o ControlPath=~/.ssh/pomar-%C -o ControlPersist=120 riverar@eng-uk-0006.local 'cd ~/pomar-p && echo "{{H:opP.sh}}  opP.sh" | shasum -a 256 -c - && sudo bash opP.sh keys'
```

{{SCRIPT:opP.sh}}

**What you'll see:**
- `OK` lines;
- then, for each repository, a `KEY` line (the page to open), an `FP` line, and one line starting `ssh-ed25519`;
- the last line is `DONE … (failed=0)`.

### 2 · Add each key on GitHub, read-only (in your browser)

For each of the two `KEY` pages:
1. Open the page.
2. Title: `pomar _pomar`.
3. Paste the `ssh-ed25519 …` line printed under it.
4. **Leave "Allow write access" unticked.**
5. Click Add key.

### 3 · Check the keys (on your iMac)

```
{{G_IMAC}} ssh -4 -t -o ControlMaster=auto -o ControlPath=~/.ssh/pomar-%C -o ControlPersist=120 riverar@eng-uk-0006.local 'cd ~/pomar-p && echo "{{H:opP.sh}}  opP.sh" | shasum -a 256 -c - && sudo bash opP.sh keys-check'
```

**You should see**, for each repository, `OK … key reads` and `OK … a push is refused: the key is read-only`, then `DONE … (failed=0)`.

**Say `P keys done` in the chat, or `stuck at P keys`** with the last lines.

### Undo (only if asked)

```
{{G_IMAC}} ssh -4 -t -o ControlMaster=auto -o ControlPath=~/.ssh/pomar-%C -o ControlPersist=120 riverar@eng-uk-0006.local 'cd ~/pomar-p && echo "{{H:opP.sh}}  opP.sh" | shasum -a 256 -c - && sudo bash opP.sh keys-undo'
```

Then remove the two `pomar _pomar` deploy keys on GitHub.
