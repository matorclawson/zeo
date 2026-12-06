<!-- Documentation revision: 2026-09-11-GO-1 · Doctrine: CLAUDE.md Rev 18
     Replaces the retired package-upgrade command with qualified Go installation
     and exact source-identity checks. Original Codex walkthrough: 2026-08-24. -->
# Getting started with Codex (step by step)

This guide is for a human, not an expert, sitting at a terminal, who wants to
use OpenAI Codex instead of (or alongside) Claude Code with `zeo`. It assumes
you don't know what a "seat," a "relay," or an "MCP server" is yet. Every
command in the original walkthrough was checked on 2026-08-24. The Go
installation revision below is source-reviewed; it does not claim a new live
Codex or receiving-machine qualification.

If you already ran `zeo relay start` and are confused about what happened,
skip straight to [If you already ran `zeo relay start`](#if-you-already-ran-zeo-relay-start).

---

## The three things you need to understand first

**1. "Master" and "Sparring" are not people or processes — they're *roles*
you can ask Codex to play.** `zeo-master`, `zeo-sparring`, and `zeo-stream`
are just names for instruction files. Naming one doesn't start anything by
itself — it's like naming a job title, not calling a specific employee.

**2. Codex only "becomes" one of these roles when you explicitly ask it to,
inside a real interactive Codex session.** There is no background service
that keeps a Master or a Sparring "running" for you. You open Codex, you
tell it (in plain English) to act as `zeo-master`, and *that conversation*
is Master until you close it.

**3. "The relay" is just a shared mailbox, not a phone line.** When you have
two Codex sessions open — one acting as Master, one acting as Sparring —
they don't talk to each other automatically. They leave messages for each
other in files on disk (inside your corpus, under `executions/relay/`), and
each one has to actively check its mailbox. `zeo relay start` sets up the
*mailbox*, not a live connection between two chat windows.

**4. Saying "act as zeo-master" is not the same as having a mailbox
address or the right GitHub account.** The role's instructions check
environment variables to know which mailbox is theirs and which GitHub CLI
profile they should use. Starting in `zero-employee` 0.10.0, the safe path is
`zeo seat launch`: it checks the account first, registers the mailbox, and only
then opens Codex.

Keep those four ideas in mind and the rest of this doc will make sense.

---

## Step 0: Check your machine is ready

Run this once. It tells you what's installed and what's missing — read it
top to bottom, it's short.

```bash
codex --version
zeo --version
```

You want to see real version numbers for both, not "command not found." If
`codex` is missing, install it:

```bash
curl -fsSL https://chatgpt.com/codex/install.sh | sh
```

> **If you installed Codex via Homebrew (`brew install --cask codex`),
> uninstall it and use the command above instead.** The Homebrew build has a
> known, confirmed bug where running real shell commands times out
> ("negotiating with the code-mode host"). The official installer above does
> not have this problem — this was tested and fixed, not theorized.
> ```bash
> brew uninstall --cask codex
> curl -fsSL https://chatgpt.com/codex/install.sh | sh
> ```

Log in if you haven't:

```bash
codex login
```

Confirm you're actually logged in and reachable:

```bash
codex doctor
```

Look for a line under **Authentication** / **reachability** confirming
`ChatGPT auth` and a reachable endpoint. If it says not authenticated, run
`codex login` again.

Use the qualified Go runtime described in [Getting started](getting-started.md#1-select-a-qualified-go-installation)
and [Releasing](releasing.md). Select its approved platform bundle and compare
its checksum and source commit with the release approval before changing PATH.
A historical package version number alone does not identify the Go successor.
After selecting that installation, inspect it:

```bash
command -v zeo
zeo --version --json
zeo --help
```

Require `language` to be `go`, `source.runtime_release_sha` to equal the approved
source commit, `source.build_identity_available` to be true and
`source.build_identity_modified` to be false. If these checks disagree, correct
the selected installation before launching a seat. Public release qualification
is still pending; this guide does not authorize a package upgrade or deployment.
Changing an interactive PATH does not upgrade a running daemon or existing
console generation; use the [Go operations guide](operator-runtime-operations-v7.md)
for those separately authorized transitions.

---

## Step 1: Point Codex at your corpus

"Corpus" is this project's word for the folder that holds your `zeo`
governance files (SOWs, rulings, `claude-md/CLAUDE.md`). In this org that's
usually the `org` repo.

```bash
cd ~/code/zeroemployeeorg/org
```

Everything from here on assumes your terminal is **inside that folder**. If
you `cd` somewhere else partway through, come back here first — most `zeo`
commands need to be run from inside the corpus, and they will tell you
plainly if they aren't ("run from inside a corpus") rather than silently
doing the wrong thing.

---

## Step 2: Install Codex's config files into this corpus (one-time, per corpus)

This is the step that's easy to skip and then get stuck on. Run:

```bash
zeo bridges . --codex
```

This writes (if they don't already exist):

- `.codex/config.toml` — tells Codex how to talk to `zeo` (see Step 3)
- `.codex/agents/zeo-master.toml`, `zeo-sparring.toml`, `zeo-stream.toml` —
  the actual instruction files for each role
- `.codex/skills/*` — smaller how-to files the roles reference

It will print `SKIP` next to anything that already exists — **it never
overwrites a file you already have**, even an old one. That matters: if you
installed these files a while ago and `zeo` has been updated since, your
copies can go stale (see the box below).

Check it worked:

```bash
zeo doctor --codex
```

You want to see something like this, with your three agent files listed and
`.codex/config.toml` under `config_files`:

```json
{
  "codex": { "binary": "/Users/you/.codex/...", "version": "codex-cli 0.149.0", ... },
  "agent_files": ["zeo-master.toml", "zeo-sparring.toml", "zeo-stream.toml"],
  "config_files": ["AGENTS.md", ".codex/config.toml"]
}
```

**If `config_files` does NOT include `.codex/config.toml`**, the write was
skipped because you had an old, empty, or partial one there already — check
what's actually in it:

```bash
cat .codex/config.toml
```

It needs an `[mcp_servers.zeo]` block (shown in Step 3). If it's missing or
looks nothing like that, delete the file and re-run `zeo bridges . --codex`.

> **Stale persona files.** `zeo bridges` never overwrites an existing file,
> which means if you installed `.codex/agents/zeo-master.toml` a while ago
> and `zeo` has shipped a newer version of that file since (check with
> `zeo --version` — anything before `0.10.0` predates the guarded
> `zeo seat launch` workflow), you
> are silently running the old instructions. There is currently no
> one-command refresh for this. The safe fix, any time you're unsure:
> ```bash
> rm .codex/agents/zeo-master.toml .codex/agents/zeo-sparring.toml .codex/agents/zeo-stream.toml
> zeo bridges . --codex
> ```
> This is safe to run even if your files were already current — it just
> rewrites them from what your installed `zeo` ships today.

---

## Step 3: Understand what `.codex/config.toml` actually did

Open it:

```bash
cat .codex/config.toml
```

You'll see:

```toml
[mcp_servers.zeo]
command = "zeo"
args = ["mcp-server"]
```

This tells Codex: *"whenever you need to, you're allowed to start the
program `zeo mcp-server` and talk to it."* `zeo mcp-server` is a small
program that exposes `zeo`'s own commands (checking the board, sending relay
messages, reading a stream's inbox) as tools Codex can call directly,
instead of you or Codex having to type out full `zeo ...` commands by hand
in the terminal every time.

**You do not need to run `zeo mcp-server` yourself.** Codex starts it
automatically, in the background, only when it actually needs it, for as
long as your Codex session is open. If you're curious what tools it offers:

```bash
echo '{"jsonrpc":"2.0","id":1,"method":"tools/list"}' | zeo mcp-server
```

That's a manual, one-off peek — not something you need to do day to day.

---

## Step 4: Configure Master and Sparring accounts before launching

`zeo seat launch` requires a local `.zeo/seats.toml` file with an
`account_login` for the seat it is about to launch. Create the file before
starting Master or Sparring:

```bash
zeo seat init
```

Then open `.zeo/seats.toml` and add both launch targets. The most explicit
beginner setup is to map the exact relay instance names you will launch. Use
your own local GitHub CLI config directories and account names:

```toml
[seats.master-zeroemployee-1]
gh_config_dir = "~/.config/gh"
account_login = "your-author-account"

[seats.sparring-zeroemployee-1]
gh_config_dir = "~/.config/gh-profrodai"
account_login = "your-review-account"
```

The author account and review account must be different if Sparring is expected
to approve pull requests. GitHub does not allow an account to approve its own
PR.

You can also define generic fallback seats. These are useful when many instance
names should use the same account:

```toml
[seats.master]
gh_config_dir = "~/.config/gh"
account_login = "your-author-account"

[seats.sparring]
gh_config_dir = "~/.config/gh-profrodai"
account_login = "your-review-account"
```

Exact instance mappings, such as `[seats.sparring-zeroemployee-1]`, are
preferred and are sufficient by themselves. If no exact instance mapping exists,
`zeo seat launch` falls back to the generic seat mapping, such as
`[seats.sparring]`.

Check the file is visible:

```bash
zeo seat
```

If `zeo seat` says no `seats.toml` exists, do not launch yet. Fix Step 4 first.

---

## Step 5: Start Master with one guarded command

Do this from a plain terminal inside your corpus folder:

```bash
zeo seat launch master --instance master-zeroemployee-1 --exec codex
```

Replace `master-zeroemployee-1` with your own instance name if you are not
working on the zero-employee project. Keep the name stable for that live
conversation; it is Master's mailbox address.

If the configured GitHub account is wrong, or the relay instance cannot be
registered, the launcher fails before Codex opens. That is the point: a Master
or Sparring session with the wrong inherited shell identity is worse than no
session.

Once Codex opens, type:

> Act as the zeo-master agent. Read `.codex/agents/zeo-master.toml` and
> follow its instructions exactly.

Codex will load that persona. Because `zeo seat launch` started Codex with
`ZEO_INSTANCE_ID`, `ZEO_SEAT`, and the configured GitHub environment already
set, its first identity check resolves to the real registered instance. From
here, this conversation is your Master.

The launcher is intentionally stricter than manual setup. It requires
`account_login` in `.zeo/seats.toml` and verifies `gh api user --jq .login`
before registration.

---

## Step 6: Open a second terminal and start Sparring

Master and Sparring are two separate conversations, so you need a second
terminal or tmux window.

> **Careful here — this is where it's easy to go wrong without any error
> message telling you.** Many terminal apps' "new tab" or "new window"
> (Terminal.app, iTerm2, and others, depending on settings) start the new
> shell by cloning whatever your *first* terminal already had exported. If
> you start Sparring with plain `codex`, it may inherit Master's
> `ZEO_INSTANCE_ID`, `GH_CONFIG_DIR`, or SSH settings and correctly refuse to
> fake a review. Use `zeo seat launch` for each seat instead of relying on
> shell inheritance.

Also `cd` into the same corpus. For zero-employee Sparring, run:

```bash
cd ~/code/zeroemployeeorg/org
zeo seat launch sparring --instance sparring-zeroemployee-1 --exec codex
```

For DuckTyper Sparring, use the DuckTyper instance name instead:

```bash
cd ~/code/zeroemployeeorg/org
zeo seat launch sparring --instance sparring-ducktyper-1 --exec codex
```

Do not swap these names casually. `sparring-zeroemployee-1` and
`sparring-ducktyper-1` are different mailboxes for different project contexts,
even if both map to the same GitHub review account.

Once Codex opens, type:

> Act as the zeo-sparring agent. Read `.codex/agents/zeo-sparring.toml` and
> follow its instructions exactly.

You now have two Codex windows open side by side, each with a real,
registered mailbox address: one is Master, one is Sparring. Neither knows
the other exists yet — that's what the mailbox (the relay) is for.

### Account names versus relay names

This part is easy to confuse, so here is the plain version:

- `sparring-zeroemployee-1` or `sparring-ducktyper-1` is the **relay address**.
  It is how Master sends messages to the Sparring Codex session.
- `profrod-ai` or your own review account is the **GitHub login**.
  It is the account that actually clicks Approve on a pull request.

Those two names are usually different. Step 4 created the local mapping that
lets `zeo` prove which GitHub account belongs to each relay instance. An exact
instance mapping is preferred and sufficient:

```toml
[seats.sparring-zeroemployee-1]
gh_config_dir = "~/.config/gh-profrodai"
ssh_key = "~/.ssh/id_ed25519_profrodai"
account_login = "profrod-ai"
```

If many Sparring instances use the same review account, define the generic
fallback instead:

```toml
[seats.sparring]
gh_config_dir = "~/.config/gh-profrodai"
ssh_key = "~/.ssh/id_ed25519_profrodai"
account_login = "profrod-ai"
```

Change the values to your own machine:

- `sparring-zeroemployee-1` is an exact relay-instance mapping and wins when
  present; `sparring` is the generic fallback when no exact mapping exists.
- `gh_config_dir` is the separate GitHub CLI login directory for the review
  account.
- `ssh_key` is optional; use it only if that GitHub account pushes over SSH.
- `account_login` must be the GitHub username that appears on the PR review.

`zeo seat launch` verifies the configured GitHub account before Codex opens and
registers the relay instance. If the shell would still review as the Master
account, it fails closed instead of launching a poisoned Sparring session.
`account_login` is mandatory for this launcher. If Codex cannot be executed,
the relay instance is not left active.

**If you already tried the old manual register/export flow:** close the poisoned
Codex session and start again with `zeo seat launch`. If `zeo` says an active
instance already exists, retire that exact instance first:

```bash
zeo relay retire --instance <old-instance-name>
zeo seat launch sparring --instance sparring-zeroemployee-1 --exec codex
```

Retiring marks the old mailbox inactive. It does not delete message history.

---

## Step 7: Let them leave messages for each other

Inside the Master window, once it's had a chance to look at the board, you
can just ask it directly:

> Send a relay message to Sparring asking them to review RULING-XXX.

Because `.codex/config.toml` wired up the `zeo` MCP server, Master can do
this itself — it doesn't need you to type a `zeo relay send ...` command by
hand. It'll use the `zeo_relay_send` tool internally. If you want to watch
what's happening at the file level (optional, just for your own
understanding), open a third plain terminal (not a Codex session) and run:

```bash
zeo relay status
```

This shows how many messages are queued, delivered, and acknowledged — it's
just reading the same mailbox files both Codex windows are using.

In the Sparring window, ask it to check its mail:

> Check for any relay messages waiting for you and respond.

That's the whole loop: Master writes a message → it sits in a file →
Sparring reads it when asked → Sparring writes a reply → Master reads it
when asked. Nothing pushes automatically between the two live chat windows;
each side has to be asked (by you) to check.

---

## What `zeo relay start` is actually for (and what it is *not*)

You may see this command mentioned elsewhere:

```bash
zeo relay start --master zeo-master --sparring zeo-sparring
```

**Do not run this expecting it to open Codex windows or connect two live
sessions for you — it doesn't do that.** What it actually does, in plain
terms:

- It creates two placeholder mailbox entries (one for Master, one for
  Sparring) in `executions/relay/instances/`.
- Without the `--live` flag, those placeholders are **fake** — not
  connected to any real Codex process at all. You'll see
  `"runtime_address": "fake-master-1"` in the files it writes. This is a
  test/demo mode, not a real starting point for actual work.
- It runs exactly one "delivery pass" over any queued messages, then exits.
  It does **not** keep running, and it does **not** start `codex` for you.

If you ran this already and are staring at a `{"master": "master-local",
"sparring": "sparring-local", ...}` result with no idea what to do next —
that's expected confusion, not something you did wrong. See the next
section to clean it up.

---

## If you already ran `zeo relay start`

You likely have two harmless placeholder files sitting in your corpus. Check:

```bash
cat executions/relay/instances/master-local.json
cat executions/relay/instances/sparring-local.json
```

If you see `"runtime": "fake"` or a `runtime_address` starting with
`fake-`, these are not connected to anything real — they're safe to leave
alone (nothing else in the system will get confused by them) or safe to
retire cleanly:

```bash
zeo relay retire --instance master-local
zeo relay retire --instance sparring-local
```

Retiring just marks them inactive — it doesn't delete any history. Then
start fresh from **Step 4** above to configure seats, then launch with
`zeo seat launch`. That's the real starting point; the fake `relay start` run
doesn't need to precede it.

> If you try to launch a new Master or Sparring instance while an old one is
> still active, `zeo seat launch` stops before opening Codex. Retire the old
> instance by name (`zeo relay retire --instance <name>`), then launch again.

---

## Quick reference: the commands that matter day to day

| What you want | What to run / do |
|---|---|
| First-time setup in a corpus | `zeo bridges . --codex` |
| Check Codex + zeo are both healthy | `zeo doctor --codex` |
| Start being Master | `zeo seat launch master --instance master-zeroemployee-1 --exec codex`, then say "act as zeo-master" |
| Start being zero-employee Sparring | `zeo seat launch sparring --instance sparring-zeroemployee-1 --exec codex`, then say "act as zeo-sparring" |
| Start being DuckTyper Sparring | `zeo seat launch sparring --instance sparring-ducktyper-1 --exec codex`, then say "act as zeo-sparring" |
| See the mailbox state (optional, read-only) | `zeo relay status` |
| Clear out a stuck/fake registration | `zeo relay retire --instance <name>` |
| Run a one-off Codex task with no persona (scripted/CI use) | `codex exec "<prompt>" --sandbox read-only` |

---

## A startup warning you can ignore

You may see this when `codex` starts:

```
⚠ MCP client for `codex_apps` failed to start: ... HTTP 401: token_expired
⚠ MCP startup incomplete (failed: codex_apps)
```

`codex_apps` is a **built-in Codex feature (ChatGPT's own Apps/connectors),
completely separate from the `zeo` MCP server this doc sets up.** It is not
in `.codex/config.toml`, and it failing does not affect anything in this
guide — `zeo-master`/`zeo-sparring` still load and work normally. Confirm
your own auth and the `zeo` wiring are fine independently of this warning:

```bash
codex doctor   # look for "✓ auth" and "✓ mcp"
```

If those show green, the `codex_apps` warning is just noise from a feature
this guide doesn't use — continue on.

---

## If something doesn't match what you see

The original walkthrough was checked on a real machine on 2026-08-24, against
`codex-cli 0.149.0` and `zero-employee 0.10.0`. The 2026-09-11 Go installation
revision replaces its package-management step and uses the current Go CLI's
source-identity fields; it has not rerun that earlier live walkthrough. If your
output looks different, your versions may differ — check
with `codex --version` and `zeo --version` and compare. **Where this doc and
what you actually see disagree, trust what you see, and treat this doc as
needing an update** — that's not a special rule for this file, it's how
every doc in this org is meant to be treated.

## Further reading (for the "why," once you're comfortable)

- [`RULING-351`](../../org/ruling/RULING-351-codex-full-parity-b-and-c-not-a-daemon-port.md) — why this design (two human-driven sessions plus a file mailbox) was chosen over a literal always-on daemon.
- [`RULING-353`](../../org/ruling/RULING-353-codex-daemon-does-not-reopen-351-bc-artifacts-accepted-with-two-named-gaps.md) — the follow-up check confirming the design still holds, and naming what's still unverified.
- [`org/.codex/agents/zeo-master.toml`](../../org/.codex/agents/zeo-master.toml) and its `zeo-sparring`/`zeo-stream` siblings — the actual instruction files Codex loads when you ask it to "act as" one of these.
