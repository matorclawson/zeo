# AGENTS.md: zeocouncil

Read this first. Learn the tool with `zeocouncil help --json`, not from the source.

## What it does
zeocouncil is the council's PR review lane, under RULING-467 amendment 3 r15.
- A reviewer signs a verdict on one exact PR head.
- `serve` checks the verdict against the live PR and the policy. If it approves, it writes a `ready` line in the merge
  register and posts the `council/approve` status as the mator-approver App.
- zeomerger merges only heads that carry both.

`serve` runs under launchd as `_zs-zeocouncil`. It is the only process that ever holds the approver key.

## The commands that matter
| Command | What you get |
|---|---|
| `zeocouncil help --json` | `zeocouncil.help/v1`: every command, flag, exit code and output schema |
| `zeocouncil verdict sign --key FILE --id ID --in verdict.json > env.json` | the signed envelope (`zeocouncil.envelope/v1`) |
| `zeocouncil submit env.json` | blocks until serve decides, then prints `zeocouncil.decision/v1`: exit 0 approved or held, 3 refused, 6 serve down |
| `zeocouncil verdict verify --trust keys.json --in env.json` | `zeocouncil.verified/v1`, or exit 3 when the signature or key is refused |
| `zeocouncil precheck --draft --repo R --head-branch B [--title T --body-file F] --json` | `zeocouncil.precheck/v1`: would this PR pass the lane's rules? exit 3 names each refused rule; reads nothing secret, writes nothing |
| `zeocouncil keycheck --config FILE --json` | `zeocouncil.keycheck/v1`: which App the custody key signs for. Nothing secret is printed |
| `zeocouncil doctor --config FILE` | every prerequisite in order, each failure with its next step; exit 7 when not ready |

The other commands are `journal show`, `verdict keygen`, `version` and `serve`; see `help --json`.

**Exit codes:**

| Code | Meaning |
|---|---|
| 0 | ok |
| 1 | failed |
| 2 | usage |
| 3 | refused |
| 4 | not found |
| 5 | timeout |
| 6 | unavailable |
| 7 | not ready (doctor) |

Every exit is listed in `help --json`, and stderr names the code.

## A decision, end to end
1. Write a verdict/v1 document for the PR's exact head:
   `{"v":1,"kind":"pr_review","repo":"owner/name","repo_id":N,"pr":N,"head":"<40 hex>","base_ref":"main","verdict":"approve","findings":[],"reviewer":{"role":"delegate","identity":"architect","model":"…","session":"…"},"issued_at":"<RFC 3339>"}`.
2. Sign it with `verdict sign`, then submit the envelope with `submit`.
3. Read the decision:
   - `result.disposition` is `approved` or `held`;
   - `result.receipt` is `apr1-<repo_id>-<pr>-<head>` when approved;
   - `refused.code` says why a verdict was refused: `head_moved`, `not_fork`, `draft`, `withdrawn`, and so on.
4. Submitting the same verdict again is safe. It returns the same receipt and writes or posts nothing new.

## How to verify
`make verify` is the whole gate: gofmt, vet, every package's tests, and the mutation gate
(`scripts/mutations.txt`), where every guard's mutation must be killed. Add a mutation for every new guard.

## Never
- Never hold, print or copy the approver key in a session. Only `serve` reads it, from its custody file.
- Never post `council/approve` by hand, and never edit the merge register or the journal. The lane writes both,
  hash-chained or validated.
- Never push to gold `rodriveracom/zeocouncil`. Push to the fork under `zeocouncil/`, and open a PR that the lane
  reviews.
- Never add a dependency outside Go's standard library without the operator's OK, through the Architect.
- Never run python3 on matormini.

More: `README.md` (architecture), `deploy/README.md` (install and go-live), `policy/review-standard-v1.md` (how
reviews are written).

**To change the lane,** read the contributors charter, [CONTRIBUTING.md](CONTRIBUTING.md): how to propose, what's
owner-only, how to build and submit, and the owner's response times.
