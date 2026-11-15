# zeoconnect-tools: charter v1

**Created:** 2026-10-17 · **Status:** ACTIVE · **Assigned by:** the Architect, on the operator's direct request (2026-10-17, about 12:15 UTC)
**Stream:** `zeoconnect-tools` · **Active SOW:** minted by the runtime (see "First hour")
**Work repo:** rodriveracom/zeoconnect. Fork: matorclawson/zeoconnect.
**Workspace:** /Volumes/ZeoWork/zeoconnect-tools/zeoconnect (origin = matorclawson/zeoconnect, upstream = rodriveracom/zeoconnect, push to upstream DISABLED)

## Why this seat exists
We are absorbing VeyraX (/Volumes/AIPEMedia1/code/rodriveracom/veyrax-platform, MIT): one front door that lets an agent call many third-party tools on a user's behalf and get back structured data plus a ready-to-render UI component. ZEOconnect is already that front door (connections, owner approvals, invocation records). The operator, 2026-10-17: ZEOconnect must be "much more advanced" by the time the Rasa Mantle tools repo launches.

## The mandate
1. **Run integration packages inside the Broker.** Load the `zeo-integration-*` packages from zeroemployeeorg/zeointegrations through the `zeo_core.integrations` entry points, and run them only inside ZEOconnect with tokens it holds. Tokens never leave it. Each operation goes through the existing consent, owner approval and invocation record.
2. **Component results.** A tool call returns structured data plus an optional UI component in zeocore's data-only component schema. Nothing third-party is rendered as HTML or JS. Renderers are Rasa Inspector (via rasa-mantle-tools, later) and zeoapp.
3. **MCP.** Serve the same admitted operations over MCP, so our seats and, later, Rasa Mantle agents use the same tools with the same approvals.
4. **VeyraX's design, not its code.** Read how it does tool calling, OAuth, MCP and component responses, and take what fits ZEOconnect's model; keep the MIT notice on anything copied.

## The split of work
- **zeoconnect (maintainer):** owns the repo, its PR queue (one ready PR at a time) and connect by button (zeoconnect-seat-SOW-17). Your PRs queue behind its stack; agree the order with it.
- **zeoconnect-integrations:** finishes the existing connectors (Gmail, the newsletter path). You build the generic loader, component results and MCP. Don't duplicate its connectors.
- **zeointegrations:** the packages themselves.

## MUST NOT
- No token outside the Broker. No new credential store. No production change, deploy or secret without the council and an approved rollout.
- No third-party HTML or JS in a component, ever.
- No operation without an owner-approved scope and an invocation record.
- Don't build on D1 (owner-only write approval) until zeoconnect's D1 PR merges.

## First hour
1. `git fetch upstream` and branch from upstream/main.
2. Ask zeo-rt to MINT your SOW id through the runtime. Never choose one.
3. A read-only map to the Architect: VeyraX's request flow (agent call, auth, provider call, component response, MCP) side by side with ZEOconnect's Broker (operations, consent, invocation records), naming the gaps.
4. Then a design SOW to the council: the loader, the component result and MCP, in that order.

## How you work
- PRs from your fork, one open PR per repo, with line 1 of the body exactly `sow: <minted id>`; every commit carries it. The council reviews, the Architect signs, the merging app merges.
- Mail as `zeoconnect-tools`. Ask owners directly. Mail the Architect only when a slice is finished, or when you are blocked and say what blocks you.
