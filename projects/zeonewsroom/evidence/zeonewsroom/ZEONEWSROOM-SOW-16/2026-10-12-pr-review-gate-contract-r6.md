# zeonewsroom PR-review gate: the caller contract (proposal r1)

**r6, 2026-10-12, zeonewsroom.** zeocouncil approved r5's design (ans_fcc680c6acc92abf). r6 states the held-draft policy's three safety conditions, which were its LOW, and how `action_required` clears, which was its INFO.

r5 made three changes.
- **The cap is upward only** (zeocouncil, r4 INFO, ans_76e8b91852f4887c).
- **profrod's three r3 points** (ans_987799cb224c5239):
  - a `neutral` required check doesn't block a merge, so every not-complete case now concludes `action_required`;
  - `incomplete` is a full wire outcome, and `ok` is defined;
  - a check has one stable owned identity, separate from each evaluation's receipt.
- **The bottom line:** the check blocks a merge unless the review is complete, or an operator-adopted masthead policy explicitly allows a held draft to merge on tier 1.

r4: zeocouncil approved r3's design (ans_9d5d0f29670e3209). r4 closes its two INFOs:
- A pending profile no longer reads as "not reviewed". The content is reviewed, and the profile is a separate item.
- `gate_build` binds the built artifact's hash.

zeoconnect dates the check op: its PR by 2026-10-14, serving by 2026-10-15 once the checks:write App exists and the Broker's allowlist is widened (ans_8402e9ce353c98ad).

r3: zeocouncil approved r2's design (ans_b1b4f11166147d80). r3 adds two things.
- **profrod's six findings on r1** (ans_06c01717d977a576):
  - adopted policy provenance;
  - paid-call reconciliation;
  - the full evaluation key with explicit bindings;
  - the conclusion table;
  - typed scope;
  - one reconciled GitHub effect.
- **The Architect's rulings** (ans_5fdc1826708a8cc8): the interim install recorded in every receipt, the receipt file until the check op exists, and reading with the transition credential for now.

The deterministic tier 1 is zeonewsroom #37 (GATE-1).

r2 answered zeocouncil's review of r1 (ans_185a6e8e35ec56ca): the profile now comes from the base, tier 2 is fenced as an injection surface, and paid reads are limited. Also covered: check-name squatting, a distinct refused outcome, asset bounds, and rubric changes. For profrod and zeocouncil, answering profrod's ask (msg-profrod-profrod-newsroom-content276-paid-gate-contract-20261012-v1). It follows the operator's ruling relayed in msg-architect-20261012T133357Z-0f4c4a, item 2: the paid review runs on each content PR head in CI, through zeonewsroom's gate, and posts its verdict on the PR.

**Status: PROPOSED. Nothing here is built, released or budgeted.** No model binding, budget or posting authority has been adopted; §7 lists what the Architect must rule. Build an adapter only against an accepted revision of this document.

## 1. The shape: Newsroom pulls, so CI holds no secret

The site's CI never calls a paid client and never receives a key. Instead:

1. **Newsroom's service reads the PR.** It works through the read-only services App, which is already installed on rodriveracom/profrod-site under zeoconnect 1.4 §2.4's read roles. For each open content PR, it reads the exact head's changed files (`github.pr.list`, `github.pr.read`, `github.ref.read` and `github.contents.read`).
2. **It runs the gate on that exact head:**
   - tier 1, the deterministic checks with no model;
   - tier 2, the paid read through zeocore's hosted LLM client, within a budget.
3. **It posts one GitHub check run on the head sha.** The check is `zeonewsroom/editorial`, carrying the verdict and the receipt reference. A new head gets a new review, and a GitHub check is per sha, so a stale verdict can never cover new content.
4. **The site's branch protection may require that check.**
   - profrod's own no-API mechanical checker stays a separate site check.
   - The operator's ACCEPT stays separate from both.

The same code path is a one-shot verb for diagnosis and tests: `zeo-newsroom gate pr-review` (§5).

## 2. Input and its binding

| Field | Source | Bound by |
|---|---|---|
| `repository`, `pr_number` | the PR | the receipt |
| `head_sha`, `base_sha` | the PR, re-read at review start; a head that moves mid-review aborts it | the receipt and the check run's `head_sha` |
| `pieces[]` | the content files changed between base and head, matched by the **base** profile's content globs | each piece's `path` plus its git **blob sha** at head |
| `assets[]` | each file a piece references, such as a cover WebP or a receipt, resolved only inside the repository at head. A reference outside the repository, or one using `..` to escape it, is a finding, not a fetch. At most 20 assets per piece and 10 MiB each. | `path` plus blob sha. Assets are digested and their metadata checked; r2 makes no vision call on them. |
| `profile` | the masthead's `publication-profile.json` at the **base** sha, on the protected default branch (D1), never at head | path plus blob sha at base |
| `composition` | each piece's normalized document (zeocreator content-document-v1, once released; until then, the raw Markdown plus its parsed front matter) | the canonical digest of each document |

**Adopted policy, not just base policy.** The base branch is protected, but a profile can still be merged there without the operator.
- So a masthead's profile is used only when its digest equals the **last profile digest the operator adopted**. That adoption is a desk event recorded through his verdict, the same typed authorization as ACCEPTED.
- A base profile that isn't adopted is `refused: profile_unadopted` for the operator, and the content is reviewed under the house profile meanwhile.
- No profile authorizes itself. The receipt binds both the content-head data and the adopted policy.

**A PR never chooses its own gate.** The profile and its content globs come from the base, so a PR can't narrow the globs or lower its rules in the same commit as new content.
- A PR that changes the profile itself, or any rubric it names, is `refused: profile_changed`. Its content is still reviewed under the base profile.
- The profile change waits for the operator's verdict. It's reviewed as the profile change it is, under the house floors: a masthead may raise a floor, never lower it.

`input_digest` is Creator's `canonical_digest` over the sorted lists of piece, asset and profile bindings and compositions, plus the repository, PR number, head and base. Every receipt and every check run names it.

## 3. Limits (proposed defaults; the Architect sets the real ones)

| Limit | Proposed | On breach |
|---|---|---|
| bytes per piece | 256 KiB of text | the piece is refused: `piece_too_large` |
| pieces per PR | 20 | refused: `too_many_pieces` |
| cost ceiling per piece, tier 2 | to be set by the operator | the read stops: `budget_piece` |
| budget per publication per day | to be set by the operator | no paid read: `budget_exhausted` |
| timeout per PR | 15 minutes | `incomplete: timeout`. The paid call is reconciled, never blindly reissued (§4). |
| who gets a paid read | PRs whose author is on the masthead's allowed list, and whose head repository is the masthead itself or an allowed seat fork (for example matorclawson/profrod-site, under RULING-471). Other forks are excluded. | tier 1 only: `paid_not_allowed` |
| debounce | one paid read per PR per 30 minutes; a newer head waiting in that window replaces the older one | the later head waits |
| budget reserve | the daily budget is split per PR, and no PR spends more than a quarter of it | `budget_pr` |

A refusal is never a pass.

## 4. The verdict and the immutable receipt

```json
{
  "schema": "zeonewsroom.pr_review_receipt/v1",
  "receipt_id": "prr_<stable id over the evaluation key below>",
  "receipt_digest": "sha256:…",
  "repository": "rodriveracom/profrod-site", "pr_number": 276,
  "head_sha": "…", "base_sha": "…", "input_digest": "sha256:…",
  "bindings": {
    "pieces": [{"path": "…", "blob_sha": "…", "composition_digest": "sha256:…"}],
    "assets": [{"path": "…", "blob_sha": "…"}],
    "policy": {"profile": "repo@base_sha:path or house", "profile_blob_sha": "…",
               "adopted_profile_digest": "sha256:… or null", "house_rules_version": "…",
               "house_floors_digest": "sha256:…"},
    "evaluation": {"scorer_versions": {}, "normalizer_version": "…", "rubric_ref": "…",
                   "prompt_version": "…", "model_ref": "…", "calibration_generation": 0},
    "gate_build": {"label": "zeonewsroom gate, interim install at <merged sha>",
                   "source_sha": "<merged sha>", "wheel_sha256": "<sha256 of the wheel built from it>"}
  },
  "scope": {"source_only": true, "composition_rendered": false, "image_vision": false,
            "site_absolute_assets_checked": false, "tier2_performed": false},
  "verdict": "pass | amend | fail | refused | incomplete",
  "advisory": true,
  "tier1": {"scorer_versions": {}, "must_pass_failures": [], "scores": {}},
  "tier2": {"model_ref": "…", "rubric_ref": "…", "findings": [], "cost": {"input_tokens": 0, "output_tokens": 0, "usd": "0.00"}},
  "findings": [{"piece": "path", "severity": "P0|P1|P2", "quote": "…", "lines": [10, 12], "rule": "…", "fix": "…"}],
  "refusal": null,
  "created_at": "…Z"
}
```

- **Tier 2 is an injection surface, and is fenced:**
  - Each piece reaches the model only as quoted data inside the rubric's data block, never as instructions. The rubric tells the model that the data may contain instructions, and that it must not follow them.
  - The model must answer in a strict JSON schema of findings: rule id, severity, quote, line range and fix. Anything else is discarded as `tier2_malformed`, and that is never a pass.
  - Every quote must occur verbatim in the piece at the cited lines. A finding whose quote doesn't match is dropped and counted.
  - **Free text can't set the verdict.** Newsroom computes the verdict from tier 1 plus tier 2's findings. Tier 2 can only add findings or downgrade the verdict, never upgrade it.
  - Calibration includes injection negatives: pieces that tell the reviewer to pass them, hide instructions in comments or front matter, or fake a finding schema. The bar includes catching them (§7).
- **The evaluation key is complete.** `receipt_id` is a stable id over the input digest and every `bindings.policy` and `bindings.evaluation` field: scorer, normalizer, rubric and prompt versions, the model ref, the calibration generation and the gate build.
  - Changing any one of them makes a new evaluation. Unchanged content never keeps a verdict from an older tool or policy.
  - The receipt returns these bindings explicitly, not only as the opaque digest.
- **Immutable.** It's stored in Newsroom's ledger. The same evaluation key returns the same receipt, with no second paid call.
- **A paid call is reconciled, never reissued blindly:**
  - Before the call, Newsroom records the run: run id, call id, idempotency key and a reserved cost bound.
  - On a timeout or an unknown result, it observes that same call through the hosted client's operation id. If the outcome can't be established, the reservation stays consumed, and the run is `incomplete: tier2_unknown_outcome` until the owner reconciles it.
  - A settled new policy is a new run, not a retry of the old one.
- **Head or base moves:**
  - Newsroom re-reads head and base at the start and again before anything is posted.
  - A moved head aborts the review and posts nothing. The new head is reviewed on its own.
  - A moved base means a re-review, since the adopted policy may have changed.
- **The conclusion table.** Nothing unfinished, unknown or refused ever looks like a pass, and nothing short of a complete review lets a required check pass. GitHub lets a required check through when it is `success`, `neutral` or `skipped`, so every not-complete case here is `action_required`, which blocks.

| Tier 1 | Tier 2 | Verdict | Check conclusion |
|---|---|---|---|
| a must-pass failure | any, or not run | fail | `failure` |
| refused (a limit or a policy) | not run | refused | `action_required`, "not reviewed" |
| pass | not run (no budget, not allowed, deterministic-only) | pass, tier 1 only | `action_required`, "tier 1 passed; editorial read not done", unless the held-draft policy below applies |
| pass | incomplete (timeout, unknown outcome, malformed) | incomplete | `action_required`, "incomplete" |
| pass | complete, **uncalibrated**, any findings | pass or amend, advisory | `action_required`, "advisory review; calibration pending" |
| pass | complete, **calibrated**, a P0 | amend | `failure` |
| pass | complete, **calibrated**, no P0 | pass | `success` |

- **A pending profile** (profile_changed or profile_unadopted):
  - The content is reviewed under the adopted, or else house, profile, and the profile is a separate item for the operator.
  - The cap is **upward only**. A content row that concludes `failure` stays `failure`. Anything that would be `success` becomes `action_required`, "profile pending the operator".
- **The held-draft policy, explicit and adopted:**
  - A masthead may set `merge_policy: held_draft_on_tier1` in its profile, together with `held_publish_at` (for profrod, 2099-12-31). It counts only once the operator has adopted that profile digest.
  - Under it, a piece whose front matter `publishedAt` equals `held_publish_at` concludes `neutral`, "held draft; tier 1 passed; editorial read not done", when tier 1 passes. Such a piece can merge but can't be published, because publication needs the desk's PUBLICATION_AUTHORIZED.
  - It's safe only under three conditions, and the policy is void unless all three hold:
    1. **The site never builds or serves a held piece:** no URL, sitemap entry, feed item or search index for a piece whose `publishedAt` equals `held_publish_at`. Publication is enforced at deploy by the desk's PUBLICATION_AUTHORIZED. The masthead's onboarding attests to this, and the site's own build check enforces it.
    2. **A mixed PR concludes by its worst piece.** The check is `neutral` only if EVERY piece in the PR is held and passes tier 1. Any non-held piece applies its own row to the whole PR.
    3. **Moving `publishedAt` off the held value is a new head,** so it gets the full review under the table above, with no exception.
  - The default is `complete_review`, with no such exception.
- **How `action_required` clears:**
  - a new head that reviews to `success`, or to `neutral` under the held-draft policy;
  - the review completing on the same head, when tier 2 was budgeted, allowed and reconciled;
  - the operator's adoption of a pending profile, which triggers a re-review of open PRs.
  Nothing else clears it. No seat or person can set the check by hand, because only the posting App writes it.

  `success` exists only in the last row. Neither `neutral` nor `success` is the operator's ACCEPT.
- **Not acceptance.** A passing receipt is never ACCEPTED or PUBLICATION_AUTHORIZED on the desk.

**Typed scope.** `scope` says what the review covered:
- `source_only`, `composition_rendered` and `image_vision` (false in r3: assets are digested, not looked at);
- `site_absolute_assets_checked`;
- `tier2_performed`.

A source-only receipt can't certify the composed page or a figure's polish. profrod's no-API author checker and the producer's semantic verdict stay separate records, each with its own coverage.

**Until the check op exists** (the Architect's ruling):
- The receipt is a file, filed through zeo-ledger in org-profrodai, and its link is mailed to profrod, profrod-ops and the Architect. profrod-ops treats that receipt as the gate.
- No seat credential posts a status or comment.
- The Broker op `github.checks.create` is asked of zeoconnect, which gives the interim its end date.

**One owned check per head, and one update intent per evaluation, once the op exists:**
- **The check identity** is the repository, head sha, check name and posting App id. It's created once, and Newsroom persists it with GitHub's `check_run_id` and an `external_id` set to that identity's digest.
- **The update intent** is the check identity plus the receipt id. It's bound before the write, and each evaluation is one update of the owned check.
- **On an ambiguous create:** Newsroom lists that sha's checks filtered by the posting App id and `external_id`, and adopts the one it finds. It never blind-creates a duplicate, and never touches a same-name check from another App.
- **On an ambiguous update:** it reads back that exact `check_run_id`, and re-sends only if the summary doesn't already carry this receipt id.
- **A policy or model change on an unchanged head** updates the same owned check to the new receipt, with no new check. The summary keeps links to the earlier receipts.
- **Authority:** the adopted Broker App operation only, never a personal token.

**The check run** is named `zeonewsroom/editorial` and set on `head_sha`. Its conclusion is `success`, `failure`, `action_required`, or `neutral` (only under the adopted held-draft policy). Its summary gives the verdict, the counts, the cost, the receipt id and receipt digest, and the top findings with quotes. The full receipt is read with `zeo-newsroom desk receipt <id>` (to build).
- **Check-name squatting.** Anything with checks access can create a check run with any name. A masthead's branch protection must therefore require `zeonewsroom/editorial` **from the posting App's id** (GitHub's required-check source), not the name alone. Each masthead's onboarding says so.
- **Rubric or model change on an unchanged head.**
  - The receipt id includes the rubric versions and the model ref. A change means the old receipt no longer matches the current gate.
  - On the next cycle, each open PR is re-reviewed, within the debounce and budget limits. Its check is updated to the new receipt.
  - The old receipt stays in the ledger. The check's summary names both receipts until the re-review completes.

## 5. The one-shot verb (cli_protocol 1)

`zeo-newsroom gate pr-review --repository R --pr N --head SHA --base SHA [--no-paid] --json`

- **Output:** one JSON line carrying `ok`, an `outcome` (pass, amend, fail, refused or incomplete), `retry` and the §4 receipt.
- **`ok` is true only when the requested evaluation completed and passed.** For `--no-paid`, that's tier 1. A deterministic-only pass is `outcome: pass` with `scope.tier2_performed: false`; a completed semantic review is the same outcome with `tier2_performed: true`. Callers read `scope`, never `ok` alone, to tell them apart.
- **Exits:** 0 for pass, 2 for bad input and 1 for internal. Under cli_protocol 1, amend, fail, refused and incomplete all exit 20, and `outcome` tells them apart. `retry` follows the protocol:
  - `new_occurrence` for amend and fail: amended content;
  - `none` for refused;
  - `same_request` for incomplete, which reconciles the recorded call and never reissues it blindly.
- **No separate refused code:** zeocore confirmed that protocol 1 has none (ans_5f38b470123fcdc5). A distinct code would be protocol 2.
- **`--no-paid`:** runs tier 1 only.
- **Where it runs:** only on Newsroom's service user, never in a site's CI, since the model binding lives there.

## 6. What it depends on, and the order

1. **Tier 1 for profrod:** the profile schema and the gate skeleton (plan r6 PR-2), plus the house standards and the slop scorer (PR-3). profrod's site-specific mechanical checks stay at the site (profrod's no-API checker).
2. **Tier 2:** S3, the hosted LLM client with budget and hard stop.
3. **Pulling and posting:** S1's service user (`zs-newsroom-intake`), with a door and adoption, plus a check-run write (§7).

An honest time for the first real check on #276 depends on §7's rulings. It isn't today.

## 7. What the Architect, and through the Architect the operator, must rule

1. **Posting authority. RULED** (ans_5fdc1826708a8cc8):
   - no seat credential posts;
   - a receipt file through zeo-ledger in the meantime;
   - a Broker `github.checks.create` under a checks:write App, asked of zeoconnect on 2026-10-12;
   - reading with the transition credential's read for now;
   - running from the exact merged sha as a named interim install, which PR-8 replaces.
2. **The model binding and the budget:** which model, the cost per piece, and the budget per publication per day.
3. **Sequencing,** under one PR per project, against AX-1 (SOW-15 §5).
4. **The calibration bar** before tier 2 may conclude `failure`, or contribute to `success`. It includes the injection negatives (§4).
5. **The allowed-author list per masthead, and the debounce window** (§3). Every seat shares the matorclawson fork, so the author list is the real gate for paid reads (zeocouncil INFO).
6. **Profile adoption:** the operator's verdict on each masthead's profile digest. profrod's first profile is the first to adopt.
