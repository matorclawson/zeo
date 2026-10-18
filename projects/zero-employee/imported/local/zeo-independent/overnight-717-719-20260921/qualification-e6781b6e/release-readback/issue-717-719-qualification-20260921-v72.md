# #717/#719 private-history evidence qualification

Published head e6781b6ecc1b4ff48f2e0214059622850438dd51, base9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, in https://github.com/rodriveracom/zero-employee/pull/138.

The organization store now offers non-mutating private-history evidence readers for ownership and bindings. Ownership evidence verifies canonical private records, contiguous epochs, exact claim identity and predecessor/state transitions across the whole retained chain before returning the head and a digest. Legacy ownership is explicitly marked and cannot invent missing seat or packet attribution; missing or ambiguous predecessors refuse. The reader streams claims in bounded batches.

Binding evidence verifies private canonical event files, exact filename/event identity and same-seat supersession/epoch continuity before returning the existing deterministic binding projection and a digest bound to the project and complete retained event set. Revoked or expired bindings remain visible as data. Binding-history processing retains its existing linear memory/time cost.

Both APIs require the caller's existing locks for a stable view, create no locks and perform no quarantine, repair or projection writes. They prove retained bytes and structural lineage, not external historical authorization, live endpoint/process custody or current permission. Existing mutation paths preserve their compatibility behavior.

The first gate rejected positive fixtures whose roots were not explicitly private. Corrected fixtures use canonical0700 roots and include a0755-root refusal case for both APIs; the production guard remains unchanged. Tests cover corruption outside the returned head, missing predecessors, wrong identity/key/epoch, cross-seat supersession, filename aliases, unsafe file modes, symlinks, hardlinks, public directories, cancellation, empty reads, legacy origin and absence of read-side mutations.

Full isolated zeoci qualification PASSED from 2026-09-22T12:21:20.762909Z to12:38:47.340994Z. Request e35984717f228695e94659c55e714a9da81b29f7e390bd80d899a34b44f509aa; plan ci-review-e6781b6e-v1; plan digest9e87348885d6c4198758f6bb2b2e2287189fe1ecbaa0c168d25fa08c913448a4. Source SHA256fc3cfc0ac3a04a03cc773939dc95dfbeaeb67cc6354f6a3d7c4f5e2497bdad9f. Signed output28967bytes, SHA256b4d0c46ee378a40204134b7a51e120140aef50cb55f9c8570d9bc455f16c4783.

Focused ledger/audit/history suite27.677s, actual managed socket7.830s, organization evidence/inspection/review suite8.472s; all other focused and repeated ruling tests passed. Thirteen race packages, six Darwin cross-compiles and make verify GREEN passed. Cross-compilation does not establish native execution acceptance.

Qualified signed-receipt readback and source/output digest and byte count matched. External retained-e3598471/guest.tar.gz SHA25627858ea9ffbbfcf0855d65deb628446008405c24be551e36c568fbf7db98f4b8: source matches, outcome0, worker28387bytes is exactly the signed output suffix. Preflight capacity, synchronized clock and pinned CLI/worker/image matched. Post12:39:19Z clock synchronized, guest agent lacks CAP_SYS_TIME, no running containers. Qualified retirement completed12:39:37.705769Z.

Receipt-bound PUBLISHED sha256:85307c4367f0e80384259eaf5467cba9d7b130b1a286f9c63e58931b8cb16408. Independent GitHub ref readback matches exact head. Authenticated Woodpecker94 is RUNNING for this head; GitHub reports pending:
https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/94/1
No terminal provider success or current-head runtime App attestation is claimed here. Prior head2f951872 completed provider93 SUCCESS; that separate result and failed ff05b4b6 fixture evidence are retained in v71. No retries or provider administration occurred.

Both issues remain incomplete. Admitted blocked/project queries, current actor/endpoint policy and full lifecycle projection/CLI/UI, scheduled distillation/boot/doctrine/mirror, production review integration, live settlement/correction/time/pricing/panels/retries and native/recovery/operator acceptance remain. The reviewed lifecycle lock order prohibits recursive provider/lifecycle admission inside the existing ledger read callback; the next-actor census must not promote historical bindings into live process authority. No merge, production activation or reserved operator act occurred.

## gate-plan.json

```text
{
  "check_name": "ci/zeo/runtime",
  "colima": {
    "path": "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima",
    "sha256": "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf"
  },
  "commands": [
    "mkdir -m 0777 /tmp/zeo-publication",
    "chown -R nobody:$(id -g nobody) /woodpecker/src",
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run \"TestReadSetAudit|TestReadAudit|TestRulingReadAudit|TestLaneInventory|TestHistorical|TestLearning|TestLaneQuery|TestLaneStateObservation|TestRecordedStateReason\" -count=1; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run \"TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement\" -count=1; go test -race ./internal/lifecycle -run \"TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure\" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run \"TestBindingEvidence|TestOwnershipEvidence|TestOwnershipInspection|TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission\" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./cmd/zeo -run TestReviewSettlementConfiguration -count=1; go test -race ./internal/service -run \"TestReviewSource|TestReviewSettlement\" -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run \"TestPreparedTransaction|TestRuling|TestTransactionIdentity\" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run \"TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket\" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-e6781b6e-v1",
  "image": "sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a",
  "profile": "zeoci",
  "repository": "rodriveracom/zero-employee",
  "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-review-reliability-20260921",
  "schema": "zeo.ci-plan/v1",
  "timeout_seconds": 1800,
  "worker_binary": ".local/bin/woodpecker-cli",
  "worker_sha256": "576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6"
}

```

## request.json

```text
{"schema":"zeo.ci-request/v1","id":"e35984717f228695e94659c55e714a9da81b29f7e390bd80d899a34b44f509aa","plan_id":"ci-review-e6781b6e-v1","plan_digest":"9e87348885d6c4198758f6bb2b2e2287189fe1ecbaa0c168d25fa08c913448a4","repository":"rodriveracom/zero-employee","head_sha":"e6781b6ecc1b4ff48f2e0214059622850438dd51","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"fc3cfc0ac3a04a03cc773939dc95dfbeaeb67cc6354f6a3d7c4f5e2497bdad9f","generation":"ledgerprivatefixtures1","created_at":"2026-09-22T12:20:54.069777Z"}

```

## receipt.json

```text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"e35984717f228695e94659c55e714a9da81b29f7e390bd80d899a34b44f509aa","plan_id":"ci-review-e6781b6e-v1","plan_digest":"9e87348885d6c4198758f6bb2b2e2287189fe1ecbaa0c168d25fa08c913448a4","repository":"rodriveracom/zero-employee","head_sha":"e6781b6ecc1b4ff48f2e0214059622850438dd51","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"fc3cfc0ac3a04a03cc773939dc95dfbeaeb67cc6354f6a3d7c4f5e2497bdad9f","generation":"ledgerprivatefixtures1","created_at":"2026-09-22T12:20:54.069777Z"},"plan_digest":"9e87348885d6c4198758f6bb2b2e2287189fe1ecbaa0c168d25fa08c913448a4","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-22T12:21:20.762909Z","completed_at":"2026-09-22T12:38:47.340994Z","log_digest":"b4d0c46ee378a40204134b7a51e120140aef50cb55f9c8570d9bc455f16c4783","log_bytes":28967,"signature":"+kqDLppcYxSeeA3FBHOI40Hd7LYH/aLrN3woA1h+ahCx9kA2jdddkMkAIw8anTGj2N2mvvIMd/8NldpcnnmyCA=="}
```

## preflight.txt

```text
Tue Sep 22 12:20:41 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17889716   1315148  94% /
/dev/vdb1       40971488 15177496  23680560  40% /var/lib/docker
576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6  /home/rodbot.guest/.local/bin/woodpecker-cli
sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a

```

## host-capacity.txt

```text
Filesystem   1024-blocks      Used Available Capacity iused      ifree %iused  Mounted on
/dev/disk3s5   482797652 452657556   6520684    99% 4003602   65206840    6%   /System/Volumes/Data
/dev/disk4s1   976760032 433012988 543747044    45% 3671479 4291295800    0%   /Volumes/AIPEMedia1

```

## post-clock.txt

```text
Tue Sep 22 12:39:19 UTC 2026
NTPSynchronized=yes
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17972456   1232408  94% /
/dev/vdb1       40971488 15177508  23680548  40% /var/lib/docker

```

## archive.sha256

```text
27858ea9ffbbfcf0855d65deb628446008405c24be551e36c568fbf7db98f4b8  /Volumes/AIPEMedia1/zeo-independent/overnight-717-719-20260921/retained-e3598471/guest.tar.gz

```

## retirement.json

```text
{"request_id":"e35984717f228695e94659c55e714a9da81b29f7e390bd80d899a34b44f509aa","receipt_digest":"85307c4367f0e80384259eaf5467cba9d7b130b1a286f9c63e58931b8cb16408","retired_at":"2026-09-22T12:39:37.705769Z","retirement_helper":{"binary":"/home/rodbot.guest/.local/lib/zeo-ci-guest/7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455/zeo-ci-guest","sha256":"7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455"}}

```

## publication.json

```text
{"receipt_digest":"sha256:85307c4367f0e80384259eaf5467cba9d7b130b1a286f9c63e58931b8cb16408","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"e35984717f228695e94659c55e714a9da81b29f7e390bd80d899a34b44f509aa","sha":"e6781b6ecc1b4ff48f2e0214059622850438dd51","state":"PUBLISHED"}

```

## remote-ref.json

```text
{"ref":"refs/heads/principal/ci-review-reliability-20260921","node_id":"REF_kwDOTyiKvdoAM3JlZnMvaGVhZHMvcHJpbmNpcGFsL2NpLXJldmlldy1yZWxpYWJpbGl0eS0yMDI2MDkyMQ","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/ci-review-reliability-20260921","object":{"sha":"e6781b6ecc1b4ff48f2e0214059622850438dd51","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/e6781b6ecc1b4ff48f2e0214059622850438dd51"}}
```

## github-status-published.json

```text
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/e6781b6ecc1b4ff48f2e0214059622850438dd51","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54663793742,"node_id":"SC_kwDOTyiKvc8AAAAMujdMTg","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/94/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-22T12:40:21Z","updated_at":"2026-09-22T12:40:21Z"}],"sha":"e6781b6ecc1b4ff48f2e0214059622850438dd51","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/e6781b6ecc1b4ff48f2e0214059622850438dd51","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/e6781b6ecc1b4ff48f2e0214059622850438dd51/status"}
```

## source-delta.patch

```text
diff --git a/docs/work-ledger-lane-query.md b/docs/work-ledger-lane-query.md
index 9c7e8b10..8bdf1c22 100644
--- a/docs/work-ledger-lane-query.md
+++ b/docs/work-ledger-lane-query.md
@@ -103,3 +103,32 @@ This diagnostic census does not establish private record custody, complete
 claim ancestry or permission to act. A stable actor observation still needs the
 existing ownership lock and independent canonical admission/endpoint checks.
 Legacy markers cannot supply missing packet or seat attribution.
+
+ReadOwnershipEvidence is a separate, stronger retained-evidence reader for the
+actor projection. It requires private canonical claim files, contiguous epochs,
+matching claim identities and predecessor links, and valid recorded transition
+shapes. It validates every retained epoch before returning the head, reading a
+bounded batch of directory entries and one claim at a time. A SHA256 digest binds
+the key and the length-delimited retained bytes. Unsafe files, missing epochs,
+changed predecessors, unknown fields and ambiguous legacy/modern first epochs
+refuse without quarantine or repair.
+
+A private legacy marker may supply the virtual first epoch; legacy_origin remains
+explicit and missing seat/packet attribution stays absent. The caller must hold
+the existing ownership lock for a stable snapshot. This evidence reader does not
+prove historical external grants or current permission: current canonical packet,
+session, binding and endpoint checks remain required before naming a permitted
+actor or admitting an effect.
+
+ReadBindingEvidence supplies private canonical binding-history evidence for the
+same future actor projection. It checks every event's filename and bytes before
+projecting, and rejects missing predecessors, cross-seat supersession or skipped
+lease epochs. Initial epochs retain the existing journal's allowed baseline.
+The digest binds the project configuration and all retained events. Revoked and
+expired current bindings remain visible as facts, rather than being silently
+removed or presented as permission. Existing status/mutation readers retain their
+compatibility behavior. The stricter reader performs no quarantine or projection
+writes and requires the caller's existing binding lock for a stable snapshot.
+It still needs current session, packet, ownership and endpoint checks. Its history
+replay retains the existing linear memory/time cost; this is not a constant-cost
+boot claim.
diff --git a/internal/organization/binding_evidence.go b/internal/organization/binding_evidence.go
new file mode 100644
index 00000000..771cf0af
--- /dev/null
+++ b/internal/organization/binding_evidence.go
@@ -0,0 +1,101 @@
+package organization
+
+import (
+	"context"
+	"crypto/sha256"
+	"encoding/hex"
+	"errors"
+	"fmt"
+	"io"
+	"os"
+	"path/filepath"
+	"sort"
+	"strings"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+// BindingEvidence retains revoked/expired current bindings as data. It proves
+// private canonical history and its projection, not live endpoint ownership or
+// permission to act. The caller must independently check those current facts.
+type BindingEvidence struct {
+	Schema  string  `json:"schema"`
+	Project Project `json:"project"`
+	Status  Status  `json:"status"`
+	Events  int     `json:"events"`
+	Digest  string  `json:"digest"`
+}
+
+// ReadBindingEvidence requires the caller's binding lock for a stable snapshot.
+// It performs no quarantine, repair, projection write or lock creation. The
+// existing status API retains its compatibility behavior; this stricter reader
+// rejects unsafe custody, filename aliases and incomplete supersession chains.
+func (s Store) ReadBindingEvidence(ctx context.Context, p Project) (BindingEvidence, error) {
+	if err := ValidateProject(p); err != nil {
+		return BindingEvidence{}, err
+	}
+	if err := ctx.Err(); err != nil {
+		return BindingEvidence{}, err
+	}
+	if err := seatprofile.ValidatePrivateDirectory(s.Root); err != nil {
+		return BindingEvidence{}, err
+	}
+	p.Seats = append([]string(nil), p.Seats...)
+	dir := filepath.Join(s.Root, "binding-events")
+	_, err := os.Lstat(dir)
+	if err != nil && !errors.Is(err, os.ErrNotExist) {
+		return BindingEvidence{}, err
+	}
+	var entries []os.DirEntry
+	if err == nil {
+		if err := seatprofile.ValidatePrivateDirectory(dir); err != nil {
+			return BindingEvidence{}, err
+		}
+		entries, err = os.ReadDir(dir)
+		if err != nil {
+			return BindingEvidence{}, err
+		}
+	}
+	h := sha256.New()
+	io.WriteString(h, "zeo.binding-evidence/v1\x00")
+	add := func(raw []byte) { fmt.Fprintf(h, "%d:", len(raw)); h.Write(raw) }
+	projectBytes, err := canonical(p)
+	if err != nil {
+		return BindingEvidence{}, err
+	}
+	add(projectBytes)
+	var events []BindingEvent
+	// ReadDir order is deterministic; it is also made explicit for the digest.
+	sort.Slice(entries, func(i, j int) bool { return entries[i].Name() < entries[j].Name() })
+	for _, entry := range entries {
+		if err := ctx.Err(); err != nil {
+			return BindingEvidence{}, err
+		}
+		name := entry.Name()
+		id := strings.TrimSuffix(name, ".json")
+		if entry.IsDir() || name != id+".json" || validateRecordID(id) != nil {
+			return BindingEvidence{}, errors.New("organization.binding_evidence_invalid")
+		}
+		var event BindingEvent
+		if err := readPrivateWorkRecord(filepath.Join(dir, name), &event); err != nil {
+			return BindingEvidence{}, err
+		}
+		if event.EventID != id || event.Validate(p) != nil {
+			return BindingEvidence{}, errors.New("organization.binding_evidence_invalid")
+		}
+		raw, err := canonical(event)
+		if err != nil {
+			return BindingEvidence{}, err
+		}
+		add(raw)
+		events = append(events, event)
+	}
+	projected, err := s.projectBindingEvents(events, false, true)
+	if err != nil {
+		return BindingEvidence{}, err
+	}
+	if err := ctx.Err(); err != nil {
+		return BindingEvidence{}, err
+	}
+	return BindingEvidence{Schema: "zeo.binding-evidence/v1", Project: p, Status: Status{ProjectID: p.ProjectID, Bindings: projected}, Events: len(events), Digest: "sha256:" + hex.EncodeToString(h.Sum(nil))}, nil
+}
diff --git a/internal/organization/binding_evidence_test.go b/internal/organization/binding_evidence_test.go
new file mode 100644
index 00000000..ece2c6b5
--- /dev/null
+++ b/internal/organization/binding_evidence_test.go
@@ -0,0 +1,129 @@
+package organization
+
+import (
+	"bytes"
+	"context"
+	"os"
+	"path/filepath"
+	"reflect"
+	"testing"
+)
+
+func bindingEvidenceFixture(t *testing.T) (Store, Project, BindingEvent) {
+	t.Helper()
+	s := privateEvidenceStore(t, Store{Root: t.TempDir()})
+	p := project()
+	first := binding("a-first", "master", "capsule-first", 101)
+	first.LeaseEpoch = 7 // Existing journals permit an initial epoch other than one.
+	if receipt, err := s.Bind(p, first); err != nil || receipt.Decision != "AUTHORIZED" {
+		t.Fatal(receipt, err)
+	}
+	second := binding("b-second", "master", "capsule-second", 102)
+	second.LeaseEpoch = 8
+	second.SupersedesEventID = first.EventID
+	second.RecordedAt = "2026-08-31T00:00:01Z"
+	second.ExpiresAt = "2026-08-31T00:01:00Z"
+	second.Revoked = true
+	if receipt, err := s.Bind(p, second); err != nil || receipt.Decision != "AUTHORIZED" {
+		t.Fatal(receipt, err)
+	}
+	return s, p, second
+}
+
+func TestBindingEvidenceRetainsPrivateHistoryAndRevokedExpiredFacts(t *testing.T) {
+	s, p, second := bindingEvidenceFixture(t)
+	projection := filepath.Join(s.Root, "organization-projection.sqlite")
+	before, err := os.ReadFile(projection)
+	if err != nil {
+		t.Fatal(err)
+	}
+	expected, err := s.InspectStatus(p)
+	if err != nil {
+		t.Fatal(err)
+	}
+	evidence, err := s.ReadBindingEvidence(context.Background(), p)
+	if err != nil || evidence.Events != 2 || evidence.Digest == "" || !reflect.DeepEqual(evidence.Status, expected) || len(evidence.Status.Bindings) != 1 || evidence.Status.Bindings[0] != second {
+		t.Fatal("lost binding evidence", evidence, err)
+	}
+	again, err := s.ReadBindingEvidence(context.Background(), p)
+	if err != nil || !reflect.DeepEqual(evidence, again) {
+		t.Fatal("unstable evidence", err)
+	}
+	p.Seats[0] = "changed"
+	if evidence.Project.Seats[0] == "changed" {
+		t.Fatal("project aliases caller")
+	}
+	after, err := os.ReadFile(projection)
+	if err != nil || !bytes.Equal(before, after) {
+		t.Fatal("read rewrote projection", err)
+	}
+	mustNotExist(t, "binding evidence quarantine", filepath.Join(s.Root, "quarantine"))
+}
+
+func TestBindingEvidenceRefusesUnreturnedHistoryAndUnsafeCustody(t *testing.T) {
+	for _, mode := range []string{"missing-predecessor", "old-corruption", "wrong-epoch", "cross-seat", "alias", "mode", "symlink", "hardlink", "directory"} {
+		t.Run(mode, func(t *testing.T) {
+			s, p, second := bindingEvidenceFixture(t)
+			dir := filepath.Join(s.Root, "binding-events")
+			path := filepath.Join(dir, second.EventID+".json")
+			var err error
+			switch mode {
+			case "missing-predecessor":
+				err = os.Remove(filepath.Join(dir, "a-first.json"))
+			case "old-corruption":
+				err = os.WriteFile(filepath.Join(dir, "a-first.json"), []byte("broken"), 0600)
+			case "wrong-epoch", "cross-seat":
+				if mode == "wrong-epoch" {
+					second.LeaseEpoch = 9
+				} else {
+					second.Seat = "principal"
+				}
+				raw, _ := canonical(second)
+				err = os.WriteFile(path, raw, 0600)
+			case "alias":
+				err = os.Rename(path, filepath.Join(dir, "alias.json"))
+			case "mode":
+				err = os.Chmod(path, 0644)
+			case "directory":
+				err = os.Chmod(dir, 0755)
+			case "symlink":
+				target := filepath.Join(t.TempDir(), "binding.json")
+				raw, _ := canonical(second)
+				if err := os.WriteFile(target, raw, 0600); err != nil {
+					t.Fatal(err)
+				}
+				if err := os.Remove(path); err != nil {
+					t.Fatal(err)
+				}
+				err = os.Symlink(target, path)
+			case "hardlink":
+				err = os.Link(path, filepath.Join(t.TempDir(), "linked.json"))
+			}
+			if err != nil {
+				t.Fatal(err)
+			}
+			evidence, err := s.ReadBindingEvidence(context.Background(), p)
+			if err == nil || !reflect.DeepEqual(evidence, BindingEvidence{}) {
+				t.Fatal("partial unsafe evidence returned", evidence, err)
+			}
+			mustNotExist(t, "binding read quarantine", filepath.Join(s.Root, "quarantine"))
+		})
+	}
+}
+
+func TestBindingEvidenceEmptyAndCancelledReadsCreateNothing(t *testing.T) {
+	s := privateEvidenceStore(t, Store{Root: t.TempDir()})
+	evidence, err := s.ReadBindingEvidence(context.Background(), project())
+	if err != nil || evidence.Events != 0 || len(evidence.Status.Bindings) != 0 {
+		t.Fatal(evidence, err)
+	}
+	ctx, cancel := context.WithCancel(context.Background())
+	cancel()
+	if _, err := s.ReadBindingEvidence(ctx, project()); err == nil {
+		t.Fatal("cancellation ignored")
+	}
+	entries, err := os.ReadDir(s.Root)
+	if err != nil || len(entries) != 0 {
+		t.Fatal("read created journal artifacts", entries, err)
+	}
+}
diff --git a/internal/organization/organization.go b/internal/organization/organization.go
index 739bb641..5b710558 100644
--- a/internal/organization/organization.go
+++ b/internal/organization/organization.go
@@ -367,6 +367,10 @@ func (s Store) readBindings(p Project, quarantine bool) ([]BindingEvent, error)
 		}
 		events = append(events, event)
 	}
+	return s.projectBindingEvents(events, quarantine, false)
+}
+
+func (s Store) projectBindingEvents(events []BindingEvent, quarantine, strict bool) ([]BindingEvent, error) {
 	sort.Slice(events, func(i, j int) bool {
 		left, leftErr := time.Parse(time.RFC3339Nano, events[i].RecordedAt)
 		right, rightErr := time.Parse(time.RFC3339Nano, events[j].RecordedAt)
@@ -380,6 +384,12 @@ func (s Store) readBindings(p Project, quarantine bool) ([]BindingEvent, error)
 	})
 	active := map[string]BindingEvent{}
 	for _, event := range events {
+		if strict {
+			prior, present := active[event.Seat]
+			if (!present && event.SupersedesEventID != "") || (present && (event.SupersedesEventID != prior.EventID || event.LeaseEpoch != prior.LeaseEpoch+1)) {
+				return nil, errors.New("organization.binding_evidence_invalid")
+			}
+		}
 		if event.SupersedesEventID != "" {
 			for seat, prior := range active {
 				if prior.EventID == event.SupersedesEventID {
diff --git a/internal/organization/ownership_evidence.go b/internal/organization/ownership_evidence.go
new file mode 100644
index 00000000..1ef6dc57
--- /dev/null
+++ b/internal/organization/ownership_evidence.go
@@ -0,0 +1,222 @@
+package organization
+
+import (
+	"context"
+	"crypto/sha256"
+	"encoding/hex"
+	"errors"
+	"fmt"
+	"io"
+	"os"
+	"path/filepath"
+	"strconv"
+	"strings"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+	"golang.org/x/sys/unix"
+)
+
+// OwnershipEvidence binds the private retained claim chain, not current actor
+// permission. LegacyOrigin explicitly preserves incomplete legacy attribution.
+type OwnershipEvidence struct {
+	Schema       string         `json:"schema"`
+	Head         OwnershipClaim `json:"head"`
+	Claims       uint64         `json:"claims"`
+	LegacyOrigin bool           `json:"legacy_origin"`
+	Digest       string         `json:"digest"`
+}
+
+// ReadOwnershipEvidence is read-only and must run under the caller's existing
+// ownership lock when a stable snapshot is required. It neither reacquires the
+// lock nor creates one. Canonical private bytes, contiguous epochs, predecessor
+// links and recorded identities are checked before returning any head. Current
+// binding, packet, session and endpoint admission remain separate requirements.
+func (s Store) ReadOwnershipEvidence(ctx context.Context, key string) (OwnershipEvidence, bool, error) {
+	if err := validateOwnershipKey(key); err != nil {
+		return OwnershipEvidence{}, false, err
+	}
+	if !filepath.IsAbs(s.Root) {
+		return OwnershipEvidence{}, false, ErrOwnershipClaimUnreadable
+	}
+	if err := seatprofile.ValidatePrivateDirectory(s.Root); err != nil {
+		return OwnershipEvidence{}, false, err
+	}
+	if err := ctx.Err(); err != nil {
+		return OwnershipEvidence{}, false, err
+	}
+	dir, err := s.ownershipClaimsDir(key)
+	if err != nil {
+		return OwnershipEvidence{}, false, err
+	}
+	var count, max uint64
+	if err := s.privateOwnershipParents(dir); err == nil {
+		file, err := os.OpenFile(dir, os.O_RDONLY|unix.O_DIRECTORY|unix.O_NOFOLLOW, 0)
+		if err != nil {
+			return OwnershipEvidence{}, false, err
+		}
+		defer file.Close()
+		for {
+			if err := ctx.Err(); err != nil {
+				return OwnershipEvidence{}, false, err
+			}
+			entries, readErr := file.ReadDir(128)
+			for _, entry := range entries {
+				// Nested keys are separate namespaces, not claims of this key.
+				if entry.IsDir() && filepath.Ext(entry.Name()) != ".json" {
+					continue
+				}
+				name := entry.Name()
+				epoch, err := strconv.ParseUint(strings.TrimSuffix(name, ".json"), 10, 64)
+				if err != nil || epoch == 0 || name != strconv.FormatUint(epoch, 10)+".json" || entry.IsDir() {
+					return OwnershipEvidence{}, false, ErrOwnershipClaimUnreadable
+				}
+				count++
+				if epoch > max {
+					max = epoch
+				}
+			}
+			if errors.Is(readErr, io.EOF) {
+				break
+			}
+			if readErr != nil {
+				return OwnershipEvidence{}, false, readErr
+			}
+		}
+	} else if !errors.Is(err, os.ErrNotExist) {
+		return OwnershipEvidence{}, false, err
+	}
+	legacy, legacyBytes, hasLegacy, err := s.privateLegacyOwnership(key)
+	if err != nil {
+		return OwnershipEvidence{}, false, err
+	}
+	if count == 0 && !hasLegacy {
+		if err := ctx.Err(); err != nil {
+			return OwnershipEvidence{}, false, err
+		}
+		return OwnershipEvidence{}, false, nil
+	}
+	// A retained legacy marker is the virtual first epoch. A modern epoch1 and
+	// a legacy marker together are ambiguous evidence, even if their text agrees.
+	if count != max && (!hasLegacy || max == 0 || count != max-1) {
+		return OwnershipEvidence{}, false, ErrOwnershipClaimUnreadable
+	}
+	if hasLegacy && count > 0 && count == max {
+		return OwnershipEvidence{}, false, ErrOwnershipClaimUnreadable
+	}
+	h := sha256.New()
+	io.WriteString(h, "zeo.ownership-evidence/v1\x00")
+	add := func(raw []byte) { fmt.Fprintf(h, "%d:", len(raw)); h.Write(raw) }
+	add([]byte(key))
+	evidence := OwnershipEvidence{Schema: "zeo.ownership-evidence/v1", LegacyOrigin: hasLegacy}
+	prior := OwnershipClaim{}
+	start := uint64(1)
+	if hasLegacy {
+		prior = legacy
+		evidence.Head = legacy
+		evidence.Claims = 1
+		start = 2
+		add(legacyBytes)
+	}
+	for epoch := start; epoch <= max && count > 0; epoch++ {
+		if err := ctx.Err(); err != nil {
+			return OwnershipEvidence{}, false, err
+		}
+		var claim OwnershipClaim
+		if err := readPrivateWorkRecord(filepath.Join(dir, strconv.FormatUint(epoch, 10)+".json"), &claim); err != nil {
+			return OwnershipEvidence{}, false, err
+		}
+		holder := claim.SessionID
+		if holder == "" {
+			holder = claim.ReleaseKind
+		}
+		if claim.SchemaVersion != SchemaVersion || claim.OwnershipKey != key || claim.Epoch != epoch || claim.ClaimID != ownershipClaimID(key, epoch, holder, claim.State) || claim.SupersedesClaimID != prior.ClaimID || validateRecordID(claim.PacketID) != nil || validateRecordID(claim.Seat) != nil {
+			return OwnershipEvidence{}, false, ErrOwnershipClaimUnreadable
+		}
+		if _, err := parseRecordedTime(claim.RecordedAt); err != nil {
+			return OwnershipEvidence{}, false, ErrOwnershipClaimUnreadable
+		}
+		switch claim.State {
+		case OwnershipHeld:
+			if validateRecordID(claim.SessionID) != nil || (claim.ReleaseKind != "" && claim.ReleaseKind != ReleaseHandover) {
+				return OwnershipEvidence{}, false, ErrOwnershipClaimUnreadable
+			}
+			if (prior.State == OwnershipHeld) != (claim.ReleaseKind == ReleaseHandover) {
+				return OwnershipEvidence{}, false, ErrOwnershipClaimUnreadable
+			}
+		case OwnershipReleased:
+			if prior.State != OwnershipHeld || claim.SessionID != "" || (claim.ReleaseKind != ReleaseGraceful && claim.ReleaseKind != ReleaseReclaim) {
+				return OwnershipEvidence{}, false, ErrOwnershipClaimUnreadable
+			}
+		default:
+			return OwnershipEvidence{}, false, ErrOwnershipClaimUnreadable
+		}
+		raw, err := canonical(claim)
+		if err != nil {
+			return OwnershipEvidence{}, false, err
+		}
+		add(raw)
+		evidence.Claims++
+		evidence.Head = claim
+		prior = claim
+		if epoch == max {
+			break
+		} // Avoid wrapping the uint64 iterator.
+	}
+	if err := ctx.Err(); err != nil {
+		return OwnershipEvidence{}, false, err
+	}
+	evidence.Digest = "sha256:" + hex.EncodeToString(h.Sum(nil))
+	return evidence, true, nil
+}
+
+func (s Store) privateOwnershipParents(path string) error {
+	relative, err := filepath.Rel(s.Root, path)
+	if err != nil || !filepath.IsLocal(relative) {
+		return ErrOwnershipClaimUnreadable
+	}
+	current := s.Root
+	for _, part := range strings.Split(relative, string(filepath.Separator)) {
+		current = filepath.Join(current, part)
+		if _, err := os.Lstat(current); err != nil {
+			return err
+		}
+		if err := seatprofile.ValidatePrivateDirectory(current); err != nil {
+			return err
+		}
+	}
+	return nil
+}
+
+func (s Store) privateLegacyOwnership(key string) (OwnershipClaim, []byte, bool, error) {
+	path, err := s.legacyOwnershipPath(key)
+	if err != nil {
+		return OwnershipClaim{}, nil, false, err
+	}
+	if err := s.privateOwnershipParents(filepath.Dir(path)); errors.Is(err, os.ErrNotExist) {
+		return OwnershipClaim{}, nil, false, nil
+	} else if err != nil {
+		return OwnershipClaim{}, nil, false, err
+	}
+	file, err := os.OpenFile(path, os.O_RDONLY|unix.O_NOFOLLOW|unix.O_NONBLOCK, 0)
+	if errors.Is(err, os.ErrNotExist) {
+		return OwnershipClaim{}, nil, false, nil
+	}
+	if err != nil {
+		return OwnershipClaim{}, nil, false, err
+	}
+	defer file.Close()
+	var st unix.Stat_t
+	if unix.Fstat(int(file.Fd()), &st) != nil || st.Mode&unix.S_IFMT != unix.S_IFREG || st.Mode&0777 != 0600 || st.Uid != uint32(os.Geteuid()) || st.Nlink != 1 {
+		return OwnershipClaim{}, nil, false, ErrOwnershipClaimUnreadable
+	}
+	raw, err := io.ReadAll(io.LimitReader(file, maxIdentifierBytes+3))
+	if err != nil || len(raw) > maxIdentifierBytes+2 {
+		return OwnershipClaim{}, nil, false, ErrOwnershipClaimUnreadable
+	}
+	session := strings.TrimSpace(string(raw))
+	if validateRecordID(session) != nil {
+		return OwnershipClaim{}, nil, false, ErrOwnershipClaimUnreadable
+	}
+	claim := OwnershipClaim{SchemaVersion: SchemaVersion, OwnershipKey: key, Epoch: 1, SessionID: session, State: OwnershipHeld, ClaimID: ownershipClaimID(key, 1, session, OwnershipHeld)}
+	return claim, raw, true, nil
+}
diff --git a/internal/organization/ownership_evidence_test.go b/internal/organization/ownership_evidence_test.go
new file mode 100644
index 00000000..1eaaebd4
--- /dev/null
+++ b/internal/organization/ownership_evidence_test.go
@@ -0,0 +1,216 @@
+package organization
+
+import (
+	"context"
+	"encoding/json"
+	"os"
+	"path/filepath"
+	"reflect"
+	"testing"
+)
+
+func privateEvidenceStore(t *testing.T, s Store) Store {
+	t.Helper()
+	root, err := filepath.EvalSymlinks(s.Root)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if err := os.Chmod(root, 0700); err != nil {
+		t.Fatal(err)
+	}
+	s.Root = root
+	return s
+}
+
+func ownershipEvidenceFixture(t *testing.T) (Store, WorkPacket) {
+	t.Helper()
+	s, p, b, packet := ownershipFixture(t, "evidence")
+	s = privateEvidenceStore(t, s)
+	first := sessionFor(b, packet, "first-session", "2026-09-22T00:00:00Z")
+	if receipt, err := s.OpenSession(p, packet, first, b.CapsuleID, b.GitHubSubjectID); err != nil || receipt.Decision != "AUTHORIZED" {
+		t.Fatal(receipt, err)
+	}
+	if receipt, err := s.CloseSession(p, packet, first, 1, b.CapsuleID, b.GitHubSubjectID, "2026-09-22T00:01:00Z"); err != nil || receipt.Decision != "AUTHORIZED" {
+		t.Fatal(receipt, err)
+	}
+	second := sessionFor(b, packet, "second-session", "2026-09-22T00:02:00Z")
+	if receipt, err := s.OpenSession(p, packet, second, b.CapsuleID, b.GitHubSubjectID); err != nil || receipt.Decision != "AUTHORIZED" {
+		t.Fatal(receipt, err)
+	}
+	return s, packet
+}
+
+func TestOwnershipEvidenceVerifiesWholePrivateChainWithoutMutation(t *testing.T) {
+	s, packet := ownershipEvidenceFixture(t)
+	expected, present, err := s.InspectOwnershipStatusFor(packet.OwnershipKey)
+	if err != nil || !present {
+		t.Fatal(err)
+	}
+	evidence, present, err := s.ReadOwnershipEvidence(context.Background(), packet.OwnershipKey)
+	if err != nil || !present || evidence.Schema != "zeo.ownership-evidence/v1" || evidence.Claims != 3 || evidence.LegacyOrigin || evidence.Digest == "" || !reflect.DeepEqual(evidence.Head, expected) {
+		t.Fatal("incomplete ownership evidence", evidence, err)
+	}
+	again, present, err := s.ReadOwnershipEvidence(context.Background(), packet.OwnershipKey)
+	if err != nil || !present || !reflect.DeepEqual(again, evidence) {
+		t.Fatal("read changed evidence", err)
+	}
+	mustNotExist(t, "read-only evidence quarantine", filepath.Join(s.Root, "quarantine"))
+	ctx, cancel := context.WithCancel(context.Background())
+	cancel()
+	if _, _, err := s.ReadOwnershipEvidence(ctx, packet.OwnershipKey); err == nil {
+		t.Fatal("cancellation ignored")
+	}
+	empty := privateEvidenceStore(t, Store{Root: t.TempDir()})
+	if _, present, err := empty.ReadOwnershipEvidence(context.Background(), "missing"); err != nil || present {
+		t.Fatal("missing ownership invented", present, err)
+	}
+	mustNotExist(t, "empty read created claims", filepath.Join(empty.Root, "ownership-claims"))
+	mustNotExist(t, "empty read created lock", filepath.Join(empty.Root, ".ownership.lock"))
+}
+
+func TestOwnershipEvidenceRejectsCorruptionOutsideHeadAndUnsafeCustody(t *testing.T) {
+	for _, mode := range []string{"missing-first", "missing-middle", "old-corruption", "predecessor", "identity", "key", "unknown-field", "permissions", "symlink", "hardlink", "directory"} {
+		t.Run(mode, func(t *testing.T) {
+			s, packet := ownershipEvidenceFixture(t)
+			dir, _ := s.ownershipClaimsDir(packet.OwnershipKey)
+			path := filepath.Join(dir, "3.json")
+			raw, err := os.ReadFile(path)
+			if err != nil {
+				t.Fatal(err)
+			}
+			switch mode {
+			case "missing-first":
+				err = os.Remove(filepath.Join(dir, "1.json"))
+			case "missing-middle":
+				err = os.Remove(filepath.Join(dir, "2.json"))
+			case "old-corruption":
+				err = os.WriteFile(filepath.Join(dir, "1.json"), []byte("broken"), 0600)
+			case "permissions":
+				err = os.Chmod(path, 0644)
+			case "directory":
+				err = os.Chmod(dir, 0755)
+			case "symlink":
+				target := filepath.Join(t.TempDir(), "claim.json")
+				if err := os.WriteFile(target, raw, 0600); err != nil {
+					t.Fatal(err)
+				}
+				if err := os.Remove(path); err != nil {
+					t.Fatal(err)
+				}
+				err = os.Symlink(target, path)
+			case "hardlink":
+				err = os.Link(path, filepath.Join(t.TempDir(), "linked.json"))
+			default:
+				var claim OwnershipClaim
+				var fields map[string]any
+				if json.Unmarshal(raw, &fields) != nil || json.Unmarshal(raw, &claim) != nil {
+					t.Fatal("fixture")
+				}
+				var changedValue any = claim
+				switch mode {
+				case "predecessor":
+					claim.SupersedesClaimID = "wrong"
+				case "identity":
+					claim.ClaimID = "wrong"
+				case "key":
+					claim.OwnershipKey = "other"
+				case "unknown-field":
+					fields["caller_authority"] = "operator"
+				}
+				changedValue = claim
+				if mode == "unknown-field" {
+					changedValue = fields
+				}
+				changed, encodeErr := canonical(changedValue)
+				if encodeErr != nil {
+					t.Fatal(encodeErr)
+				}
+				err = os.WriteFile(path, changed, 0600)
+			}
+			if err != nil {
+				t.Fatal(err)
+			}
+			evidence, present, err := s.ReadOwnershipEvidence(context.Background(), packet.OwnershipKey)
+			if err == nil || present || !reflect.DeepEqual(evidence, OwnershipEvidence{}) {
+				t.Fatal("unsafe ownership evidence returned", evidence, err)
+			}
+			mustNotExist(t, "diagnostic quarantine", filepath.Join(s.Root, "quarantine"))
+		})
+	}
+}
+
+func TestOwnershipEvidenceRetainsLegacyOriginThroughRelease(t *testing.T) {
+	s, p, b, packet := ownershipFixture(t, "legacy-evidence")
+	s = privateEvidenceStore(t, s)
+	path, _ := s.legacyOwnershipPath(packet.OwnershipKey)
+	if err := os.MkdirAll(filepath.Dir(path), 0700); err != nil {
+		t.Fatal(err)
+	}
+	if err := os.WriteFile(path, []byte("old-session\n"), 0600); err != nil {
+		t.Fatal(err)
+	}
+	legacy, present, err := s.ReadOwnershipEvidence(context.Background(), packet.OwnershipKey)
+	if err != nil || !present || !legacy.LegacyOrigin || legacy.Claims != 1 || legacy.Head.Seat != "" || legacy.Head.PacketID != "" {
+		t.Fatal("legacy attribution invented", legacy, err)
+	}
+	session := sessionFor(b, packet, "old-session", "2026-09-22T00:00:00Z")
+	if receipt, err := s.CloseSession(p, packet, session, 1, b.CapsuleID, b.GitHubSubjectID, "2026-09-22T00:01:00Z"); err != nil || receipt.Decision != "AUTHORIZED" {
+		t.Fatal(receipt, err)
+	}
+	released, present, err := s.ReadOwnershipEvidence(context.Background(), packet.OwnershipKey)
+	if err != nil || !present || !released.LegacyOrigin || released.Claims != 2 || released.Head.State != OwnershipReleased || released.Digest == legacy.Digest {
+		t.Fatal("legacy chain lost", released, err)
+	}
+	if err := os.Remove(path); err != nil {
+		t.Fatal(err)
+	}
+	if _, present, err := s.ReadOwnershipEvidence(context.Background(), packet.OwnershipKey); err == nil || present {
+		t.Fatal("missing legacy predecessor hidden", err)
+	}
+}
+
+func TestOwnershipEvidenceLegacyDigestBindsKeyAndRefusesAmbiguity(t *testing.T) {
+	s := privateEvidenceStore(t, Store{Root: t.TempDir()})
+	var prior string
+	for _, key := range []string{"first", "second"} {
+		path, _ := s.legacyOwnershipPath(key)
+		if err := os.MkdirAll(filepath.Dir(path), 0700); err != nil {
+			t.Fatal(err)
+		}
+		if err := os.WriteFile(path, []byte("same-session\n"), 0600); err != nil {
+			t.Fatal(err)
+		}
+		evidence, present, err := s.ReadOwnershipEvidence(context.Background(), key)
+		if err != nil || !present || evidence.Digest == prior {
+			t.Fatal("legacy key not bound", err)
+		}
+		prior = evidence.Digest
+	}
+	modern, packet := ownershipEvidenceFixture(t)
+	path, _ := modern.legacyOwnershipPath(packet.OwnershipKey)
+	if err := os.MkdirAll(filepath.Dir(path), 0700); err != nil {
+		t.Fatal(err)
+	}
+	if err := os.WriteFile(path, []byte("first-session\n"), 0600); err != nil {
+		t.Fatal(err)
+	}
+	if _, present, err := modern.ReadOwnershipEvidence(context.Background(), packet.OwnershipKey); err == nil || present {
+		t.Fatal("ambiguous first epoch accepted", err)
+	}
+	mustNotExist(t, "ambiguity quarantine", filepath.Join(modern.Root, "quarantine"))
+}
+
+func TestOwnershipEvidenceAndBindingEvidenceRefusePublicRoot(t *testing.T) {
+	s := privateEvidenceStore(t, Store{Root: t.TempDir()})
+	if err := os.Chmod(s.Root, 0755); err != nil {
+		t.Fatal(err)
+	}
+	if _, _, err := s.ReadOwnershipEvidence(context.Background(), "missing"); err == nil {
+		t.Fatal("public ownership root accepted")
+	}
+	if _, err := s.ReadBindingEvidence(context.Background(), project()); err == nil {
+		t.Fatal("public binding root accepted")
+	}
+	mustNotExist(t, "public root quarantine", filepath.Join(s.Root, "quarantine"))
+	mustNotExist(t, "public root lock", filepath.Join(s.Root, ".ownership.lock"))
+}

```

## output.log

```text
Note: switching to 'e6781b6ecc1b4ff48f2e0214059622850438dd51'.

You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by switching back to a branch.

If you want to create a new branch to retain commits you create, you may
do so (now or later) by using -c with the switch command. Example:

  git switch -c <new-branch-name>

Or undo this operation with:

  git switch -

Turn off this advice by setting config variable advice.detachedHead to false

# workflow
[verification:L0:0s] + git config --global --add safe.directory /woodpecker/src
[verification:L1:0s] + test ! -e /var/run/docker.sock
[verification:L2:0s] + test -z "$SSH_AUTH_SOCK"
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "e6781b6ecc1b4ff48f2e0214059622850438dd51"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run "TestReadSetAudit|TestReadAudit|TestRulingReadAudit|TestLaneInventory|TestHistorical|TestLearning|TestLaneQuery|TestLaneStateObservation|TestRecordedStateReason" -count=1; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/inferenceadapter -run TestResponse -count=1; go test -race ./internal/lifecycle -run "TestEvidencePromptMeasurement|TestReviewGenerationRetains|TestReviewGenerationBindsExactPromptMeasurement|TestReviewUsage|TestReviewTokenSettlement" -count=1; go test -race ./internal/lifecycle -run "TestReviewBudget|TestReviewLaunch|TestReviewRecovery|TestReviewSelection|TestEvidenceTransactionClosure" -count=1; go test -race ./internal/reviewartifact -run TestSchedulingLane -count=1; go test -race ./internal/organization -run "TestBindingEvidence|TestOwnershipEvidence|TestOwnershipInspection|TestReviewObservation|TestReviewQueue|TestReviewClaimExpiryAfterInitialAdmission" -count=1; go test -race ./internal/organization -run TestRulingFinalization -count=1; go test -race ./internal/organization -run TestReviewOccupancy -count=1; go test -race ./internal/lifecycle -run TestReviewGenerationAdmission -count=1; go test -race ./cmd/zeo -run TestReviewSettlementConfiguration -count=1; go test -race ./internal/service -run "TestReviewSource|TestReviewSettlement" -count=1; go test -race ./internal/service -run TestManagedSeatRequestsRulingOverActualSocketAndAutomaticAnswer -count=5; go test -race ./internal/workledger -run "TestPreparedTransaction|TestRuling|TestTransactionIdentity" -count=1; go test -race ./contracts -count=1; go test -race ./internal/organization -run TestRuling -count=1; go test -race ./internal/workledger -run TestRuling -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/lifecycle -run TestReceiptPollingDefersTransitionAndRechecksSession -count=5; go test -race ./internal/service -run "TestManagedSeatRequestsRulingOverActualSocket|TestManagedArchitectAnswersRulingOverActualSocket" -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L10:1s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:1s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:1s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:17s] go: downloading modernc.org/libc v1.74.4
[verification:L14:22s] go: downloading modernc.org/mathutil v1.7.1
[verification:L15:22s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L16:22s] go: downloading modernc.org/memory v1.11.0
[verification:L17:22s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:71s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	27.677s
[verification:L19:86s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	7.830s
[verification:L20:88s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.060s
[verification:L21:93s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	2.612s
[verification:L22:95s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.972s
[verification:L23:97s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.014s
[verification:L24:106s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	8.472s
[verification:L25:111s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	4.611s
[verification:L26:113s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	1.178s
[verification:L27:114s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.314s
[verification:L28:114s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L29:114s] go: downloading github.com/mattn/go-isatty v0.0.24
[verification:L30:115s] go: downloading golang.org/x/text v0.14.0
[verification:L31:124s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	1.044s
[verification:L32:126s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	1.402s
[verification:L33:195s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	68.847s
[verification:L34:241s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	45.857s
[verification:L35:243s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.333s
[verification:L36:262s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	19.014s
[verification:L37:307s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	45.016s
[verification:L38:309s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.247s
[verification:L39:311s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.363s
[verification:L40:365s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	54.050s
[verification:L41:367s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.027s
[verification:L42:367s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.344s
[verification:L43:477s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	109.720s
[verification:L44:477s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.111s
[verification:L45:477s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.363s
[verification:L46:477s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.027s
[verification:L47:477s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.313s
[verification:L48:477s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.884s
[verification:L49:477s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.048s
[verification:L50:477s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	50.191s
[verification:L51:515s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	68.352s
[verification:L52:515s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.089s
[verification:L53:573s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	93.908s
[verification:L54:583s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L55:598s] project registry valid
[verification:L56:598s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L57:598s]   zeo-app: PLANNED (verify-app)
[verification:L58:598s] [34mRunning Go Unit 1 gate...(B[m
[verification:L59:642s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.195s
[verification:L60:642s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.018s
[verification:L61:642s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.019s
[verification:L62:642s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.018s
[verification:L63:642s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L64:642s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L65:642s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L66:642s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.050s
[verification:L67:642s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L68:642s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.013s
[verification:L69:642s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L70:642s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.016s
[verification:L71:642s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L72:642s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.320s
[verification:L73:642s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.337s
[verification:L74:642s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.178s
[verification:L75:642s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.591s
[verification:L76:642s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.026s
[verification:L77:642s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.133s
[verification:L78:642s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.040s
[verification:L79:644s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.418s
[verification:L80:648s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.765s
[verification:L81:648s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.007s
[verification:L82:648s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.012s
[verification:L83:649s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.568s
[verification:L84:649s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L85:687s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	38.722s
[verification:L86:687s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.086s
[verification:L87:687s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.021s
[verification:L88:687s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.015s
[verification:L89:687s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.003s
[verification:L90:687s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.126s
[verification:L91:687s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.530s
[verification:L92:687s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.281s
[verification:L93:687s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.779s
[verification:L94:688s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.724s
[verification:L95:688s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.034s
[verification:L96:689s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.012s
[verification:L97:690s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.012s
[verification:L98:692s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.984s
[verification:L99:692s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.021s
[verification:L100:692s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.107s
[verification:L101:693s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.005s
[verification:L102:756s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	63.480s
[verification:L103:756s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	9.736s
[verification:L104:756s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.031s
[verification:L105:756s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.284s
[verification:L106:756s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.007s
[verification:L107:756s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	47.398s
[verification:L108:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	124.835s
[verification:L109:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.946s
[verification:L110:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.643s
[verification:L111:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.246s
[verification:L112:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.975s
[verification:L113:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.096s
[verification:L114:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	49.060s
[verification:L115:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.013s
[verification:L116:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.388s
[verification:L117:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.020s
[verification:L118:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.037s
[verification:L119:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.094s
[verification:L120:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.066s
[verification:L121:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.011s
[verification:L122:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.014s
[verification:L123:881s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L124:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.007s
[verification:L125:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.548s
[verification:L126:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.007s
[verification:L127:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.671s
[verification:L128:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.074s
[verification:L129:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.198s
[verification:L130:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.041s
[verification:L131:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.392s
[verification:L132:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.416s
[verification:L133:881s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.132s
[verification:L134:946s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	77.377s
[verification:L135:946s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.122s
[verification:L136:946s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.879s
[verification:L137:946s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.025s
[verification:L138:946s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.729s
[verification:L139:946s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.088s
[verification:L140:946s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.097s
[verification:L141:946s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	17.955s
[verification:L142:946s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.519s
[verification:L143:946s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.214s
[verification:L144:1044s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	103.126s
[verification:L145:1044s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.146s
[verification:L146:1044s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.931s
[verification:L147:1044s] [32m=== make verify-go GREEN ===(B[m
[verification:L148:1044s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L149:1044s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L150:1044s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L151:1044s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L152:1044s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L153:1044s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L154:1044s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L155:1044s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L156:1044s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L157:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L158:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L159:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L160:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L161:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L162:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L163:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L164:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L165:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L166:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L167:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L168:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L169:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:371: process-handle signal; verify test owns the child
[verification:L170:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:377: process-handle signal; verify test owns the child
[verification:L171:1044s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_usage_test.go:52: process-handle signal; verify test owns the child
[verification:L172:1044s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L173:1044s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L174:1044s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L175:1044s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L176:1044s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L177:1044s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L178:1044s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L179:1044s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L180:1044s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L181:1044s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L182:1044s] ADVISORY /woodpecker/src/internal/lifecycle/review_usage_test.go:92: process-handle signal; verify test owns the child
[verification:L183:1044s] ADVISORY /woodpecker/src/internal/organization/ruling_finalization_process_test.go:132: self-scoped signal; verify child-test guard
[verification:L184:1044s] ADVISORY /woodpecker/src/internal/organization/ruling_observation_process_test.go:185: self-scoped signal; verify child-test guard
[verification:L185:1044s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L186:1044s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L187:1044s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L188:1044s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L189:1044s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L190:1044s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L191:1044s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L192:1044s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L193:1044s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L194:1044s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L195:1044s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L196:1044s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L197:1044s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L198:1044s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L199:1044s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L200:1044s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L201:1044s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L202:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L203:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L204:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L205:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L206:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L207:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L208:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L209:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L210:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L211:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L212:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L213:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L214:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L215:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L216:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L217:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L218:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L219:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L220:1044s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L221:1045s] 
[verification:L222:1045s] [32m=== make verify GREEN (registry + active projects) ===(B[m


```

## actor-integration-review.md

```text
# Next-actor integration review during corrected qualification

The private-history readers under qualification prove retained canonical custody and lineage. They do not close the remaining actor integration boundary.

Confirmed service read lock order from lifecycle/peer_admission.go:
provider transition -> lifecycle admission -> selected endpoint run -> organization binding -> organization ownership -> ledger checkout.
The callback expressly forbids provider/network calls, endpoint mutation and lifecycle reentry. A global actor resolver cannot recursively call WithPeerEndpoint or a candidate driver while these locks are held. Different candidate endpoint-run locks acquired after organization locks would invert the documented order. Same-root binding/ownership readers are safe only without reacquisition.

lifecycle.Store.Endpoints is an unfenced census: Endpoint reads mutable renewal and state-event projections. It does not fill process incarnation from the immutable endpoint record, and cannot establish that a candidate is currently a live provider process. WithPeerEndpoint requires an expected owned launch from PeerSessionDriver, current claimed run, matching controller instance/incarnation/provider session and unexpired ownership. Those are additional facts beyond a binding history or historical SOW author.

organization.LoadPacket/LoadSession use generic loadWork for CLI convenience. They are not substitutes for readAnalysisWork's private canonical file checks. The latter checks final file custody but a new observer must also validate the containing private root/work directories, bind packet/session IDs and scope, current binding/provider and ownership head, and retain missing session as incomplete admission. Do not invent a process identity from endpoint naming.

Adopted blocked/project outputs must keep historical status origin separate from observed current candidate permission. Completeness across multiple binding roots requires protected topology admission, not discovery from caller input. QueryLanes cursor fixes the ledger commit; live actor observations need their own explicit observation time/validity/coverage and must be revalidated for any later effect. An unknown/incomplete actor observation must never erase the blocked lane or become an execution grant.

Next implementation should choose and test a two-phase observation protocol or expand a consistently ordered protected read transaction before wiring blocked/project. Actual cross-lane/empty socket tests must prove audit binds every returned scope and audit/final-guard failure withholds all bytes. ReadSetAudit alone cannot derive the actual target set from arbitrary response JSON.

```
