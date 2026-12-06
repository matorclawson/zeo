<!-- Documentation revision: 2026-09-11-GO-1 · Doctrine: CLAUDE.md Rev 18
     Last-reviewed: 2026-09-11 · Replaces package installation and host-test guidance
     with the Go artifact workflow and isolated qualification boundary. -->

# Getting started with zero-employee

This guide assumes you can run commands in a terminal and use Git.
You do not need to understand the whole ZEO system before using it.

Goal: install `zeo`, create a tiny practice corpus, capture one idea, and see
what `zeo` tells you.

## 1. Select a qualified Go installation

The runtime uses Go binaries; no interpreter or source checkout is required to
run them. The native application remains Swift. Git is needed for corpus work;
other integrations may additionally require tmux or an agent executable.

**Production release qualification is pending.** The **Versioned Go artifacts**
workflow creates build artifacts for review and receiving-worker qualification.
It does not publish a public installer. Obtain an approved artifact bundle and
its expected source commit and checksum through the release process described in
[Releasing](releasing.md). A checksum supplied alongside a download proves
consistency; approval must also bind that checksum to the intended source and
qualification evidence.

The following layout applies to a supplied, qualified **Linux amd64** bundle.
Use the actual absolute bundle path supplied by the release process. The bundle
contains all platform archives and `SHA256SUMS`:

```bash
ZEO_BUNDLE=/absolute/path/to/qualified-go-runtime-bundle
cd "$ZEO_BUNDLE"
sha256sum --check SHA256SUMS
cat SOURCE_COMMIT VERSION_TAG
```

Compare those values with the approved release identity before continuing. Use
an empty version directory, preserve the entire archive, and put it on PATH:

```bash
ZEO_VERSION="$(cat VERSION_TAG)"
ZEO_VERSION="${ZEO_VERSION#v}"
ZEO_INSTALL="$HOME/.local/share/zeo/releases/$ZEO_VERSION/linux-amd64"
test ! -e "$ZEO_INSTALL"
mkdir -p "$ZEO_INSTALL"
tar -xzf "zeo_${ZEO_VERSION}_linux_amd64.tar.gz" -C "$ZEO_INSTALL"
export PATH="$ZEO_INSTALL:$PATH"
zeo --version --json
zeo --help
```

Confirm that `source.runtime_release_sha` matches the approved commit,
`source.build_identity_available` is true, and `source.build_identity_modified`
is false. This installs the primary command, its `sow-lint` alias, and the
matching bootstrap, cutover, repository-check, app-support, and Linux CI helpers.
The helpers retain their own admission checks; their presence grants no authority.

For Linux arm64, a matching archive is built, but the current hosted receiving
job only exercises amd64. Require separate arm64 receiving evidence before
installing that platform. On macOS, use the separately qualified, signed and
notarized installer described in [Releasing](releasing.md); the raw Darwin build
archive does not establish Gatekeeper or installation acceptance.

Keep the prior version until the new one has been qualified. Changing PATH for
an interactive command does not upgrade a running service: governed service
replacement uses the bootstrap/cutover process and its exact artifact approvals.

## 2. Create a practice corpus

A **corpus** is just a git repository where ZEO stores work records. Start with a
throwaway directory:

```bash
mkdir -p /tmp/zeo-demo
cd /tmp/zeo-demo
git init
git branch -m main
zeo init
git add .gitignore CLAUDE.md claude-md governance intake
git commit -m "initialize zeo corpus"
```

`zeo init` creates the minimum structure:

```text
claude-md/CLAUDE.md
governance/GOVERNANCE.md
intake/
projects/
ruling/
```

Those files are normal files. You can open them in any editor.

The first commit matters. Commands such as `zeo intake mission` include the
current git `HEAD` as `repo_head`; without an initial commit, git has no `HEAD`
yet and the mission cannot point at a real starting revision.

## 3. Run orientation

```bash
zeo
```

This is the human dashboard. It answers:

- Where am I?
- Did `zeo` find a corpus?
- What should I run next?

For agents or scripts, use JSON:

```bash
zeo orient --json
```

## 4. Capture your first idea

Use `intake` when you know the problem but not the exact implementation.

```bash
zeo intake "add a health-check endpoint to the demo service"
```

This writes a Markdown file under `intake/`. Open it:

```bash
ls intake
```

The file has sections like:

```text
WHAT:
WHY:
DONE WHEN:
NOT THIS:
CONTEXT:
```

Fill them in using plain English. The important field is `NOT THIS`: it tells a
future human or agent what not to expand into.

## 5. Ask what needs attention

```bash
zeo triage
```

This prints the operator worklist. In a tiny demo corpus it will be mostly empty.
In a real corpus it shows open questions, blocked streams, handoffs, and resting
work.

Useful nearby commands:

```bash
zeo work
zeo next
zeo board
```

- `zeo work` lists work that can be continued.
- `zeo next` gives one next action.
- `zeo board` regenerates a local `STATE.md` view.

`STATE.md` is ignored by git because it is derived from the corpus.

## 6. Turn the idea into real work

An intake is not yet a work plan. To convert it into a SOW, first ask for the
investigation checklist:

```bash
zeo intake mission intake/YOUR-INTAKE-FILE.md
```

Then investigate the real codebase and save a grounded proposal:

```bash
zeo intake propose intake/YOUR-INTAKE-FILE.md --spec proposal.json
```

After the proposal exists, promote it:

```bash
zeo intake promote intake/YOUR-INTAKE-FILE.md
```

The proposal is JSON because `zeo` checks that claims cite real files. For the
full worked flow, including the exact JSON shape, follow [the tutorial](tutorial.md).

## 7. Install hooks when you are ready

In a real corpus, install hooks after you understand the basic flow:

```bash
zeo hooks install
```

The generated hooks help protect corpus files and validate changed governance.
Review the installed hook behavior for the target repository. For this runtime
repository, tracked hooks perform static index checks and refuse direct pushes.
Candidate tests run in an approved isolated worker; the trusted publisher checks
the signed receipt for the exact committed SHA. CI also validates changed
SOW/ruling files through the Go command.

## 8. Add optional agent or IDE bridges

By default, `zeo init` is intentionally clean. It does not install every AI-tool
integration.

You can add bridges explicitly:

```bash
zeo bridges --codex
zeo bridges --claude
zeo bridges --cursor
zeo bridges --gemini
zeo bridges --all
```

For Codex-specific Master/Sparring setup, read [Codex swap guide](codex-swap.md).

## Cheat sheet

| Command | Meaning |
| --- | --- |
| `zeo` | Show orientation dashboard. |
| `zeo init` | Create a corpus in this repo. |
| `zeo intake "..."` | Capture a raw idea. |
| `zeo intake mission FILE` | Print the investigation checklist for one intake. |
| `zeo intake propose FILE --spec proposal.json` | Save grounded implementation evidence. |
| `zeo intake promote FILE` | Convert a proposed intake into a SOW. |
| `zeo triage` | Show what needs attention. |
| `zeo work` | Show work that can continue. |
| `zeo next` | Pick one next action. |
| `zeo doctor FILE` | Explain what is wrong with a ZEO file. |
| `zeo help --all` | Full command reference. |

## Troubleshooting

### `zeo` says it cannot find a corpus

Run it inside a directory initialized with:

```bash
zeo init
```

Or point it at a corpus explicitly:

```bash
ZEO_SOWS_ROOT=/path/to/corpus zeo triage
```

### `zeo --version` is old after upgrading

Run:

```bash
command -v zeo
zeo --version --json
```

Your shell may be finding a different version directory first. Select the
qualified installation on PATH and check its source SHA. For a managed service,
inspect the installed service identity and follow the governed cutover process.

### I do not know whether to use intake or SOW

Use intake first.

- Intake = “I have an idea or problem.”
- SOW = “I know the scoped work and how done will be checked.”

### I do not know what a word means

Read [Mental model and glossary](mental-model.md).
