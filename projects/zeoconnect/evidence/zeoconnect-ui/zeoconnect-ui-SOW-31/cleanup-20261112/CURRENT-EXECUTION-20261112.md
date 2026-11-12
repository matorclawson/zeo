**Created:** 2026-11-12 · **Last-updated:** 2026-11-12 · **Status:** WORKING

# UI31 — junk versus gold execution checkpoint, 12 November

Seat: zeoconnect-ui generation1. Actor/provider: resumed Codex subscription session. sow: zeoconnect-ui-SOW-31. Evidence cutoff: 2026-11-12T07:07:10.351723+00:00. Ownership table names ZEOconnect seats; actions restricted to UI-owned refs and worktrees. Other seats' refs and open PRs were inventoried as shared context, never changed.

## Actual result

Deleted **9 refs:3 local and6 on the private matorclawson/zeoconnect fork**. Every successful deletion has exact-tip evidence and external/local readback in deleted-branches.json, correction2-local-attempts.json and fork-deletion-attempts.json. Original live checkout af3007d was preserved. No folder, stash, ignored file, image/font/asset, other-owner ref, fork main, shared history or production service was deleted or changed. No source PR was opened; no full gate, PG venue, merge, installation or consumer acceptance is claimed.

| Kind | Deleted ref | Exact tip |
|---|---|---|
| local | refs/heads/zeoconnect-ui/approval-review-followups-20261020 | f74529496083ee72895a948debdaf2ba2d362ef2 |
| local | refs/heads/zeoconnect-ui/organization-pages-20261017 | 0d7c211f4f3e95fbe183896c84c85c48b7aae5a7 |
| local | refs/heads/zeoconnect-ui/ux-audit-20261017 | 31499d357047ae07a46fafdbe8c3ffd224ef4b2c |
| fork | refs/heads/cleanup/rescue-20261106-ui-organizations | db5d1b7d53c12c85b0c56f6416da615878393051 |
| fork | refs/heads/cleanup/rescue-20261106-ui-organizations-reviewed | 26da14c7c19933c2955792a575e349f5b77880d3 |
| fork | refs/heads/zeoconnect-ui/pr168-additive-repair-20261020 | 829890e6d1cd9778c271b4789cc436b9ba817ee2 |
| fork | refs/heads/zeoconnect-ui/revoke-only-20261017 | 182f30ded8eaa3168c1f11fea733f2330c4e9a41 |
| fork | refs/heads/zeoconnect-ui/runner-fixture-documents-20261103 | 9f3f7d0e76865cef96d7b9a2059ff6f16a0a0cb4 |
| fork | refs/heads/zeoconnect-ui/status-clarity-20261021 | 7a1d1128b652b6b5de2ebf672c88b71edeed602c |

## Inventory and classification

Gold main was freshly fetched from rodriveracom as532b97c5cd2a5d8a3085aef5fe18522f6b546af3. This checkout calls gold `upstream`, and the private fork `origin`; comparisons used canonical gold, never stale fork main. No fork-main push was attempted. Inventory Git reads set GIT_NO_LAZY_FETCH=1 and GIT_OPTIONAL_LOCKS=0.

Initial source inventory:23 local branches,1 checked-out live worktree,0 stashes,0 untracked folders, one ignored .coverage file1216512bytes retained in the live checkout. Initial SSH fork census123 refs,19 UI-owned; a later GraphQL observation had116 total refs because seven other-owner names were absent from that observation (no attribution inferred). All19 owned names agreed. Branch dates/content/ancestry and registration are recorded in local-inventory.json, classification.json, remote-inventory.json, remote-ref-dates.json and own-work-register.json. Six dates absent from the local object cache were outside UI ownership; GraphQL metadata supplies the later-snapshot dates. No per-branch REST crawl.

After execution:21 local source branches including main,9 registered LIVE names (old preserved work plus new current source),11 non-live local refs in the operator TSV.13 UI-owned fork refs remain registered and untouched; other owners' fork refs remain outside UI action. Two registered clean worktrees now exist: original live checkout and isolated current gold worktree. No linked worktree was removed.

Shared org records: fork504 refs, gold96 observed by SSH. UI owns only records/zeoconnect-ui at016064415d34a5c2c56f9f92023666a0ce4c5468, dated2026-11-05T12:28:08Z, registered and retained LIVE; no own open records PR (complete exact-head GraphQL search). No own org checkout, branch deletion or shared main mutation. Earlier historical carry [org PR2179](https://github.com/rodriveracom/org-zeroemployeeorg/pull/2179) remains integrated; it does not publish this current checkpoint.

Old non-live refs are retained in the verified bundle; seven redundant local aliases have zero commits outside named registered keeper histories. Three old patch-equivalent histories have no '+' lines against gold; one is merge-only with an empty combined merge-resolution diff. They are superseded historical material, not new feature PR commitments. Eleven local refs are proposed only through the operator route; registered names and current work are excluded. Existing source's14 preservation/current register rows were not silently closed to bypass safety checks; new current source was registered separately.

## Governing corrections, custody and refused operations

Operator12Nov grants self-deletion of ancestry-proved merged refs. Architect msg-architect-architect-zeoconnect-ui-junkgold-clarify-20261112 additionally permits content equivalence, verified bundle custody for fork refs and archival of old work not planned for a PR this week. Correction2 msg-architect-architect-zeoconnect-ui-junkgold-correction2-20261112 retracts fork-main pushing, preserves refusals and supplies DELETE-REFS.tsv as the operator route. Both p2 messages were read without courtesy replies.

One full-history bundle outside the code folder protects41 owned/default ref names and every proposed/deleted fork tip: `/Volumes/ZeoWorkCS/zeo-evidence/zeoconnect-ui/cleanup-20261112/zeoconnect-owned-tips.bundle`,5530149bytes, SHA256 `b5dec6298834881d2b698e733f81e1e8e32cf02faad9d0a5b3383f979e414beb`. `git bundle verify` exit0; `git bundle list-heads` matched all expected named tips. Manifest: bundle-manifest.json. This archive is custody, not qualification or live adoption.

`git branch -d` refused home-approvals-20261020 at97b7383cae5dcdec816221fe70af527c9e79c351 because its stale tracking ref upstream/pr-200 lacks it, despite ancestry to gold and HEAD. No retry, -D, tracking change, update-ref workaround or permission-change request followed. The initial batch stopped; Architect was told. After correction2, independent ancestry-proved deletions resumed, not the refused ref.

An earlier custom17-alias proposal failed a read-only registration guard. It was withdrawn, never applied or weakened; the seven registered names remain protected. No custom guarded folder-delete line is active.

Standard **DELETE-REFS.tsv is ready:11 local rows**, exact required6-column header, expected40-hex tips and verified bundle pins; SHA256 `04c04b4b9a956db9e95499708d9d9a5e6c184313692e955a952ece03e6ffba80`. No current, checked-out, main or registered name appears. Architect/operator must execute its own expected-tip leased line; UI will not retry the refused operation. Manifest and withdrawn guard evidence remain for audit.

## Gold advanced during this cycle

Prepared and registered isolated worktree `/Volumes/ZeoWorkCS/zeoconnect-ui/worktrees/cleanup-gold-20261112` from current gold. Replayed the already-authorised members/activity accessibility and runner fixture/read-owner changes without conflict. Ordinary local branch `zeoconnect-ui/cleanup-gold-20261112`, head `f26b8283d0d4f2836b93e8e53629dc240342b7e3`, tree `6145028abc6a633cc6196c0e40dc6abb16e6f996`, clean.11files, patch38922bytes, SHA256 `05a3ff61f24584945190aa338f42099509d54c774f789523e59ef074e3328182`. `git diff --check` exit0. The new additive SQL remains byte-identical to the reviewed34-line body, SHA256 `0ca1bf8e058f71b6aafd9458d47b6a35f09dce73af7e3c1fa6cb680fd6179cf0`. It sorts after all migrations currently on this base. No applied migration or old receipt was edited/relabelled; a fresh PG17 receipt is still mandatory.

No ordinary branch push/PR was attempted without qualification. Original logical changes remain in the verified bundle at9bb5505/af3007d and in the previously verified [private fork backup](https://github.com/matorclawson/zeoconnect/commit/af3007da84073125a3b749298cfddacf32f24231). New derived worktree is registered and exact patch/source pins are saved in current-gold-source.json and current-gold-source.patch.

## Exact remaining blockers and continuation

ENG preflight failed before any remote execution: SSH alias ENG-UK resolves to userrodbot, hostnameeng-uk; SSH exit255: "Could not resolve hostname eng-uk: nodename nor servname provided, or not known". Existing Tailscale CLI status exit1: "failed to connect to local Tailscale service; is Tailscale running?" No service start, installation, alternate identity, credential read or gate job. Runtime owns supported transport recovery; Scheduler/Runtime must supply the current owning full-gate/cache/PG17 route for existing case sched-ui31-af3007d-existing-cleanup-gate-route-20261109. Prior referral to zeoarchitect development was explicitly rejected as the wrong owner (ans_86e46b1ade5ad466); corrected ask went to zeo-rt-sched. No handback loop or duplicate gate requested. Native transport evidence is saved in native-transport-blocker.json.

First report was stored to Architect06:48Z, before08:30Z. Corrected TSV packet is being delivered before08:30Z. Next2-hour report due08:48Z. Completion-event wake was requested in the existing gate case; no registration acknowledgement, native job or timed wake is yet claimed. Current action is continuing this cleanup/gold cycle; if transport remains unavailable, preserve source and await owning completion event. Repo is **not yet clean**: operator refs and qualification remain.

| Work item | Delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Source junk refs |9 deleted and read back|Exact-tip deletion logs; verified bundle|Operator processes11local TSV rows; registered work retained|Architect/operator|
| Current gold |Refreshed coherent source, clean; not qualified|f26b8283/current-gold-source.json; diff check0|Full make verify and fresh PG17 venue, then both readers, Architect signature, zeomerger|UI31; Runtime transport, Scheduler route|
| Org UI records |Registered branch retained; historical carry integrated|records-own-inventory.json; PR2179|Publish this current checkpoint through established receiving path|Ledger/Root receiving|
| Live host/work |Preserved|Two registered clean worktrees; no stashes; coverage retained|No deletion or service change|UI31/Runtime ownership|
