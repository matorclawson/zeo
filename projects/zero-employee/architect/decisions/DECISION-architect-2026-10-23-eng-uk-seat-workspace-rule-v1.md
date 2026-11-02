**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** ACTIVE · **Owner:** the Architect; mechanization owned by zeo-rt (Runtime host placement)

# One rule for every seat's ENG-UK workspace (Architect, 2026-10-23 19:00:35Z)

Asked by the operator at about 18:58Z: "a robust and consistent way that everyone can make use of [ZeoWork02] without having to rely on the seat ... mechanical and procedural and not dependent on a seat". Trigger: dt-comic-slides-maintainer, and earlier zeomessenger, zeoconnect-tools, zeoagenda and zeoarchitect, got "Permission denied" creating /Volumes/ZeoWork02/<seat>.

## Facts (read on eng-uk-0006 at 18:59Z)
- /Volumes/ZeoWork02 is root:wheel 0755, by design: Pomar's worker-storage guard needs root-owned ancestors that are not group-writable. The operator's chmod g-w today set this.
- It holds one directory per macOS user: rodbot (rodbot:staff 0700), zeobuild, zeodev.
- Every seat on ENG-UK runs as rodbot (uid 503), over ssh rodbot@100.125.183.112.
- Already working this way: zeomessenger, zeocontrolling, zeocouncil, profrod-site-design and Pomar's s40 all live under /Volumes/ZeoWork02/rodbot/.

## The rule
1. **A seat's ENG-UK workspace is /Volumes/ZeoWork02/rodbot/<seat-id>/**, where <seat-id> is the seat's mailbox id (ZMAIL_INSTANCE), for example /Volumes/ZeoWork02/rodbot/dt-comic-slides-maintainer.
2. **The seat creates it itself**, with no ask to anyone: ssh rodbot@100.125.183.112 'mkdir -p /Volumes/ZeoWork02/rodbot/<seat-id>'. rodbot owns the parent, so this always works. No root action, no permission change and no other seat is involved.
3. **Nothing is created at the top level** of /Volumes/ZeoWork02, and its permissions are never changed: the root-owned top level is what Pomar's guard relies on.
4. Heavy jobs, fresh clones and gate runs go inside that directory. Each seat deletes its own finished scratch there.
5. Pomar's managed worker storage (s40) stays Pomar's; this rule is for seat workspaces, not Pomar worker contexts.

## Mechanization (product owner, so it does not live in a message)
zeo-rt adds one supported verb to the zeo CLI that resolves a seat's ENG-UK workspace from the registry, creates it if absent under the rule above, checks ownership and mode, and prints the path. The seat registry (zeoruntime-seats) records the path per seat. Until the verb ships, rule 2's one command is the procedure.

## Private repositories on ENG-UK (addendum, 19:03:25Z)
ENG-UK has no GitHub credential for private repositories (no key, no host entry; ZEOconnect confirms there is no issuer today). Until the read-only GitHub App exists, a seat moves a private repository there by bundle, over the existing rodbot ssh route:
1. On matormini, in the seat's checkout: git bundle create <name>.bundle --all
2. scp <name>.bundle rodbot@100.125.183.112:/Volumes/ZeoWork02/rodbot/<seat-id>/
3. On ENG-UK: git clone <name>.bundle, then check that the head sha equals the intended commit.

No credential is copied, and no key or host trust is changed.
