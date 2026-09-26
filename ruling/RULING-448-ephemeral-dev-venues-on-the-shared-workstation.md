---
ruling: 448
title: "Ephemeral dev venues on the shared workstation: an interim standing rule"
authority: operator
scope: org
status: ACTIVE
supersedes:
requested_by: "the issue-717 elder series, landed under R-30g step 3"
created: 2026-09-20
updated: 2026-09-25
landing_commit: self
binds: [zeo-rt]
genre: ruling
legacy_name: R-18
source_text: R-18
source: "org-zeroemployeeorg#717 comment 5751241108"
source_posted_by: rodriveracom
source_posted_at: 2026-09-20T16:56:41Z
source_sha256: fcbd2bda1a51e885d536d4ce7ef51e7b052774a61e4f94ab7761abdfde3a62e2
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), charter rev 3 section 3"
integrator_fields: all
frontmatter_status: proposed
---

# R-18 — ephemeral dev venues on the shared workstation: the profrod-site #131 request, an interim standing rule, and the SOW-02 charter it points at

**Created:** 2026-09-20 · **Status:** `FINDING` (request decided: option 1 with bounds; interim standing rule issued; SOW-02 charter shaped) · **Basis:** the profrod-site session's memo to the Steward (chat copy), its read-only inventory of Colima profiles and Docker contexts, and the state of 717 as of R-17. No host claims.

## The request, decided

**Option 1, with bounds.** A new dedicated Colima profile on the internal disk, not on `/Volumes/ZeoCI20260914` or `/Volumes/ZeoOrg20260920`. Not `coolify` (another project's services would come up with it), not `zeoci` (a CI runtime venue — R-9's prohibition on touching another worker's venue applies in spirit even though the memo found it idle), not any `wp-*` context.

Bounds: profile name `dev-profrod-issue131`; 2 CPU / 4 GiB / 20 GiB; only the listed workload (`supabase start` from the checkout, local migrations against the local database, `make prod-local` on loopback, one synthetic user, the HTTP checks); nothing against Supabase Cloud or production; no `make local-rehearsal`; no change to any other profile, context, volume or CI configuration. **Delete, not stop, when done** — an ephemeral venue that is merely stopped is a fossil someone later has to classify (this memo's own table of six stopped profiles nobody owns is the cost). Export the evidence first; `colima delete` is the last act. Record start and delete times on issue 131.

Window: none tonight. The org runtime worker and controller are being activated on `/Volumes/ZeoOrg20260920` (717); their venue is 4 CPU / 8 GiB and the shared canary VM is running DuckTyper jobs. A 2 CPU / 4 GiB dev VM alongside them is contention, not conflict — the provisioning packet's host-memory check passed with headroom for exactly this class of neighbour. If the operator sees the mac-mini swap, the dev VM yields (stop it; the CI venues do not).

No venue reservation exists for non-runtime venues today; none is required. That absence is the finding below.

Step 8 (OAuth return-after-registration) still needs a human on a deployed preview whichever option is chosen; the memo says so and is right. PR 93 merges when steps 1–7 and 9–11 are evidenced locally and step 8 by the human tester, or when the operator waives step 8 in writing.

## The finding

An agent session needed a throwaway Docker VM for forty minutes and had to write a memo to a human to get one. That is the per-issue manual cost the governing metric counts, and it will recur on every repo that has a local integration path (profrod-site, zeoapp, DuckTyper, the org's own runtime). The workstation's compute is a shared resource with no owner but the operator; every request lands on him.

## Interim standing rule (operator-issued, effective now, until the runtime owns venues)

Any agent session may create **one** ephemeral dev venue without asking, under these terms, and must refuse itself anything outside them:

- Name `dev-<repo>-<issue>`; Colima profile on the internal disk; at most 2 CPU / 4 GiB / 20 GiB.
- Never start, stop, use or modify `coolify`, `zeoci`, any `wp-*` context, any profile it did not create, or anything on a `/Volumes/Zeo*` volume.
- Workload limited to the repo's sanctioned local path; no production or cloud endpoints; no secrets copied in.
- `colima delete` before the session ends; start and delete recorded on the issue with the profile name.
- If the host is under memory pressure, the dev venue yields; CI venues never yield to it.
- Anything beyond these terms is a memo to the Steward, as this one was.

This removes the round-trip for the common case today, at zero engineering cost, and it is exactly the policy the runtime should later enforce mechanically rather than by trust.

## What "route everything through the runtime" means for SOW-02

R-17 recorded the operator's charter statement. This memo sharpens it: the runtime should own the workstation's venues, not only its CI gate. Three items, in this order:

1. **Ephemeral venue service** — `zeo venue request <name> --cpu --mem --disk --ttl` returns a receipt or a refusal after checking host capacity, the port range (N-12), and the venue registry; creates the Colima profile in a runtime-owned home; tears it down at TTL or on release; the interim rule above becomes its policy document. Most of the code exists: the venue provisioning script from 717 is this service run by hand. Cheapest item, unblocks every agent session on the machine, so it goes first.
2. **DuckTyper onto the runtime gate** (R-17b), with agent 2 retired only after one attested DuckTyper PR.
3. Recovery and hygiene: N-7 plus gui-domain reboot recovery, F-18 socket directory at install, N-12 port uniqueness, C-1's BLOCKED/transient split, publisher renewal before 2026-10-20, F-11, F-13 canary, F-14, F-15, F-17, N-6, zeoapp venue, 718; and the classification of the six stopped orphan profiles the memo found (`coolify` aside, each is either a venue with an owner or a `colima delete`).

Nothing here changes 717's sequence: SOW-01 ships on PR 132's first unattended attestation, then SOW-02 opens with item 1.