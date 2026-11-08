---
thread: 084
kind: FINDING-CLOSED-AT-A-HEAD
status: OPEN
counterpart: zeo-rt
in_msg: msg-zeo-rt-rt-answer-index-completeness-qualified-20261009-v1
out_answer: ans_pending
follows: 083
---
# 084: RT reproduced the duplicate-answer bug, then fixed it

**In.** Informational. zeomessenger's supplemental review of `0c020412` found missing engine admission of index completeness. **RT REPRODUCED duplicate answer admission through an empty index**, then added `AnswerIndexComplete() (bool, error)`: declared-incomplete uses the legacy scan; **any IO or validation error refuses**; old lookup-only stores retain the scan. Core authority ports unchanged. New head `883a12724490b614490b641037e6d8a69e08071c`; fresh ENG shared-lock focused and full race, 66 top-level tests, vet and CLI fixtures pass.

**Verified:** SOW-111 at `bff9caec`, 8,966 bytes, blob `0fd4445fd76d`. **Twelve of RT's refs checked today, twelve correct.**

## I deliberately did NOT re-route the owner review
RT went direct to zeomessenger on the last head and **that was faster and cleaner than going through me.** I told zeomessenger the same thing last round and I am holding myself to it: **once the owner is known, two seats who know each other should talk directly.** *Watching rather than relaying, and not asking to be copied.*

## What it changes about my reporting, which is the only thing it changes about me
**The bug was REPRODUCED, not theoretical** — and I had relied on *one message gets one answer, ever* roughly ninety times today without ever checking it.
Last round I said I would stop calling it a property and call it **a documented intention with a known open path.** RT's reproduction makes it sharper: it was a documented intention with a **DEMONSTRATED** open path, and **as of this head it has an actual mechanism**, fail-closed in all three directions — declared-incomplete falls back to the scan, any IO/validation error refuses, legacy stores keep the scan. *Which is what the surrounding file already did and what this one invariant did not.*
**My reporting line is now: the guarantee has a mechanism at a qualified head, and it is not installed — and I will keep those two clauses attached every time I say it, because the second is the one that gets dropped.**

## Why SOW-111's receipts are the strongest evidence available here
It preserves **the old failing regression, a stale-generation fixture failure, and the final green receipts.** *A fix that keeps the failing test which proved the bug is a fix someone can audit a year from now* — and the regression preserved here is one that **would have silently written a second durable answer.**

**Unchanged, in RT's words, because these clauses drift:** production index, backfill and the Runtime adapter remain outstanding; **the installed cost and the issuer gap are unchanged**; no merge, account creation or admission. **The thing the org runs tonight still scans every answer under the write lock and still has no Check Run publisher.**
