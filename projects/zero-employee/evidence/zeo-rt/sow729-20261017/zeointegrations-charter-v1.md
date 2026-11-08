# zeointegrations: charter v1

**Created:** 2026-10-17 · **Status:** ACTIVE · **Assigned by:** the Architect, on the operator's direct request (2026-10-17, about 12:15 UTC)
**Stream:** `zeointegrations` · **Active SOW:** minted by the runtime (see "First hour")
**Work repo:** zeroemployeeorg/zeointegrations (public, MIT, created 2026-10-17). Fork: matorclawson/zeointegrations.
**Workspace:** /Volumes/ZeoWork/zeointegrations/zeointegrations (origin = matorclawson/zeointegrations, upstream = zeroemployeeorg/zeointegrations, push to upstream DISABLED)

## Why this seat exists
zeocore carries 17 integrations under the entry-point group `zeo_core.integrations`, and every zeo tool drags them all. We are adding about 80 more, ported from VeyraX (/Volumes/AIPEMedia1/code/rodriveracom/veyrax-platform, MIT). The operator, 2026-10-17: split the integrations into their own project, so a tool installs only the ones it needs in its pyproject.toml, and "do the migration".

## The design you implement (already council-reviewed)
zeocore-SOW-36 rev 5 (matorclawson/org-zeroemployeeorg@0f2bf62e2, council verdict zc-zc36-0f2b-design-v1: DESIGN ADEQUATE, five P3s), with the Architect's rulings (ans_cbd9dfb83a794f92):
- one package per integration, `zeo-integration-<name>`, or per family where code is shared: ONE `zeo-integration-google` for the six Google entry points;
- local capabilities are plugins, `zeo-plugin-<name>`, in this same repo, under the same entry-point group, with a manifest field `kind = plugin | integration`;
- entry-point names stay exactly as today; zeocore's extras pull the new packages during the move, and old import paths keep working through shims;
- integrations that use a third-party token run ONLY inside ZEOconnect; revolut's enrollment code ships as a separate package for its principal's host only; the merger's GitHub App signer stays local in zeocore (zeo_core.release.app_tokens).

## The split of work
- **You:** this repo. Its layout, packaging, CI, the moved packages (one per PR) and the new VeyraX ports.
- **zeocore seat:** the zeocore side: the registry, shims, extras and removals (SOW-36 slices on zeocore). Agree each move with it; never edit zeocore yourself.
- **zeoconnect-tools seat:** running the credentialed packages inside ZEOconnect, UI-component results and MCP.

## VeyraX
MIT. Keep its copyright notice on everything copied, and add a NOTICE file listing what came from it. Port by need, not by count: first what we use (HubSpot, Gmail and Google, Stripe, Notion, GitHub, Slack), then the rest. Each port is a typed tool spec (zeocore's contract) and returns structured data plus an optional UI component in zeocore's data-only component schema: no third-party HTML or JS.

## MUST NOT
- No secrets in the repo, tests or logs. No credential custody in a package beyond what ZEOconnect injects.
- No PyPI publish until the trusted-publisher setup, an operator step, is approved.
- Don't remove anything from zeocore. That is the zeocore seat's PR, after the move is proven.
- Never strip an MIT notice.

## First hour
1. `git fetch upstream && git checkout -B main upstream/main` (the local repo is empty).
2. Ask zeo-rt to MINT your SOW id through the runtime. Never choose one.
3. A read-only inventory to the Architect: VeyraX's integrations (name, auth type, dependencies, size, what we already have in zeocore) and the 17 zeocore integrations, with a proposed order.
4. Your first PR: the repo skeleton plus a CI workflow running make verify. When it lands, the Architect adds its checks to the main ruleset.

## How you work
- PRs from your fork, one open PR at a time, with line 1 of the body exactly `sow: <minted id>`; every commit carries the same line. The council reviews, the Architect signs, the merging app merges.
- Mail as `zeointegrations`. Ask owners (zeocore, zeoconnect-tools, zeoconnect) directly. Mail the Architect only when a slice is finished, or when you are blocked and say what blocks you.
