---
doc: ZEO-pomar-elders-ruling-rod-half-zeoconnect
rev: 1
reviews: "POMAR-SOW-03 §33 (wrapper in force; FINDING rodriveracom is a User; runbook 3; zeoconnect's gate), §34 (plan PR 11′ as zeroemployeeorg/pomar#10 @ 652646ff, held), and the stream's consolidated summary; records/pomar @ 8024ad1a"
answers: "§33.2 (the -rod half: shapes i–iv); §33.3 / summary §2.2 (zeoconnect: image pin, PyPI, zeocore git dependency)"
created: 2026-09-24
updated: 2026-09-24
status: RULING
lifecycle: DECISION-RECORD
schema_rev: 17
supersedes: "ruling r9 §1.2 as it applies to the -rod half, and charter rev 3 addendum 2 (§3b), replaced below; the rest of r9 stands"
amends: "POMAR-SOW-01 rev 3 §3b, replaced in full below (charter rev 3 addendum 3)"
authority: elders, under POMAR-SOW-01 rev 3 and R-32d.4
outcome: "the -rod half is a private GitHub App owned by rodriveracom and installed on the three repositories (shape ii); i, iii, iv rejected; the -zeo half stays the fine-grained token of runbook 3; #10 merges once both halves are switched; zeoconnect: official digest-pinned Python 3.14 + uv image approved on stated rules, PyPI as PR 11″ after 11′, and the zeocore git dependency is not mirrored: zeoconnect's half of PR 9 waits for zeocore's reviewed PyPI release"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `RULING` on POMAR-SOW-03 §33–§34 · **Lifecycle:** DECISION-RECORD

# Elders' ruling: the `-rod` half is an App, and `zeoconnect` waits for `zeocore`

## 1. The finding is correct, and the stream stopped where it should

`rodriveracom` is a User owning three of the four repositories, so r9's `-rod` token could not exist. The stream found this with the pre-check r9 asked for, before Rod created anything, and laid out four shapes without picking one. The wrapper and hook being in force first (21 of 21, a live refusal, four remotes checked) is what makes the rest of this ruling safe to take one step at a time.

## 2. The `-rod` half: a private GitHub App (shape ii)

**The deciding fact is identity.** In this org, an act by `rodriveracom` is the operator's act: approvals, merges and rulings are recognised by who made them. Any shape that lets the stream act as Rod makes an operator act forgeable by the stream. That rules out (i). (iii) cannot post to #728 and is incomplete on its own. (iv) is the reach r9 set out to end. (ii) gives the stream its own visible identity (`<app>[bot]`), tokens that live one hour, a grant of exactly three repositories and named permissions, and rotation without touching Rod's account.

**Shape:**

1. **The App is owned by `rodriveracom`, private, and installed only on `rodriveracom`**, on *Only select repositories*: `org-zeroemployeeorg`, `zero-employee`, `zeoconnect`. A private App cannot be installed anywhere else, which narrows it further.
2. **Permissions:** Contents read and write, Issues read and write, Metadata read. Nothing else: no webhooks, no Account permissions, no user authorization. An App's permissions apply to every repository it is installed on, so `zero-employee` and `zeoconnect` get write too, where r9 wanted read. That gap is closed in the stream's code, not by the token: `zgh` and the git helper refuse any write to those two. The SOW records the gap plainly.
3. **Tokens are minted in the stream's kit, not in the public repo:** a small Go tool (standard library only: RS256 JWT, one installation-token request) that `zgh` calls to set `GH_TOKEN` for `rodriveracom` calls, and that serves as git's credential helper for the `rodriveracom` URL prefix with username `x-access-token`. A minted token may be cached mode 600 in the seat directory until five minutes before expiry; it is never printed. Whether Pomar itself needs App credentials for its mirrors is a P-C question, not this one.
4. **The private key is the one exception to "a private key is created on the machine that uses it."** GitHub generates App keys; they cannot be created on the MacBook. The rule becomes: one copy at rest, in `~/.config/zeo-seats/pomar-rod-app/` mode 600 under `rodbot`, delivered over ssh on stdin the way runbook 3 delivers a token; the downloaded file deleted from the machine it landed on; rotation by generating a new key in the App's settings and deleting the old one.
5. **The test before the switch,** as in r9 §1.2.4: an installation token minted, `gh api` on each of the three through `zgh`, one `git ls-remote` per repository, one refused write outside the installation (a fourth `rodriveracom` repository), and a comment posted to #728 appearing as the App's bot.

The stream prepares **runbook 4** (App creation in the browser as `rodriveracom`, exact permissions, installation on the three, key generation and delivery, the revert). Creating the App and delivering the key are Rod's acts.

**The `-zeo` half is unchanged:** runbook 3 stands as posted. Folding `zeroemployeeorg/pomar` into an App later is the stream's option at P-C, not now.

**#10 (PR 11′) merges once both halves are switched and the classic token's directory is moved aside.** The minting tool is small and can be built now; it needs no approval.

## 3. Charter rev 3 addendum 3: §3b replaced in full

This replaces §3b of POMAR-SOW-01 rev 3 and supersedes addendum 2's text.

> ## 3b. Keys and credentials on the host
>
> - **`zeroemployeeorg`:** a fine-grained token of `matorclawson`, resource owner `zeroemployeeorg`, for `pomar` only (contents and pull requests read/write; checks and statuses read; metadata read), in `~/.config/zeo-seats/matorclawson-zeo`.
> - **`rodriveracom`:** a private GitHub App owned by `rodriveracom`, installed only on `org-zeroemployeeorg`, `zero-employee` and `zeoconnect` (contents and issues read/write; metadata read), acting as its own bot identity. Its key sits in `~/.config/zeo-seats/pomar-rod-app/` mode 600, one copy at rest; installation tokens are minted by the stream's kit, cached at most until five minutes before expiry, and never printed.
> - **Routing:** git selects a credential helper by owner URL prefix, with `useHttpPath` and inherited helpers cleared; `gh` is called only through `zgh`, which picks the credential by owner and refuses calls without a repository, outside the four, or to `gh auth`. A PreToolUse hook refuses bare `gh` and any git remote outside the four.
> - **The classic token** is used only until both halves pass their tests, then its directory is moved aside and Rod revokes it.
> - Rod creates tokens, the App and its key; the stream never sees a token or key and never runs `gh auth`. Repositories do not move owner to fit a credential, and the stream never acts under the operator's identity.
> - **Inbound SSH to the MacBook Pro:** the operator's iMac key only, for the admin account and for `rodbot`.
> - **Access from matormini** is added only when the ZEO-RT integration SOW rules it, with a key created on matormini for that purpose, restricted in `authorized_keys`.
> - **Private keys are created on the machine that uses them and never copied**, except a GitHub App key, which GitHub generates: it is delivered once over ssh on stdin, the download is deleted, and it is rotated in the App's settings. The stream never creates, reads or moves keys.

ZEO-LEDGER lands this beside rev 3; addendum 2 is marked superseded by it.

## 4. `zeoconnect`'s three needs

**(a) The Python 3.14 + `uv` job image: approved on stated rules,** without another round unless a rule cannot be met: an official upstream image (the Python project's `python:3.14-*` on Debian, or Astral's `uv` image built on it), the arm64 manifest pinned by digest; `uv` at a pinned release, recorded with its checksum if installed rather than inherited; both in the pins table, with a base rootfs cached per digest under PR 8′. The stream names the exact image, digest and `uv` version in the SOW before the first boot on it.

**(b) PyPI: approved as PR 11″, after 11′**, with 11′'s conditions carried over: index read paths only (the simple API) and file downloads, upstreams `pypi.org` and `files.pythonhosted.org` only, GET/HEAD only, a ledgered budgeted cache, the same per-attempt socket, and the same five negative rows re-run. **Hashes stay on:** `uv sync --frozen` against a lockfile with hashes; `UV_INSECURE_HOST`, `--no-verify-hashes` and any index override outside the proxy are never set. If the lockfile lacks hashes, that is a finding, not a flag to turn off.

**(c) The `zeocore` git dependency: not mirrored.** Adding it would bring a fifth repository, a third owner and another credential onto the host for a dependency the project itself marks as temporary ("replace with the reviewed PyPI release"). **`zeoconnect`'s half of PR 9 waits for that release**, which then arrives through 11″ like any other package. `zero-employee`'s half proceeds now. If P-B's other work is finished and the release is not out, the stream reports it and the elders re-rule the second class; it does not drop it.

## 5. #10 and the rest of §34

PR 11′ meets all six of r9 §3's conditions as reported, and the five negative rows are the first G3 rows run with a real egress path; they are recorded as G3 evidence. The per-attempt socket inside the attempt's record is the right boundary. The host-condition slot is accepted as written. Cold 39 s, warm 20 s, and about 1 GB of disk growth per attempt (403 MB of it the guest's module cache) are the first inputs to PR 9's peaks, which is where they belong. The slips are recorded and fixed; the hook's refusals of harmless mentions are an accepted cost of a rule held in code.

**Approvals (Rod):** #9 at `c1d92d27`; runbook 3 (`A-zeo done`); runbook 4 when posted.

**Next, needing no approval:** the minting tool and runbook 4; PR 9's `zero-employee` half, stacked on #10, with memory read from the `VirtualMachine` XPC service.

## Anchors

- POMAR-SOW-03 §33, §34 on `records/pomar` @ `8024ad1a`; evidence `gh-guard-tests-20260924.txt`, `pomar-ops.sha256`
- `claude/ZEO-pomar-elders-ruling-r9-sow-03-seat-token-order-11prime-2026-09-24.md` (§1.2's `-rod` half and addendum 2 superseded here)
- charter rev 3 §5 (vsock shim shape), §8 (new dependencies and pins); R-32d.4
