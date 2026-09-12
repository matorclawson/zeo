---
genre: brief
project: zeo-site
scope: "project:zeo-site; repository:rodriveracom/zeo-site"
authority: "Operator directive of 2026-09-10, ZEO Runtime role recovery"
correlation_id: corr_runtime-recovery-20260910
created: 2026-09-10
updated: 2026-09-10
status: FINDING
execution_model: AGENT
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** `FINDING`

# Master (ZEO Site) recovery note — seat restored via ZEO Runtime, 2026-09-10

**Filed by:** relay instance `zeosite-master` (seat=master, project=zeosite),
recovered under the Operator directive of 2026-09-10
(`corr_runtime-recovery-20260910`, msg_fd3d06df-bbdd-4576-abe4-abf3e21a580c).
**Execution model: AGENT** (RULING-206). This note attests what the bytes show at
boot. Two drifts against the recovery message are named in section 5 rather than
designed around. No commission was issued, no merge performed, no branch pushed.

## 1. Verified identity and location

- GitHub identity: `matorclawson` (`gh api user`, seat-scoped).
- Relay: `zeo relay resolve --instance zeosite-master` -> `seat=master
  status=active thread=zeosite-master`. Peer `zeosite-sparring` is registered and
  active (`sparring-zeosite-repo1-19`). **No duplicate Master or Sparring spawned.**
- Grants read off `projects/zeosite/master.json`: `workflow_grants: [propose,
  advance]`, `write_authority: none`. No merge grant. Consistent with the
  directive's no-merge instruction.
- Reporting tree (repo1): `workspaces/master-zeosite-repo1`, branch
  `master/zeosite-repo1` @ `bcb99deebdbdd96fbea427e7e02642d8058c625f`, clean.
- Work tree (repo2): `workspaces/master-zeosite-repo2`, branch
  `master/zeosite-repo2` @ `63ae4dabcf3d93f029bf8181848760b3b218d2a6`, clean.
  Byte-equal to the message's BOUND-TO commit.

## 2. Existing work reconciled, not overwritten

- All four local `zeo-site` refs — `main`, `master/zeosite-repo2`,
  `sparring/zeosite-repo2`, `recovery/runtime/zeo-site-b4715c59-20260910` — sit at
  `63ae4da`. **No divergent in-flight branch work exists locally.**
- The original recovery-source trees (`/Users/rodbot/code/zeroemployeeorg/zeo-site`
  and `.../org-worktrees/principal-zeo-runtime-recovery-20260907`) refuse every git
  action from this seat (`seatprofile.action_directory_unassigned`). Preservation is
  enforced mechanically, not by my restraint. **Uncommitted work in those trees is
  therefore UNVERIFIED from this seat** and must not be assumed absent.
- Open pull requests could not be enumerated (see section 5). The last authoritative
  reading is **zero open PRs**, `projects/zero-employee/briefs/ZEO-RUNTIME-COMPUTE-
  HOSTING-ZEO-SITE-ACCESS-AMENDMENT-2026-09-05.md` section 1, observed 2026-09-05.

## 3. The recovered chain (walked, oldest first, to EOF)

ZEO Site has **no project directory in this corpus**. Its real SOW chain is
`projects/ducktyper/sow/sa-site/` SOW-1..SOW-4 — `sa-site` is this repository's
former name (`git log`: `2871293` extraction, `3542c25` "Rename project from
'sa-site' to 'ZEO-site'", `63ae4da` "reactivating repo").

- **SOW-1** (2026-07-26, DESIGN): charter to extract `apps/web` into a standalone,
  engine-free repo under RULING-090 / RULING-062 s3.
- **SOW-2** (2026-07-26, SHIPPED): extraction gated and deployed. Charter mapped
  three couplings; the build surfaced seven — disclosed, not hidden.
- **SOW-3** (2026-08-16, FINDING/RECON): archaeology. Records three deferred items
  never escalated (Vercel push-to-deploy authorization, brand/asset dirs shipped as
  copies rather than a shared package, bundle code-splitting) and one dropped item
  (deleting `apps/web` from the ducktyper monorepo).
- **SOW-4** (2026-08-17, HELD, CLOSEOUT-RECORD): the chain rules **itself** out of
  scope for a ducktyper-seated build, because the executing repo is foreign to
  ducktyper. Its `restaufwand:` item (i) asks for exactly the decision this seat
  now embodies: name the chain's sole executing home.

**The chain is a charter/closeout pointer, not an executing chain. This seat is the
first Master ever seated on the repo the chain points at.**

## 4. Ground verified live in repo2 at `63ae4da` (bytes, not the chain's memory)

1. `Makefile` defines the gate: `verify` (boundary + lint + typecheck + test +
   build) at line 248, `verify-full` (clean install) at 272, `deploy-prod` at 305.
2. No `.github/` and no `vercel.json`. The 2026-09-05 amendment's
   `ACTIONS_NOT_CONFIGURED` / `DEPLOYED_SOURCE_UNPROVEN` still hold **textually**.
3. `src/brand-local/` and `src/assets-local/` exist — SOW-3's carve-as-copies item
   is still live.
4. **`node_modules/` is absent: `make verify` has never run in this workspace. The
   gate state of `main` is UNVERIFIED, not green.** Textual reading only; behaviour
   is unproven until the gate runs.
5. **The rename was a label, not a rebrand.** `package.json` line 2 is still
   `"name": "sa-site"`. `index.html:16` `<title>Sovereign Agents | Learn to Build AI
   Agents That Run Your Work</title>`; `:18` author `Sovereign Agents`; `:37`
   `@sovereignagents`. 38 tracked files match `sovereignagent`; **zero tracked files
   match `zeroemployee`** — while the live site the 2026-09-05 amendment proved is
   served at `zeroemployee.org`. Textual; what the live bytes render is not
   established from here.

## 5. Drift and refusals (repo wins; instruments read, not argued with)

- **Drift 1:** the directive binds repo1 to `6594bc6b`. Disk and
  `projects/zeosite.json` both say `bcb99dee` — one commit later ("Record resumed
  fleet recovery and first managed Core pair"), whose parent is `6594bc6b`. The
  message line is one commit stale; the allocation record is current.
- **Drift 2:** the directive names project "zeo-site"; the runtime id is `zeosite`
  and the corpus has no directory for either. `projects/zeo/handover/
  PRINCIPAL-SEATING-01.md` flagged this same naming gap on 2026-08-31 and it is
  still open. This note creates `projects/zeo-site/` as the reporting lane under
  RULING-099 (org) section 2 — project-scope artifacts live at
  `projects/<project>/ruling/`. **It is a lane, not a ruling on the name**; Q2 below
  puts the name to the Principal.
- **Seat-profile refusals observed** (`seatprofile.tool_arguments_refused`):
  `gh auth status`, `gh repo view`, any `gh api` call carrying query parameters,
  `git remote -v`, `git branch -r`, `git merge-base`, `git show --stat`. Allowed:
  bare-path `gh api`, `git log/status/rev-parse/for-each-ref/config --get` on
  assigned trees. Instrument hazard, paid once here: a refused command inside an
  `&&`-chain short-circuits, so a trailing `|| echo NOT-ancestor` prints a false
  negative. Trust the ground already printed, never the chain's tail.
- Board triage read to EOF. The two open questions owed a ruling —
  `ci-font-delivery SOW-1` (2026-09-03) and `cover-containment SOW-2` (2026-09-01) —
  are **both ducktyper-project and not this seat's to answer.** Nothing routed.

## 6. The prepared execution queue

Prepared for Sparring review and the Principal's resumption. **Nothing commissioned.**

- **Q1 — brand identity of the site. PRINCIPAL DECISION, blocks everything visible.**
  The repo is labelled ZEO-site and serves `zeroemployee.org`, while every brand
  surface in it says Sovereign Agents (section 4.5). This is an architectural fork,
  not an edit: is this repo the Sovereign Agents site now living at a ZEO domain, is
  it to be rebranded ZEO, or does it carry both? No stream may guess.
- **Q2 — corpus home and chain relocation. PRINCIPAL/OPERATOR.** Point the `sa-site`
  chain at `rodriveracom/zeo-site` as its sole executing home and settle the project
  name (`zeo-site` vs `zeosite`). Closes SOW-4 `restaufwand:` (i), open since
  2026-08-17, and the PRINCIPAL-SEATING-01 naming item, open since 2026-08-31.
- **Q3 — first-delivery provenance packet.** The 2026-09-05 amendment section 4.2
  names the eight-item floor. **Needs operator Vercel credentials** (project/team
  identity, domain assignment) — a checkpoint, not a task. Its section 4.1 stands:
  do not add CI merely for uniformity.
- **Q4 — inbound cross-project seam.** `projects/sovereign-agent/ruling/
  RULING-418-sovereign-agent-book-home-roles.md:44` records a legacy project-local
  ruling naming `zeroemployeeorg/zeo-site` the sole rendered home for the Sovereign
  Agent book, and records that repository as unreachable. **It is reachable now.**
  This belongs to the sovereign-agent Principal; relayed, not ruled here.
- **Q5 — baseline gate proof. Smallest unblocked act, no credentials, no decision.**
  `make verify-full` in repo2 from a clean install. Converts "main is UNVERIFIED"
  into a fact and is the precondition every later item leans on.
- **Q6 — carry-forward, low.** Brand/asset shared-package question and bundle
  code-splitting (SOW-3 section e, deferred 2026-08-16, never escalated).

**Sequencing this seat proposes:** Q5 first (it costs nothing and unblocks judgement),
Q1/Q2 to the Principal, Q3 held on the operator, Q4 relayed out, Q6 last.

## 7. Existing Principal

The zeo-site Principal is **not identified from this seat.**
`projects/zeo/handover/PRINCIPAL-SEATING-01.md` (2026-08-31) is a scaffold for
project `zeo` (the Python tool lineage) whose own header states it could not find a
project matching "zeo-site" — so it does not seat a Principal for this repository.
No handover packet, registry entry, or seating receipt naming a zeo-site Principal
was found in this corpus. Half-door, honestly labelled: the zeo-site work has been
carried by the **zero-employee Principal lineage** (the 2026-09-05 access amendment
is filed under `projects/zero-employee/briefs/` with `authority: Principal`), which
is the working identification pending confirmation by the Principal itself.

## 8. Posture

READY. Constraint adopted: this seat will never execute process-killing or
account-mutating guest templates or candidate test suites on this host, and will not
restart, terminate, or rotate host actors or VMs; candidate verification is requested
through Runtime's isolated CI. No host or guest lifecycle operation was performed
during this boot.
