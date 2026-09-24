# One remaining action: trusted maintainer publication and draft handoff

## Current authority check — publication pending

Read-only reinspection at 2026-09-18T23:53:46Z confirms the recorded incumbent is
still profrod-principal / 325801611, session principal-claude-successor-20260915.
The configured succession daemon still names the inspected authority root.
Canonical epoch-2 binding binding_1f89c10fd7e93f44079d is unchanged and expired at
2026-09-16T21:16:27Z. Its only later endpoint renewal expired at
2026-09-17T09:16:27.794885Z. No successor Principal binding was found in that root
or the inspected operating/production binding-event directories. Epoch 1 is
superseded and cannot be used as an unexpired fallback. The relay's active label
is not current authority. No currently valid delegated publishing session has
been established. Do not dispatch this handoff to that expired session as if it
were operational; Rod must identify a valid authorized custodian/executor through
an existing supported route. This handoff does not authorize binding repair.

Responsibilities differ: the isolated worker executes the complete gate; the
trusted local-CI controller retains its signing key and issues the bound receipt;
the authorized publishing maintainer verifies that receipt and runs zeo publish;
the independently authenticated matorclawson contributor can then open the draft.
The development VM can produce development test results, but is not by itself an
admitted receipt issuer. No receipt or signing key was generated or accessed.

The old validation-runtime-v17 plan is not usable for c2cfbfd: it invokes uv sync
and refers to an old checkout. A bounded census of 112 historical plans found
only three non-uv verify-go plans, which are not full make verify. The observed
Woodpecker server plans target the organization repository, not this snapshot.
The custodian must identify/admit the appropriate complete Go gate through its
existing plan mechanism, not reuse those incompatible or partial plans. These
facts are retained in custodian-current-readback.json and gate-plan-census.json.

Snapshot completeness is documented in snapshot-completeness.json: all build/test
inputs are retained by static inspection. Three Markdown links point to excluded
explanatory venue/admission/prerequisite documents; none is a build or test input.
Native administrator scripts intentionally still require external reviewed config,
keys, installed artifacts and custody records. No exact-snapshot full gate is
claimed. Snapshot SHA and original history remain unchanged.

The principal/architect-operator-reliability-20260919 destination is the existing
maintainer publication namespace, not a contributor's organizational-seat claim.
Its accepted shape establishes compatibility only, not live execution authority.
Remote ref and PR remained absent in the latest authenticated readback.

Requested executor: the incumbent trusted publishing maintainer, historically
Principal (`profrod-principal`, GitHub subject 325801611), acting under the
Operator's publication-only direction of 19 September. Verify actual current
custody before using the route. The independent contributor remains
`matorclawson` (261499607); no seat impersonation or credential borrowing.

**Action:** run the existing exact-source signed verification and `zeo publish`
route for the publication commit below, on the maintainer-owned review ref;
return its receipt and remote readback so the scoped contributor can create the
prepared draft PR. This uses the existing publisher. No policy change, merge,
deployment, qualification signing, branch rename or history rewrite is requested.

## Fixed source and destination

| Field | Value |
| --- | --- |
| Original development branch | `codex/architect-operator-reliability-20260916` |
| Original HEAD, unchanged | `eab2b32b1b46989eee514de90f52275e72d21145` |
| Publication source | `c2cfbfd129a3d59ff8ac8b015b14d1f19ea507fd` |
| Publication local branch | `codex/architect-publication-20260919` |
| Base / last preserved development ancestor | `df65a6c714497e45f1b7b7ed8f25824173de0caa` |
| Repository | `rodriveracom/zero-employee`, private, ID 1328057021 / `R_kgDOTyiKvQ` |
| Destination | `https://github.com/rodriveracom/zero-employee.git` |
| Maintainer review ref | `refs/heads/principal/architect-operator-reliability-20260919` |
| Expected destination preimage | Absent at 2026-09-18T23:34:39Z; recheck before effect |
| PR base | `main` |
| Draft PR title | `Architect interaction and fenced recovery of commissioned work` |
| PR body | `draft-pr.md` beside this file |
| Source checkout | `review-source` beside this file; clean committed tree |
| Transfer bundle | `publication.bundle` beside this file |
| Bundle SHA256 | `4f01ca509a2bf23344815b397ffd621e1ece5f5911e451de7808c43203e9e404` |

The publication ref names the maintainer's act, not an assumed contributor seat.
The active development branch and worktree are unchanged. This newly created
publication snapshot has base as its sole parent; it does not reach the original
198 private development commits. It is an aggregate privacy projection, not a
rewrite of local or shared history. Do not merge the original branch into it:
that would reintroduce the withheld records.

## Inventory and disclosure review

Original outgoing scope: 198 unpublished commits, 792 changed paths,
56,044 added / 289 deleted lines. Historical scan covered 1,292 blob versions,
18,199,677 uncompressed bytes. Largest blob was 174,258 bytes; no blob exceeded
1 MiB. Key-marker hits were negative fixtures; the credential-like hit was a Go
field assignment. No token payload or raw mailbox record was identified.

Publication scope: 289 changed paths, 31,475 added / 289 deleted lines. All 234
changed code/schema/release paths, all 47 administrative scripts and seven
technical documents are object-ID identical to original HEAD. One new publication
review document records provenance, validation and six dependent review slices.
The publication's new reachable commit count is one; excluded paths are absent.

504 operational-evidence/custody-document paths are held locally. This includes
unrelated workspace inventory, runtime observations, raw logs and operational
handoffs. Original evidence and original history are retained unchanged in
`original-private.bundle` and the original worktree. **Do not upload that bundle,
the entire packet directory, held-evidence manifest or raw scan reports.**
Only `publication.bundle`, its source tree and the prepared draft body are forge
publication inputs. Administrative scripts retain necessary exact machine and
artifact pins, without credentials; these are historical controlled procedures,
not newly authorized executable steps.

Detailed local inventories: `unpublished-commits.tsv`, `outgoing-files.tsv`,
`publication-files.tsv`, `publication-included-paths.txt`,
`held-evidence-manifest.json`, `scan-summary.json`, `scan-findings.json` and
`projection-verification.json`. They are private review aids, not PR attachments.

## Why this session cannot perform the remaining operation

Live scoped GitHub identity is matorclawson / 261499607, with push=true but
maintain=false/admin=false. Origin was freshly fetched; main is still the base
above. There is no upstream for the original branch and neither the original ref
nor selected destination exists remotely. Open PR #131 is unrelated; there is no
commission PR. Read-only API results are retained in `remote-facts.json`.

The local `.githooks/pre-push` unconditionally refuses direct publication and
requires signed exact-source verification through `zeo publish`. Current main and
open PR #131 retain that publisher contract. `cmd/zeo/publish.go` assigns its
invocation to Principal; `internal/publish/publish.go` accepts maintainer seat
ref prefixes and requires signed PASSED/0 bound to exact source, plan and log.
The prepared principal ref satisfies its existing shape. Thus the old independent
branch-name issue does not require a publisher policy change for this handoff.

The proven installed publisher was rehashed and remains:

`/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/publisher-binary-b9dc578-v1/zeo`

SHA256 `8d6290cf2067483b32c612073f2a881ce058411c593bc1d95ef06cb4a5c095d0`.
Its separate checkout remains
`/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/publisher-owned-v1/repository.git`
and resolves origin to the intended HTTPS URL. Neither was modified or invoked
for a write. It has no verify-only flag; do not run it as a capability probe.

The concrete missing inputs are **the trusted maintainer executor and its signed
exact-source full-gate receipt for c2cfbfd**. Existing development logs for
730ff9b are not that receipt. This session does not possess or fabricate the
custodian's plan/key/receipt authorization. It did not try a raw push, GitHub
Git-data API write, hook override or borrowed seat credential.

## Required checks and supported publication operation

1. Verify the publication bundle digest, source HEAD and clean tree. Import it
   into the existing qualified verification route without candidate access to
   forge or signing credentials. Keep all fixed venue/resource constraints.
2. Independently select the existing complete full-gate plan and pinned digest.
   Run `make verify RELEASE_BASE=df65a6c714497e45f1b7b7ed8f25824173de0caa`
   on exact c2cfbfd in the isolated worker, including governance, formatting,
   race/vet, release fragments, host-safety and full no-Python content checks.
   Preserve failed checks; do not exempt withheld evidence or repair the snapshot
   without issuing a new exact source. Obtain the controller's signed PASSED/0
   receipt with source bundle, plan and original log bindings.
3. Recheck the publisher digest, destination, actual maintainer identity and ref
   preimage. Use its existing `zeo publish` operation with the following fixed
   arguments plus the trusted gate outputs. Do not run a second publisher after
   an uncertain response; reconcile the actual ref first.

```text
zeo publish
  --runtime-root <trusted controller's existing receipt store>
  --required-plan <independently selected full-gate plan ID>
  --required-plan-digest <that plan's trusted pinned digest>
  --id <new signed exact-c2cfbfd request/receipt ID>
  --sha c2cfbfd129a3d59ff8ac8b015b14d1f19ea507fd
  --ref refs/heads/principal/architect-operator-reliability-20260919
  --repository-path <clean exact-c2cfbfd source checkout>
  --publisher-checkout-path /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/publisher-owned-v1/repository.git
  --remote origin
  --allowed-repository rodriveracom/zero-employee
  --allowed-push-url https://github.com/rodriveracom/zero-employee.git
  <custodian-controlled credential arguments from the accepted route>
```

Bracketed values are explicitly missing trusted gate outputs, not supplied
defaults or permission to use an ancestor receipt. The accepted route is
documented in `docs/migration/go-only-review-branch-publisher-route-20260911-v1.md`.
Its legacy plan compatibility must hold; do not strip newer signed-plan fields.
No new publication approval system or infrastructure is requested.

Main's active ruleset requires ci/zeo/runtime and ci/zeo/runtime-native (integration
4796237) and one PR approval. Those controls stay intact. Native diagnostic,
native containment qualification and live activation remain separate and
incomplete; this draft is not a request to merge or waive native checks.

## Completion and draft PR

Publication succeeds only with a supported publisher acknowledgement and fresh
remote readback of the exact target SHA. Record actual actor and receipt identity.
If the ref has advanced, retain observations and do not overwrite it. Do not force
push, rename any worktree or run the administrator diagnostics.

After remote readback, the scoped matorclawson contributor creates the draft using:

```sh
env -u GH_TOKEN -u GITHUB_TOKEN -u GH_ENTERPRISE_TOKEN -u GITHUB_ENTERPRISE_TOKEN \
  GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1 \
  /opt/homebrew/bin/gh pr create --repo rodriveracom/zero-employee --draft \
  --base main --head principal/architect-operator-reliability-20260919 \
  --title 'Architect interaction and fenced recovery of commissioned work' \
  --body-file /Users/rodbot/.local/share/zeo-independent/architect-20260916/publication-eab2b32-20260919/draft-pr.md
```

First recheck `gh api user` is subject 261499607 and inspect existing PRs for this
exact head to avoid duplicates. After an uncertain creation response, inspect
before retrying. Return remote SHA and draft URL. Subsequent tested increments
may use the same maintainer publication route under the Operator's standing
authorization; each checkpoint must include local HEAD, remote HEAD and PR URL.

Current status: original HEAD eab2b32, publication HEAD c2cfbfd; remote HEAD absent,
PR URL absent. All 198 original commission commits and the one publication
projection remain local. This handoff is ready for the missing maintainer action;
it is not represented as remote preservation completed.
