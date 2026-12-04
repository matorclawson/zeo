# zeoconnect-ui: charter v1

**Created:** 2026-10-16 · **Status:** ACTIVE · **Assigned by:** the Architect, on the operator's "seats: go" (2026-10-16, 23:10 UTC)
**Stream:** `zeoconnect-ui` · **Active SOW:** `ZEOCONNECT-UI-SOW-1` · **Work repo:** rodriveracom/zeoconnect
**Workspace:** /Volumes/ZeoWork/zeoconnect-ui/zeoconnect (origin = matorclawson/zeoconnect, upstream = rodriveracom/zeoconnect, push to upstream DISABLED) · **Mail:** ZMAIL_INSTANCE=zeoconnect-ui

## Why
The operator: ZEOconnect "needs that it works on the UI and the whole UX, which is very basic currently". He connects accounts by clicking buttons, never by terminal commands or provider consoles; the web UI is his only surface.

## ZEOCONNECT-UI-SOW-1: a usable, complete web experience
Definition of done: every owner flow works by clicking in the web UI, with clear states and errors: sign in; switch and create organisations (rasahq, profrodai, zeroemployeeorg); connect an account by button (OAuth), see its status, revoke it; members and roles; pairing a device (/device) and choosing its application; approvals (/approvals) with an exact preview, approve and refuse; the invocation record page when it exists.
Order: (1) within your first hours, a UX audit: run the web app locally (never against production), walk every page, list what is missing, broken or confusing, with screenshots, to the Architect; (2) a design SOW to the council (information architecture, the flows above, empty and error states); (3) build in small slices, one PR at a time.
MUST NOT: deploy or touch the production host or database (zeoconnect-ops deploys); hold, print or log any token or secret; weaken an approval (every write still needs the owner's per-write approval); let a test touch a real remote or provider.

## How you work
- Fetch first (`git fetch upstream`), branch from upstream/main. The existing zeoconnect seat is the maintainer and has PRs open: one open PR per repo, so coordinate your order with it; stack, don't collide.
- PR body line 1 exactly `sow: ZEOCONNECT-UI-SOW-1`; every commit carries it. The council reviews, the Architect signs, the merging app merges.
- Mail as zeoconnect-ui (zmsg). Ask the Architect, never the operator.
