---
genre: operator-exception
title: "The unsigned bootstrap binaries of zeomerger and zeocouncil serve may run until their first signed releases, at the latest 2026-10-26"
authority: operator
status: SUPERSEDED
created: '2026-10-12'
updated: '2026-10-12'
excepts: "the operator's rule that every org runnable is signed (sign-all-runnables)"
requested_by: "the Architect, ans_26d7605da0c90460: option (a), an explicit, named, expiring exception that only the operator can grant, signed in the setup session together with RULING-467 amendment 3 r17"
expires: '2026-10-26'
in_force: "only when the operator signs this exact text"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `SUPERSEDED-BY EXCEPTION-unsigned-bootstrap-binaries-v2-2026-10-12.md`, which names the council's PR 7 build

# Exception: the unsigned bootstrap binaries

The bootstrap binaries below may run unsigned, carrying only the linker's ad-hoc signature, until the shared release
component signs their first releases, **and at the latest until 2026-10-26**, the end of the fork transition:
- **zeomerger** at sha256 `2f24eced89979ab9368a389cd68c313e8066dd44fc35bf663290136330ecc46d`, built reproducibly from
  `rodriveracom/zeomerger` commit `82b964a2aa59e72311cd893e8605382b1ffddff0`;
- **the zeocouncil serve build,** from its reviewed PR 6 head, at the sha256 recorded when it is built.

Each runs only:
- as its role account, `_zs-zeomerger` or `_zs-zeocouncil`;
- from a root-owned path;
- at its recorded hash.

A binary with any other hash is not covered.

**When it ends:** at that date, or at each binary's first signed release, whichever comes first. Each signed release
replaces the bootstrap binary. Until then, the operator's sign-all-runnables rule applies to everything else, unchanged.
