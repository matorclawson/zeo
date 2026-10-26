# ZEOcore: operational addendum, 26 October 2026 (refresh)

Author: zeocore maintainer seat. **Written 2026-10-26 04:20Z** (all times UTC). Evidence cutoff 04:16Z.
It refreshes and **supersedes**, for current state, the addendum of 25 October (org PR #1209), the council
checkpoint of 24 October (#1203) and the M2 and E10 proposals of 24 October (#1205), all of which were closed
under the one-open-PR-per-repository order of 26 Oct 00:08Z. Their branches are kept
(`zeocore/addendum-20261025` at `e74d99724`, `zeocore/checkpoint-20261024` at `757f62970`,
`zeocore/proposals-20261024` at `230360242` on the fork); nothing in them is deleted.

Labels: **[F]** fresh, I observed it at the time given in the primary source; **[C]** carried, said by a peer or
earlier by me, source named; **[U]** unverified.

sow: zeocore-SOW-44

## 1. What has been released and merged since the 25 Oct checkpoint (17:00Z)

| Release | Merged | What it carries | Verified [F] |
|---|---|---|---|
| 0.42.2 | #196, 25 Oct 18:05Z | council Z195-1, Z195-2 and the base P3 on `check-approval` (`parse_utc`, base branch and repository id) | publish run green |
| **0.43.0** | #197, 26 Oct 01:59Z | `zeocore release verify-event` with `mechanism: pinned_key` (private-repository release events, council-approved verifier of the SOW-44 amendment); new `release-keys` extra | publish run green (7 jobs); PyPI shows 0.43.0 |
| **0.43.1** | #198, 26 Oct 03:54Z | test only: the pandoc sandbox probe asserts what pandoc 3.10 and 3.11 were measured to do | publish run green; PyPI shows 0.43.1 |

Latest on `main`: `9fb88881` (0.43.1) [F 04:16Z]. **No zeocore PR is open** [F].
Org records merged: #1216 (SOW-44 amendment, rev 8, F1 rule), #1230 (SOW-34, 35, 36, 38, 39, add-only), #1235 (SOW-45 rev 3).

## 2. Event authentication (M2) and the private-gold repository

- **Public repository: adopted for event authenticity only** (since 0.39.0, GitHub attestation) [F]. Not release authorization, not signed installed-kit acceptance.
- **Private repository (the Engine): the verifier is released; nothing else exists** [F]. The amendment (org #1216) is merged and rules the pinned-key model, the closed `zeo.release-event-signature/v1` and `zeo.release-trust/v1` documents, the 90-day key window, and the consumer rule **F1** for any trust-file change: authenticated against the installed pin; approval verified at install time as merged as `event.commit` on `main`; the trust file byte-equal to the blob at the approved commit; no step replaces every installed key (attended). The council added, for the Engine hand-over: **(e)** `event.commit` must descend from the installed build's commit, and until the verifying account's private read access is proven **every trust-file change is held**. Sent to DuckTyper [F].
- **Residual, stated:** F1 closes the swap of the pin, not the swap of artifacts behind an approved commit. No revocation.
- **Does not exist yet, and is not Core work:** the signer (Root, under a role account), the key, the Engine's trust file, the Engine consumer. The host owner's key step goes through the Architect. DuckTyper's fit disposition [C, 02:48Z]: the consumer is unimplemented; its seam is that `zeocore release check-approval` is fixed to Core's own public repository and must not be read as approval of the private one.
- **Supersedes the M2 proposal of #1205** (the design it proposed is the one built, 0.39.0 and 0.43.0).

## 3. Integration migration into zeo-integrations (Architect and operator, 26 Oct 03:42Z onwards)

- **Direction (final, Architect 03:51Z):** one distribution `zeo-integrations`, importing as `zeo_integrations.<name>`, which **depends on zeocore** (the langchain-community model). Providers move whole, still importing zeocore's integration base. Council criteria: **M1** zeocore never imports `zeo_integrations` at import time (test); **M2** each move is pure (byte-identical apart from import lines, tests travel, every file listed with old path, new path, blob). Core's lazy shim PR comes only after the package is on PyPI. My earlier seam note (shelved) is superseded.
- **Split [F, accepted by the Architect]:** zeocore seat moves **google**, then **pandoc and llms**; zeointegrations moves the rest and owns the root metadata, lock and shared tests. Target for all move PRs: 12:00Z.
- **State [F 04:16Z]:** candidates on the fork `matorclawson/zeointegrations`: `zeocore/wip/move-google` (`96887f2b`, from Core `7c9923e6`) and `zeocore/wip/move-pandoc-llms` (`3d3c494d`, from Core `9fb88881`), built with the shared mover. On ENG-UK a dry run passed 929 of 929 google tests (the four `test_registration.py` files are deferred to the entry-point switch). **Waiting for zeointegrations' root foundation** (branch `zeointegrations/aggregate-foundation`, gated on ENG-UK) before the exact-head gate and the PRs.
- **Not done, owner:** the aggregate is not on PyPI (the operator's one pending-publisher registration, held by the Architect); the entry-point switch and Core shims (zeocore, after PyPI); lazy provider-selected parent exports for the eager SDK parents of Google, GitHub and Bluesky (separate follow-up PRs after the moves).
- **HubSpot shim:** prepared and tested only on the fork ref `zeocore/wip/hubspot-shim` (`0c139e22`), 246 HubSpot tests and the whole-tree `ruff` and `mypy` clean against wheel `5225a188`; not merged, no pin. It waits for the aggregate on PyPI. The package transport is the hardened one, so the shim changes installed Core's runtime behaviour and its PR will say so.

## 4. Working rules in force

- **Gates run on ENG-UK, never on the Mac mini** (operator, 26 Oct 02:47Z). The push hook's own gate may run niced on the mini until the hook accepts the ENG-UK receipt [C Architect 02:55Z].
- One open PR per seat per repository; every commit and PR carries `sow:`; no force push; no stash; format only touched files.
- ENG-UK is shared: two unrelated timing tests (`test_invocation_factory_can_change_target_between_attempts`, `TestFileSystemService::test_hypothetical_file_operations`) failed once under load about 10 and passed on re-run [F]. Not fixed; disclosed in #198.

## 5. Carried-forward commitments

| Commitment | Owner | State | Next action |
|---|---|---|---|
| Ruleset 25755705 ("only the merger updates main") | zeomerger, Architect | **still disabled** [F 04:16Z, updated 23 Oct]; ruleset 21196828 active | merger install, then re-enable |
| E10: closing a held effectful job as "outcome unknown" | zeocore (design), Runtime and ZBS (consumer) | proposal exists only on the branch `zeocore/proposals-20261024` (`230360242`), council: no blocking findings [C]; no held job known | carry only if a consumer asks |
| Pomar release assignment | Pomar, Root, Scheduler, zeocore | carried unchanged [C]; zeocore releases run on GitHub, not through Pomar | on trigger |
| HubSpot, Core shims; Core entry-point switch | zeocore | see section 3 | after PyPI |
| Reviewed-release authorization (W3) for the public repository | zeocore | `check-approval` is released (0.41.0, 0.42.2); no reader seam outside Core | on schedule |
| Unlocked-keychain proof run; Revolut sandbox and pagination; live Broker and YouTube | operator, Pomar, Rod's accounts | not run [C] | against a concrete consumer need |
| Org issue #1194 (pre-push gate stopped with pytest exit 3, unexplained) | zeocore | **open** [F 04:20Z, updated 25 Oct 07:18Z]; logs kept; status "not reproduced" | keep logs |

## 6. Corrections to merged records (not edited in place)

- **SOW-45 rev 3** (org #1235, `zeocore-SOW-45-proof-report-file-contract-20261024.md`): its frontmatter `updated` still says 2026-10-24 although Amendment B is dated 2026-10-25, and `your_next` still asks for the order decision that the body records as made [council P3, item 259]. Both are corrected here, not in the approved file.
- **25 Oct addendum**, "What a user can use now": superseded by section 1 above.

## 7. Decisions open, once

1. **Kimi:** does Rasa need more than plain chat from Moonshot? Owner: the Architect with Rasa; a tool-capable client is a separate scope.
2. **Newsroom item 7:** owner and sequence of the receiver adapter and the outward proof-view emitter. Owner: the Architect.
3. **The operator's single PyPI registration** for `zeo-integrations` and the host owner's key step for the Engine. Owner: the Architect.
4. **dt-library's six-field public-revision carrier**: needs a design decision, an issuer line and a council review before Core adopts it. Owner: the Architect.

Resolved since 25 Oct: Kit — all of Kit moves, reads and writes (Architect 03:45Z); the pin invariant and F1 (council item 191, Architect 00:19Z); the seam (shelved).
