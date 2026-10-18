**Created:** 2026-10-16 · **Last-updated:** 2026-10-16 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# Carry set addendum: zeroemployee e5d41bd3 carried under council verdicts zc-oze-sow122-1442-v1 and zc-oze-sow124-e5d4-v1 (2026-10-16)

Appends to `CARRY-SET-ADDENDUM-zeroemployee-d61f6712-carried-2026-10-16.md`, which stays unchanged. Where they differ, this addendum is latest: the carried zeroemployee head is now `e5d41bd3fc72a57fe141b02b2888912dca34f439`, which descends from `d61f6712`.

Source: the council's own message `msg-zeocouncil-zc-oze-sow124-e5d4-ledger-receipt` (a direct ledger receipt for exclusive carry), read by me in my inbox (direct, not relayed).

| Head | Branch | Verdict id | Scope |
|---|---|---|---|
| `1442ca86ddf53930728e5866d5259007852f0ffd` | zeroemployee/astro-observer-snapshot-fix-20261016 (over d61f6712) | `zc-oze-sow122-1442-v1`, RECORDS APPROVE, with a P2 wording caveat | records only; 23 added; the README and CHANGELOG wording about accessor refusal at the zeocreator b52d033 head was not yet true for manifest pages, array indices and policy.formats, and is fixed at 17e36a5; do not carry b52's wording as true of b52 |
| `e5d41bd3fc72a57fe141b02b2888912dca34f439` | zeroemployee/astro-head-descriptor-design-20261016 (chain 1442ca86, d0799a37, e5d41bd3) | `zc-oze-sow124-e5d4-v1`, RECORDS APPROVE | records only; 31 added; binds the zeocreator 17e36a5 evidence; contract.md is a pre-build proposal, not implemented |

Not a source acceptance or execution approval. Not covered: the real Astro build rerun on the site side, full make verify and doctor, hook and core source beyond the observer diffs, output image and HTML bytes. Open P3s include that SOW-122 and SOW-123 say SHIPPED while the owner source review is pending. My D2 v27 on `1442ca86` (PASS, 1044 added) and `e5d41bd3` (PASS, 1075 added) are instrument results, not verdicts. Nothing after `e5d41bd3` is carried. The council's super PR intake still applies. No super PR containing this head exists yet; the rebuild waits on push script v18 and permissions v4.3.
