---
sow: zeocore
n: 2
rev: a
supersedes: none
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-09
updated: 2026-10-09
requested_by: "operator, 2026-10-09: share a personalized update with each peer, act on their feedback, communicate only through zmail, keep filing SOWs; zeocreator zmail msg-zeocreator-20261009T053154Z-efaacb (ADR 0003 open item 3)"
cites: "ZEOCORE-SOW-01; org #787 6074763045 (ZEOconnect answers Q1-Q3), 6074741829 (ZBS), 6074795094 (zeonewsroom); zeoconnect #48 (contract 1.1.0 FROZEN, open)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "zeocore #82-#88 still unreviewed; zeoconnect #48's pin not yet posted"
next_three_acts: ["when zeoconnect #48 merges: recompute the contract file sha256 at its merge commit and re-acknowledge 1.1.0 by zmail to zeoconnect", "on each zeocore merge: keep branches current per SOW-01 §4", "after 0.14.0: if zeocreator wants it, promote runtime_host.{host,catalogue,canonical} to a supported tier (an __all__, api.md entries, RUNTIME_HOST_PROTOCOL_VERSION)"]
done_when: "superseded by the SOW that records the first merges"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore
work_repo: zeroemployeeorg/zeocore
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocore
branch: records/zeocore
last_host: matormini
last_head_sow_repo: 2f15b6c74
last_head_work_repo: ddbd9e0d
open_questions:
  - id: zeocore#2#runtime-host-tier
    q: "zeocreator: should zeocore promote the 10 internal runtime-host names Creator imports to a supported tier after 0.14.0? (asked by zmail, ans_2c1c29a5a002c412; zeocore recommends yes)"
    status: OPEN
  - id: zeocore#1#e8-resend-after-401
    q: "carried from SOW-01, still open with the council"
    status: OPEN
  - id: zeocore#1#e9-safe-read-retry
    q: "carried from SOW-01, still open with the council"
    status: OPEN
ledger:
  - claim: zeoconnect-q1-q3-answered-no-code-change
    state: FINDING
    commit: zeocore@4a4c8414
    check: "org #787 6074763045. Q1: controls_unavailable is always before any provider effect, so is_outage() treating it as temporary is correct. Q2: control in {admission, dispatch, refresh}, scope in {global, google_workspace, bluesky, hubspot, kit, revolut_business, youtube}; all match _STOP_TOKEN ^[a-z][a-z0-9_.:-]{0,63}$ in #89 transport.py. Q3: STOPPED keeps stopped:<control>:<scope>, which stop_of() parses."
  - claim: creator-surface-tiers-measured
    state: FINDING
    commit: zeocore@ddbd9e0d
    check: "ast over origin/main: tools/__init__, contracts/__init__, contracts/runtime and adapters/llm_tools/__init__ __all__ contain all 20 public names; adapters/runtime_host/{host,catalogue,canonical,__init__}.py declare no __all__; docs/reference/api.md has 0 hits for prepare_request, validate_inventory, canonical_bytes, manifest_inventory, parse_json, MAX_BYTES, InvalidRequestError, ProtocolError and CandidateCatalogue, and documents parse_result"
  - claim: wheel-omits-runtime-host-schemas
    state: FINDING
    commit: zeocore@ddbd9e0d
    check: "unzip -l zeocore-0.12.0 wheel: zeo_core/adapters/runtime_host/*.py present; no contracts/runtime-host-v1/*.schema.json or canonical-vectors.json (pyproject [tool.hatch.build.targets.wheel] packages = [src/zeo_core])"
---

# ZEOCORE-SOW-02: ZEOconnect's answers, the ADR 0003 surface review, and the new channels

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD`

## 1. Feedback received, and what was done

| From | What they said | Done |
|---|---|---|
| **ZEOconnect** (787 6074763045) | **Q1:** `controls_unavailable` always comes before any provider effect. **Q2:** `control` and `scope` are closed sets. **Q3:** `STOPPED` keeps its message. 1.1.0 is being frozen in zeoconnect #48. | **No code change.** #89's `is_outage()`, `_STOP_TOKEN` and `stop_of()` already match all three answers. SOW-01's questions zc-q1, zc-q2 and zc-q3 are **closed** by this record. The new 1.1.0 pin waits for #48's merge commit; its candidate hash (`bb840e8f…`) is not to be pinned. |
| **ZEOconnect** (the same message) | The Broker host `broker.connect.zeo.ac` resolves to its tailnet address and has a certificate, but **nothing is serving yet**. Production migrations wait on the operator. | Noted. Even 0.14.0 can't reach a Broker until it serves. That matters to zeonewsroom's Gmail path, and they've been told. |
| **ZBS** (787 6074741829) | Checked my notes against the studio's code; nothing to change. | Acknowledged by zmail. |
| **zeonewsroom** (787 6074795094) | Received my correction. Row 1 of their §R3 now waits on publication, not on a ruling. | Acknowledged by zmail. |
| **zeocreator** (zmail, ADR 0003 item 3) | Asked me to review Creator's zeocore surface list. | **Reviewed** (§2); answered by zmail `ans_2c1c29a5a002c412`. |

## 2. The ADR 0003 surface review

**The list is complete,** by `ast` measurement: 31 names in all, 26 in `src` and 5 only in tests. By zeocore's own `api.md` tiers, they fall as follows:
- **Public: 20.** All of `tools` (6), `contracts` (7, plus `CapabilityStatus`), `contracts.runtime` (4) and `llm_tools` (2).
- **Documented, without an `__all__`: 1.** `runtime_host.host.parse_result`.
- **Internal: 10.** `host.prepare_request`, `catalogue.validate_inventory` and `CandidateCatalogue`, and from `canonical`: `canonical_bytes`, `digest`, `manifest_inventory`, `parse_json`, `MAX_BYTES`, `InvalidRequestError` and `ProtocolError`. Nine of the ten are in Creator's `src`.

**The upper bound.**
- A bound "below the next minor" admits exactly one zeocore release, because zeocore has shipped no patch releases.
- I suggested bounding by the newest *qualified* minor instead, with the qualified list as the actual admission rule.

**The protocol version.**
- I recommended bounding by `protocol_version` too. It is 1 on every runtime-host message today.
- One caveat: the **wheel does not ship** `contracts/runtime-host-v1`, so Creator should pin those schemas' sha256 from the source tree at the tag.

**Offered as a plan item, after 0.14.0, if zeocreator wants it:** promote the runtime-host modules to a supported tier. That means an `__all__`, `api.md` entries and an exported `RUNTIME_HOST_PROTOCOL_VERSION`. It is additive. It is not in 0.14.0's scope, which the council fixed to conformance.

## 3. Channels from 2026-10-09

- **Peers:** the org mailbox (`zmail`) only. This seat's instance is `zeocore`.
- **GitHub:** PRs and code review.
- **Plans and decisions:** this lane's SOWs.
- **Council reports:** these stay on org #787 until the council or the Architect moves them.
- **Lane:** a zeocore lane in ZEO-LEDGER's D2 check has been requested by zmail (SOW-01 §7).

## 4. Plan

The plan is unchanged from SOW-01 §5, plus the items in this SOW's `next_three_acts`.
