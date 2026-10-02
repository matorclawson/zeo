---
design: pomar-ci-record
project: pomar
genre: design
created: '2026-09-25'
updated: '2026-09-25'
status: OPEN
requested_by: "elders' ruling r11 §6 (issuecomment-5825566029): the attempt record as R-36i's input is a P-C design item, filed as a design memo before it is built"
sow: POMAR-SOW-03 (§35.2, §37.2, §38)
---

# DESIGN-01 — the attempt record that gold's status App trusts

QUESTION: how does a Pomar attempt's result reach R-36i's status App, so that the App can post gold's required check only for a real, unaltered result about the batch head's exact commit, when Pomar runs on the MacBook and the status App's key lives on matormini?

## Ground (what is read, not assumed)

- **R-36i** (R-36 amendment 1): gold's required `ci/zeo/*` check is posted by one status-only App owned by `rodriveracom`. It reads "the CI system's own record … once Pomar runs CI, Pomar's attempt ledger", and **never** a status or check on a fork, "because a role could have written one". Its key lives on matormini.
- **r11 §6** fixes the record's minimum and the App's rule.
  - **Minimum fields:**
    - the golden repository, the fork, and the full pinned SHA;
    - the gate command, and a hash of the gate's definition;
    - the image, kernel and `vminit` digests;
    - the exit code, the terminal state, and any host condition;
    - the start and end times.
  - **Access:** exposed **read-only** to the status App, through an interface that cannot write to Pomar.
  - **The App's rule:** green only for `exited 0`, no host condition, and a commit equal to the batch head.
- **What the table records today** (`internal/manager/table.go` on `main` @ `83509d29`):
  - **Already there:** attempt id, command, state, exit code, host condition, created and ended, class, the pinned source (mirror, ref, SHA, git), goproxy, and peaks.
  - **Only in the manager's configuration, not the entry:** the image, kernel and `vminit` digests, and the package set (#12).
  - **Missing:** golden repository, fork, and a gate-definition hash.
  - **Mutable:** the table is rewritten on every save, and the manager holds the lock.
- **The source already binds most of the gate's definition.** The attempt runs the tree of the pinned SHA (a git bundle checked out detached, `make verify` inside it: §36, §38). The `Makefile` and the scripts it calls are part of that tree, so the SHA binds them.
  - **Not bound by the SHA:** the command line (`make verify` versus another target), the job environment (image digest, package set, the guest's `GOPROXY`, uid, caps) and the gate's `RELEASE_BASE`. Those must be in the record themselves. Woodpecker's pipeline, for comparison, sets `RELEASE_BASE=HEAD^1` on `main` (§38.1).
- **Transport today:** nothing goes from matormini to the MacBook. §3b (addendum 4) allows "access from matormini … only when the ZEO-RT integration SOW rules it, with a key created on matormini for that purpose, restricted in `authorized_keys`". Pomar has no GitHub identity of its own yet; under R-36c it will act through a role App on `matorclawson`'s forks.

## The record (common to every approach)

At an attempt's end, the manager writes one **result document**, once, into the attempt's record: `result.json`, mode 0400, never rewritten. Canonical JSON with sorted keys:

| Field | Source |
|---|---|
| `schema`, `pomar_version` | constants |
| `attempt`, `host` | attempt id; a host id that is not a host name (the fingerprint of the result key below, so the public code carries nothing private) |
| `repo`, `fork`, `sha` | golden `owner/name`, fork `owner/name` (from the mirror's remote once mirrors point at forks: R-36b), the full pinned SHA |
| `ref`, `git`, `release_base` | the requested ref; bundle or tree; the base ref given to the job, if any |
| `command`, `command_sha256` | the argv, and the sha256 of its canonical JSON |
| `env` | the job environment Pomar set (`GOPROXY`, `HOME`, uid/gid), never the image's own |
| `image_digest`, `image_arm64`, `package_set`, `kernel_sha256`, `vminit_digest` | the pins in force for this attempt, copied into the entry at admission instead of read from configuration afterwards |
| `class` | name, caps, overhead, disk peak, and the concurrency limit in force |
| `state`, `exit_code`, `host_condition`, `reason` | the terminal entry |
| `created`, `ended` | UTC |
| `peaks` | informational; not part of the decision |

**The decision a reader makes, fixed here and not left to each reader:** `green = state == "exited" && exit_code == 0 && host_condition == "" && sha == batch_head && command_sha256 == the configured gate's hash`. The last clause is new: it stops a green `make test` from satisfying a check that requires `make verify`.

APPROACHES:

- name: A — signed result, transport-agnostic
  evidence: |
    - **At the end of an attempt,** the manager signs `result.json` with an ed25519 key generated on the MacBook, in the data root, mode 0400, never copied (§3b: keys are created where they are used). It writes `result.json.sig` beside it.
    - **The status App holds only the public key**, handed over by the operator as a public artefact.
    - **Transport can then be anything that moves bytes,** because integrity comes from the signature, not the channel. For example:
      - the records batch that already carries evidence to gold (R-36f);
      - a push of the pair to a `ci-results` ref on the fork by Pomar's role App;
      - an rsync pull by matormini.
    - A role App that writes to that ref could delete or withhold a result, **but not forge one.** R-36i's worry is forgery, and the signature answers it.
    - **Cost measured in code today:** Go's `crypto/ed25519` is in the standard library, so there is no new dependency. The canonical-JSON writer is about 40 lines.
  tradeoff: |
    - **A new key on the MacBook.** It must be generated on the host (an operator-visible act; a runbook step), and its rotation must be designed.
    - **Revocation** is by publishing a new public key to the status App.
    - **Withholding** (a result not delivered) shows up as a missing check, which blocks the merge. That is safe, but it needs an alert.
- name: B — read-only query endpoint on the MacBook, pulled from matormini
  evidence: |
    - **The endpoint:** the manager serves `GET /v1/results/{sha}` only, on a separate Unix socket that no write route shares.
    - **Access from matormini:** over ssh, with a key created on matormini and restricted in `authorized_keys` to `command="pomar result-read",no-pty,no-port-forwarding` (the §3b shape).
    - **Trust** comes from the channel: only that key can run only that command, and the command cannot write.
    - **Cost:** no signing key; one forced command.
  tradeoff: |
    - It needs **inbound access from matormini**, which §3b allows only when the ZEO-RT integration SOW rules it.
    - **The result's integrity rests on the MacBook's filesystem and on `rodbot`:** anything running as `rodbot` (the stream itself) could rewrite `result.json` before it is read. R-36i's point is that the result must not be forgeable by an automated role, and the stream is one.
    - If the MacBook is offline, gold's check waits.
- name: C — the status App runs on the MacBook
  evidence: |
    - **Move the status App's key and job to the MacBook.** It reads `result.json` locally through a read-only interface: a separate user in the `rodbot` group with a read-only socket.
    - **No cross-host transport.**
  tradeoff: |
    - It **contradicts R-36i's named device** for that key (matormini).
    - It **puts a gold-writing credential on the same machine as the automated stream** R-36 separates it from.
    - It would need its own ruling.

**The stream's recommendation, for the elders to rule:**
- **A**, the signed result: it meets R-36i's forgery concern without new inbound access and without moving a gold credential.
- **Carried by the records batch or a fork ref,** whichever R-36's rollout gives Pomar first.
- **B's forced-command pull** can be added later as a faster channel; it does not replace the signature.

## Changes in Pomar code either way (P-C, each through a PR)

1. **Admission copies the pins into the entry:** image, arm64 manifest, package set, kernel sha256, `vminit`, and class. The record then states what the attempt ran, not what the manager runs now.
2. **Git sources record `release_base`,** and the job environment Pomar sets is recorded.
3. **A terminal attempt writes `result.json` once** (mode 0400; `finish` refuses to rewrite it) and, under A, its signature.
4. **The record's fields go to the attempt-records budget.** A result is evicted only with its record, and the eviction note stays in the ledger.

NOT DECIDING HERE:
- the transport's authorisation from matormini, which belongs to the ZEO-RT integration SOW;
- the status App's implementation, which belongs to the steward under R-36;
- the ed25519 key's rotation period and the operator's runbook for it (after A is chosen);
- any change to R-36i's rule itself; this memo implements r11 §6's rule and adds only the `command_sha256` clause, which the elders may strike.
