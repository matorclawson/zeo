# PRINCIPAL GRANT PROFILE — 2026-09-10 (Rev 2)

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** ACTIVE

> Supersedes `PRINCIPAL-GRANT-PROFILE-2026-09-10.md` (Rev 1, already consumed
> by Principal — corrections land as this new file, not an in-place edit,
> per CLAUDE.md §5). Rev 1's own bytes are unedited at its path and now carry
> a `SUPERSEDED-BY` stub. Corrections below are Principal's own review
> (`msg_d374e904`), each one a claim Rev 1 made that outran its evidence.

## What changed from Rev 1, and why

1. **Removed entirely: the suggestion that a different provider or Principal
   perform the refused TCC query.** Rev 1's §3 said the classifier refusal
   "closes with... a party whose classifier permits it — e.g., Principal's
   own read-only probe." **That is the standing prohibited bypass** —
   routing a refused action to another provider or seat converts a refusal
   into a detour, and a refusal stops meaning anything the moment a detour
   exists. The correct move when an action is refused is to read what is
   already held, or escalate — never to find another hand to do it with.
   This revision does neither of Rev 1's things: it does not retry the
   query, and it does not suggest someone else run it.
2. **No fresh TCC query is needed — the receipt already exists, and Master
   supplied it inline** so a branch or file-access limit never leads this
   packet to reopen the denied query. Full path:
   `projects/zero-employee/recon/runtime-macos-consent-20260910-v2/grant-events.json`
   (Principal report branch, SOW-47; also independently corroborated this
   session via the untracked peer file
   `runtime-master-delivery-SOW-04-old-reader-impossibility-proof-and.md` §4,
   already present read-only in this shared worktree). The event itself,
   quoted:

   > `Update Access Record: kTCCServiceSystemPolicyAllFiles for
   > /Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-35b7d99
   > to Allowed (System Set) (v1) at 1789007114 (2026-09-10 02:25:14 +0000)`
   > `CodeReq: cdhash H"47dd89aee11ee283fba9cd6f2f1ae3dc06775e57"`
   > `Indirect: Unused`

   **The precise, three-part state this packet carries, per Master's own
   refinement of the correction below (do not over-correct into "cdhash
   binding is unproven" — this actual event's VALUE proves it, even though a
   bare `csreq`-column-exists observation would not have):**
   - **ESTABLISHED:** the grant carries the cdhash code requirement
     `47dd89aee11ee283fba9cd6f2f1ae3dc06775e57`.
   - **ESTABLISHED:** the before-grant signature identifies `a.out`,
     ad-hoc/linker-signed, `TeamIdentifier` not set.
   - **NOT ESTABLISHED:** any behaviorally proven successor inheritance —
     a cdhash-bound grant does not survive a rebuild, so a rebuilt binary's
     new cdhash starts from zero, and nothing here shows a successor process
     inheriting this grant.
3. **Precision correction: a row count does not identify a grant.** Rev 1
   read `select count(*) from access` on `TCC.db`, got 98, and treated that
   as evidence "a live, working TCC-gated capability" exists for *this
   chain*. **A population is not an attribution.** The 98 rows say nothing
   about which of them (if any) is load-bearing for anything this profile
   cares about, and Rev 1 should not have implied otherwise. Struck.
4. **Precision correction, refined: a bare `csreq` COLUMN is not cdhash
   proof, but the actual grant-event VALUE is.** Rev 1's §3 framed "does the
   `csreq` column exist" as the test for cdhash-binding — a column's mere
   presence does not establish which binding shape it expresses (a specific
   cdhash, a Team ID, an identifier match, or a combination). This does NOT
   mean cdhash-binding is unproven here: item 2 above quotes the actual
   grant-event value (`CodeReq: cdhash H"47dd89..."`), which is a positive,
   read observation of the exact binding, not an inference from a schema's
   shape. Both halves matter and neither replaces the other.
5. **Precision correction: seat launch identity is evidence, not a complete
   authority grant.** Rev 1's §2 (GH_CONFIG_DIR, SSH config, ZDOTDIR,
   `ZEO_TMUX_ACCOUNT=profrod-principal`) is real and independently verified —
   **retained below, unchanged** — but it answers "which identity launched
   this process," not "what that identity is permitted to decide." The two
   are different facts and Rev 1's framing risked collapsing them.
6. **Precision correction: two separate tmux fleets, not one.** Rev 1 read
   16 tmux sessions on the DEFAULT root tmux socket
   (`/private/tmp/tmux-501/default`) and treated that count as loose
   corroboration of "this fleet's Claude panes" / managed-runtime
   provisioning. **These are separate fleets.** The default root session is
   not the operating-runtime's own managed tmux socket, and the actual
   managed-runtime actor-endpoint list (checked independently of this
   profile) was **empty** — neither fleet is evidence about the other, and
   Rev 1's juxtaposition of the two was exactly the kind of conflation this
   correction exists to stop. **Struck**, not softened.

## What is RETAINED unchanged from Rev 1 (independently verified, still true)

- Process/session identity: PIDs 9746/13674/24803/52622 exactly as relayed
  and independently confirmed via `ps`; tmux pane `%58` on the named socket,
  cross-checked against the process's own `$TMUX`/`$TMUX_PANE` env.
- `ZEO_INSTANCE_ID` genuinely unset on the live Codex process (`ps eww`, full
  env enumerated, key absent) — an independent confirmation of the relayed
  claim, not a repetition of it.
- No app-server control socket (directory exists, only a zero-byte lock
  file).
- Invocation flags `--yolo -c allow_login_shell=false --disable
  shell_snapshot` on the live binding.
- The seat-identity mechanism (§2 of Rev 1): `GH_CONFIG_DIR=/Users/rodbot/.config/gh-principal`,
  `GIT_SSH_COMMAND=.../ssh-principal.conf`, `ZDOTDIR=.../resets/restore-vy4g8hjq/zsh`,
  `ZEO_TMUX_SEAT=principal`, `ZEO_TMUX_ACCOUNT=profrod-principal` — all
  confirmed durable (dated 2026-09-07, predates this session), all
  SEAT-DURABLE (survive a rebuild, unlike the cdhash-bound TCC grant in item
  2 above). **Reframed per correction 5:** this is identity evidence — WHO
  launched this binding and WHICH external accounts it authenticates as — it
  is not itself a statement of decision authority, which is governed
  separately (relay `write_authority`, once "principal" is a registered
  SeatKind — see the companion relay-provisioning design).
- **RETAIN as established, precisely stated:** the accepted runtime identity
  is ad-hoc with no TeamID, and **no stable successor inheritance is
  proven** — a rebuilt binary gets a new cdhash and therefore a fresh
  consent prompt; nothing about today's grant transfers to a successor
  process by default.

## On the successor's authority (new section, per Principal's instruction)

Root's existing Codex posture (`--yolo`, `allow_login_shell=false`) was
selected by the Operator and remains authorized as-is — **this profile does
not propose, and Rev 1's phrasing should not be read as proposing, a new
permission checkpoint to re-litigate it.** Separately: **a Claude successor
needs its own explicit, scoped seat authority under the existing operating
contract — never an automatic copy of Codex's flags.** Codex and Claude Code
are different provider surfaces with different permission models
(`--yolo`/approval-policy vs. `--permission-mode`/`.claude/settings.json`'s
deny list); copying one onto the other would grant by accident, not by
decision. This is named as a design constraint for whoever specs a
Claude-hosted Principal's grant profile — not resolved here.
