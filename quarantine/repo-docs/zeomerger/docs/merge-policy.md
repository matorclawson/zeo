# zeomerger

The merger requires two assigned reader approvals and a clean passing gate for the exact live PR head,
under rules GitHub enforces. It reads the council's merge register and never writes it.

```
zeomerger decide --config FILE            decide every candidate and journal the decisions; never merges (plan is a deprecated alias)
zeomerger run --config FILE               decide and, only when the config says "live": true, merge; one pass per invocation
zeomerger keycheck --config FILE          prove the key's custody and which App it signs for, printing nothing secret
zeomerger explain                         the last completed pass from its published observation
zeomerger help | version | doctor | status   from the zeo-cli/v1 kit
```

**Agents** start at [AGENTS.md](../AGENTS.md). The grammar, the exit table and the RESULT line are the zeo-cli/v1 kit's: double-dash
flags, `--json` prints one versioned JSON object, `help --json` lists every command, flag, exit code and schema, and a failure
names the next action on stderr. The kit is vendored; `make verify` needs no network.

**Before every merge,** checked against GitHub:
- the PR is open, not a draft, at the approved head, base branch and repository id;
- the base branch requires `approval_context` (default `council/approve`) from the configured approval App.
  After checking the live PR and evidence, the merger publishes success through that App and reads it back.
  The description binds the PR receipt, ready register line and exact evidence bytes. A failure, error or pending from that App holds the PR.
- the ready record contains evidence in the format below;
- GitHub's rules pass and there is no operator veto, exact HOLD or DO NOT MERGE label, or leading
  HOLD or DO NOT MERGE title marker. Marker matching ignores case and accepts bracketed title markers
  and spaces, hyphens or underscores between the words DO NOT MERGE;
- the repository is outside the RasaHQ organization and the PR does not change GitHub workflow files.
  Those PRs go to the operator; this includes renames into or out of the workflow directory.
  File policy uses the immutable base and head comparison, both names on a rename, and agreement
  with the PR's changed-file count. GitHub comparison lists cover up to 300 files. An incomplete
  comparison or a changed PR revision holds the PR;
- the repository's reviewed base policy holds;
- the veto list doesn't name it (a missing veto list holds everything). The list lives in a repository the merger
  never merges, and the merger reads it with a read-only token, so it can't write the list it obeys;
- provenance:
  - every commit is attributed to a seat's role App;
  - while `council_lane_live` is false, a commit attributed to the Architect refuses, because the Architect approves as
    the council's delegate. Once it is true, the Architect's commits count as attributed, for the council to approve; With
    `architect_user_id` 0, the Architect has no account separate from the seats' shared one, no commit is attributed to
    it, and only its `architect_prefix` branches mark its work;
  - or, while the config's `interim` transition covers the repository and has not expired, the head is a seat's branch
    on the fork, under a prefix it lists. The Architect's prefix is refused while the delegation stands.

  Each receipt names the rule it applied;
- the PR was not opened by the merger and doesn't touch its configuration.
- the approval's conditions allow it (the council lane's register conditions contract v1). A `ready` line may carry
  `conditions`, a list of `{id, phase, state, head, evidence?}`, absent when the approval set none. `phase` is
  `pre_merge`, `pre_deploy` or `post_deploy`; only `pre_merge` blocks the merge, `pre_deploy` blocks the install and
  `post_deploy` is an acceptance check that gates nothing and must never make a deployment impossible. `state` is
  `satisfied` or `unsatisfied`, and a satisfied condition carries non-empty `evidence`. Every condition names the line's
  own head, so nothing carries over to a new head, and ids are unique ignoring case. A `pre_merge` condition that is not
  `satisfied` refuses the merge with `COND_UNSATISFIED`. An unknown phase or state, a condition naming another head, an
  unknown key, a bad or duplicate id, missing evidence on a satisfied condition, `null` or a field that is not a list is
  not an approval: that PR is refused with `COND_MALFORMED` and a logged reason (it fails closed, and a fault in one approval's conditions does not refuse
  the other PRs; a structural fault in a line, such as a repeated or misspelled key, does refuse the whole register). A `held` line whose reason says conditions are open (the lane writes it when a later
  approval holds a head it had approved) ends the approval and is logged as `HELD_BY_COUNCIL`; a later `ready` line for
  the head, written once the condition is satisfied, makes it a candidate again. A `withdrawn` line is terminal for the
  head. Only a `ready` line may carry `conditions`. (zeomessenger #54 merged 77 seconds after a signature, before the
  full verify its condition required, because `council/approve` success was taken as final.)

## Reader and gate evidence in the register

The unsigned Council publisher accepts submissions over TCP loopback at `127.0.0.1:7745` without
authenticating the caller or checking its operating-system user. Any local process that can reach the
listener, under `rodbot` or any other local account, can submit evidence for a ready, held or withdrawn
event. Council does not authenticate the authors of the reader verdicts, gate receipt or publication scan.
A forged ready event can lead to a merge. Keep the merger configured with `live: false` until the operator
accepts this risk in writing at cutover.

The merger consumes the following object under the existing `evidence` field of the ready event. The
event binds it to the repository ID, PR, exact head and reviewed base. `decide` checks the evidence fields
and digest format in the register. It does not open the underlying records or recompute their digests.
The record-verification follow-up is to resolve the named records, read them and compare their SHA-256
digests before accepting the evidence. In live mode the merger posts the GitHub-required readiness check
after validating the register evidence and the applicable merge conditions.

| Field | Required content |
|---|---|
| `schema` | `zeo.merge-review/v1` |
| `readers` | Exactly two records with `seat` (the assigned reader seat), `vendor` (`codex` or `claude`), `head`, `verdict` (`APPROVE`), and `sha256` of the verdict record. The seats, vendors and record digests must differ. |
| `gate` | `head_before` and `head_after` must match the approved head. `tree_before` and `tree_after` must name the same full Git tree ID. `exit` is the number 0, `clean` is true only when the checkout was clean before and after, and `sha256` identifies the gate receipt. |
| `pubscan` | Required for public repositories or if visibility is unknown. Contains the exact `head`, `verdict` (`PUBLIC-CLEAN`), and `sha256` of the scan record. |

Git object IDs are full lowercase hex Git SHA-1 values. Record digests are lowercase hex SHA-256 values.
Council binds the gate tree to the PR checkout it verifies, routes LOW findings to named follow-ups,
publishes a hold or withdrawal when an approval ceases to apply, and publishes new evidence for a moved
head only after fresh review and gate. Existing ready lines still parse. A ready line without the new evidence
cannot merge. Council must be able to refresh an unmerged ready line for the same head by appending a new
record, using the same receipt ID so the journal still prevents a second merge call.

The merger re-reads the latest ready event, evidence, App status, branch rules, PR and veto before recording
merge intent. Its private receipt carries both verdict digests, the gate receipt digest and the scan digest
when present.

## Approval status cutover

Keep the existing ruleset integration for `council/approve`. On the current deployment this is App
`5289508`, bot `341600801`. The operator provisions a fresh private key for that App directly into the
merger service's private directory at `/private/var/db/zeo-service-users/_zs-zeomerger/mator-approver-status.pem`.
The file is owned by `_zs-zeomerger` and mode 0400 or 0600. The merger App's own credential stays in place.
Add `approval_app_id` and `approval_key_path` to the reviewed deployment config. The operator coordinates
the Council publisher switching to evidence-only ready and held events and stopping legacy status writes from this App.
Holds belong in the Council register, the operator veto list, or the PR hold markers. Only the merger writes this
App status after cutover. The merger journal lock serializes those writes. GitHub status creation has no conditional
write, so the merger rechecks the status cursor before posting and checks the immediate predecessor after posting.
An intervening status causes it to withdraw its own matching success or leave the newer App hold in place.

The approval App token is limited to one repository and `statuses:write` plus read-only metadata.
The merge call uses the separate merger App token. The service checks the ruleset integration before
posting and again before merge intent. The service journals approval intent before publishing and
records the exact trusted status ID before any merge intent. An intent without a dispatch record can close
on restart when the complete GitHub status history still contains the original cursor, if any, and has
no status for the binding. A newer unrelated status stays in place. An unresolved dispatch waits for
exact readback and is never repeated automatically. When eligibility is lost, including across
restarts, the merger withdraws its matching success and verifies the failure status. A new ready
record is required to supersede a withdrawal of the prior record. GitHub's rules still have to pass
before the merge call.

The operator installs with live mode off, uses `keycheck` to verify both configured App credentials in
custody, and inspects a `decide` pass before enabling the approved live config. A live run without the
approval App configured refuses before opening the journal. Neither `decide` nor a nonlive `run` posts a status.

To close an unresolved dispatch, the operator first quiesces the service and obtains authoritative evidence
from GitHub or the recorded transport that the exact request never reached GitHub. The absence of a
status alone is insufficient. Run the following as the merger service account using a reviewed
`live=false` config pointing to the same journal, and retain the cited audit record.

```sh
zeomerger approval-recover --config FILE --receipt RECEIPT_ID --binding SHA256 --confirmed-unsent AUDIT_RECORD_ID --json
```

The command verifies the original cursor is still in the complete GitHub status history, if there was
a cursor, and that the history has no matching entry. It records both the original cursor and the
current observed status ID in the audited closure under the journal lock. The current status stays
in place and a subsequent normal live pass must check eligibility again.

**What a withdrawal can and cannot do.** A `withdrawn` event, a condition no longer met, or a moved head stops a merge
only until the merger's final check, which reads the register, the approval, the conditions and the live head once more
immediately before the call. Once the intent is journaled and the call is in flight, nothing stops it: the merger makes
one call per receipt, never a second, and settles an unclear outcome by reading. Once a PR is merged, only a revert PR
through the normal route undoes it; the merger has no un-merge. The merger deploys and installs nothing, so
`pre_deploy` and `post_deploy` conditions are for the installer and the acceptance step and are not enforced here. A withdrawn head is not a candidate, so it produces no receipt on every poll; the council lane's own journal records the withdrawal.

**Immediately before the call** the register, the approval, the approval's conditions and the PR's live head are read again,
and any change refuses the merge with a logged code (`RECHECK_APPROVAL_SUPERSEDED`, `RECHECK_APPROVAL_GONE`,
`RECHECK_CONDITIONS_UNSATISFIED`, `RECHECK_COND_MALFORMED`, `RECHECK_HELD`, `RECHECK_WITHDRAWN`, `RECHECK_NEW_HEAD`, `RECHECK_HEAD_MOVED`, `RECHECK_BASE_REF_CHANGED`, `RECHECK_REPO_ID_CHANGED`, `RECHECK_BASE_MOVED`). The intent is journaled durably, and the
merge is called with `sha` set to the head. A lost answer is settled by reading; **one receipt never gets a second
merge call.**

**Its credential:** a single-repository installation token from the merger App. Any wider grant is discarded. The
App's key comes from exactly one source:
- `keychain_service`, a generic password item in the merger user's login Keychain, as r14 and r15 put it, optionally
  pinned by `keychain_account` and `keychain_path`. It is read through `security(1)` within ten seconds;
- or `key_path`, a file that the headless key custody design v1 holds. With `"live": true` the file must:
  - be owned by the service's own user, mode 0400 or 0600, and be a regular file, not a symlink;
  - sit in a directory owned by that user, mode 0700, under a root-owned parent nobody else can write. On matormini
    that is the role account's home: `/private/var/db/zeo-service-users/_zs-zeomerger/mator-merger.pem`, under the
    root-owned `/private/var/db/zeo-service-users`.

  The file is opened once, without following a symlink and without blocking, and the open file itself is checked, so
  the file read is the file checked. At most 16 KiB is read. A key file that fails any of these is refused before
  GitHub is contacted. Without `live`, only the file's own mode is checked.

The key is never printed, logged or kept after signing.

**`zeomerger keycheck --config FILE`** proves custody without exposing the key. It always applies the strict custody check to a
`key_path`, whether or not the config is live. It reads the key, signs an App assertion,
and asks GitHub which App it signs for. It prints only the App's id, its slug and the sha256 fingerprint of the public
key, and fails unless the App is `app_id`.

**`zeomerger keycheck --config FILE --workflows`** also asks, for each installation in the config, whether it has accepted the
App's "Workflows: write" grant, which a PR that changes `.github/workflows/` needs. It reads the installation's accepted
permissions with the App's JWT (`GET /app/installations/{id}`) and mints no token, so no live write token is cached and
none needs revoking. It prints one line per installation, in owner order:
`workflows grant: owner=O granted=true reason=granted` when the permissions carry `workflows: write`, or
`granted=false reason=not-granted` when the read succeeded and they do not, or `reason=read-refused http_status=N` when
GitHub answered the read with a 4xx, or `reason=read-failed` for any other failure (network, key, a 5xx, an answer that is
not the expected JSON). A refused or failed read says nothing about the grant. With `--json` the same answers are the
`workflows` array of the keycheck document, which is absent without the flag. Never a token, never GitHub's text. The RESULT
line adds `workflows_probed` and `workflows_denied` (installations not confirmed granted). The probe changes nothing, and
the verb exits non-zero (the GitHub kind) unless every installation is confirmed granted, including a probe of no
installations; the lines are written either way.

**The interim transition** is short by construction: its `expires` may be at most 30 days ahead, and no seat prefix may
overlap the Architect's.

**The register is read strictly:** one malformed line refuses the whole register, so the merger merges nothing. The one
exception is `acknowledged_register_lines`: sha256 sums of exact historical lines whose only fault is a `merged`
event's malformed sha. Such a line is kept, and reported as a warning. A merged event authorises nothing, and an
append-only register can't be rewritten. Any other bad line, or a bad line not acknowledged by its exact bytes, still
refuses.

**Until cutover,** the config's `live` is false and only `decide` is meaningful.

`make verify` is the gate.
