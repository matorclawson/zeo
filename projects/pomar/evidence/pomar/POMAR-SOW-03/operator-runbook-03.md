## POMAR · operator runbook 3 · A, the `zeroemployeeorg` half (`matorclawson-zeo`)

This covers only the **`zeroemployeeorg` half** of A. The `rodriveracom` half is stopped by a finding: `rodriveracom` is a personal account, not an organization (§33.2). Nothing here touches the classic token's directory, which stays as it is until the stream's test passes.

**Time:** about 10 minutes. **Where:** a browser signed in to GitHub **as `matorclawson`**, and a terminal on your **iMac**. When you've finished, say **`A-zeo done`** in the chat, or **`stuck at N`**.

### 1 · Create the token (browser, signed in as `matorclawson`)

1. Open GitHub → your avatar → **Settings** → **Developer settings** → **Personal access tokens** → **Fine-grained tokens** → **Generate new token**.
2. Fill it in exactly:
   - **Token name:** `pomar-zeo-2026-09`
   - **Resource owner:** `zeroemployeeorg`
   - **Expiration:** 90 days
   - **Repository access:** *Only select repositories* → `zeroemployeeorg/pomar`, and nothing else.
   - **Repository permissions:** **Contents** Read and write, **Pull requests** Read and write, **Checks** Read-only, **Commit statuses** Read-only. **Metadata** Read-only is added by GitHub on its own. Leave everything else as *No access*, and leave all **Organization** and **Account** permissions as *No access*.
3. Click **Generate token**, then **Copy**. The token is now on your clipboard, so don't copy anything else until step 2 is done.

**If GitHub says the token is *pending approval*:** the organization requires approval. As an owner of `zeroemployeeorg`, open **Organization settings** → **Personal access tokens** → **Pending requests**, then approve `pomar-zeo-2026-09`. Then do step 2.
**If `zeroemployeeorg` isn't offered as a resource owner:** the organization blocks fine-grained tokens. Stop and say **`stuck at 1: no zeroemployeeorg owner`**.

### 2 · Log it in on the MacBook (iMac terminal)

This line checks the placed script's hash, sends the token from your clipboard over SSH on stdin, and logs it in to its own directory. The token is not shown, not written to a log, and not kept in shell history.

```
pbpaste | ssh -o BatchMode=yes rodbot@100.125.183.112 'cd /Users/Shared/pomar-ops && echo "246f8aa7906fa7c11c8d256da9d9dbe4742b8242c8c8a000e81c5e244c8aafc7  opA1-login-zeo.sh" | shasum -a 256 -c - >&2 && bash opA1-login-zeo.sh'
```

Then clear your clipboard:

```
pbcopy < /dev/null && echo "clipboard cleared"
```

**Expected:** `OK` lines for "a fine-grained token arrived", "logged in", "belongs to matorclawson" and "can push to zeroemployeeorg/pomar", then `DONE`.

**If a line says `FAIL`:**
- **"nothing arrived":** the clipboard was empty. Copy the token again (step 1.3, or regenerate) and repeat step 2.
- **"not a fine-grained token":** something else was copied. Copy the token and repeat.
- **"gh refused the token":** run the revert line, regenerate the token and repeat.
- **"cannot push":** the approval above is still pending. Approve it, then run the check line below.
- **`shasum` says FAILED:** the placed script changed. Stop and say **`stuck at 2: hash`**.

**Check line** (when the approval came after step 2):

```
ssh -o BatchMode=yes rodbot@100.125.183.112 'GH_CONFIG_DIR=$HOME/.config/zeo-seats/matorclawson-zeo /opt/homebrew/bin/gh api repos/zeroemployeeorg/pomar --jq .permissions.push'
```

It should print `true`.

### Revert (any time)

In the browser, **delete** the token `pomar-zeo-2026-09`. Then, on the iMac:

```
ssh -o BatchMode=yes rodbot@100.125.183.112 'mv $HOME/.config/zeo-seats/matorclawson-zeo $HOME/.config/zeo-seats/matorclawson-zeo.revoked-$(date -u +%Y%m%dT%H%M%SZ) && echo "moved aside"'
```

Nothing else changes: the stream keeps using the classic token until its own test passes.

### What the stream does afterwards (no action from you)

1. From the new directory: `gh api user`, one `git ls-remote` of `zeroemployeeorg/pomar`, and one write outside the grant that must be refused.
2. The wrapper is switched for `zeroemployeeorg` only (`pomar-gh-dirs.conf`), and the git helper is routed by URL prefix. The classic directory stays for `rodriveracom` until that half is ruled on.
3. The readback goes into records.
