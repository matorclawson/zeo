## Self-contained implementation packet — Part 12/14

Snapshot: `aae7fb06ce0f774e843da521619ed60a3a16caf0`. All source and evidence in this comment are inline; repository access is unnecessary to read them. Source identifiers locate files in the issue-body index. Older comments are historical; the updated issue body defines the current review scope.

### S067 — `docs/terminal-restoration-transitions-20260907.md` — lines 1–88, segment 1/1

Full-file SHA-256: `ae9fc1b9c077ab2c95034236c3b80fa45cd150e591075a005dbfe186fb790bce`. Classification: changed. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```markdown
# Terminal restoration transitions — 2026-09-07

Status: ACTIVE design, not implemented restoration evidence. Supplements
terminal-restoration-design-20260907.md after the two design reviews in org issue
602, comments 5570911400 and 5570959714. Both reviews were relayed by the Operator;
neither claims to have inspected the implementation. Their approval is not an
exact-code review or a production admission receipt.

## Authority and trust

Pane tags are metadata. A private journal is not by itself authenticated child
identity: redemption requires a Unix-socket peer PID/UID and kernel process birth
identity matching the intended launcher, plus a single-use nonce consumed under
the coordinator fence. The nonce is scrubbed before exec. Provider startup must
not precede successful redemption. Organizational binding/incarnation admission
remains a separate operation in the existing lifecycle controller.

The old production endpoint list was empty, but bindings/reservations still require
reconciliation. No existing Principal pane, process, binding, worktree or credentials
may be replaced during the canary or Master/Sparring restoration work.

## Per-operation transitions

| Operation | Prerequisite and authority | Durable record before effect | External effect and completion evidence | Crash recovery |
| --- | --- | --- | --- | --- |
| Reserve target | Operator-commissioned launch; explicit repo/worktree/profile; no conflicting reservation | Unique target and workspace reservation under the runtime fence, with snapshot and spec digest | None; journal receipt is completion | Replay identical intent; refuse different intent for same reservation |
| Provision terminal | Current reservation and selected server generation; use a runtime-owned new target when existing-pane replacement cannot be atomic | TARGET_RESERVED with exact topology and owner token | Create selected target with inert launcher; authenticated child discovery supplies server/pane identity | Missing completion never means no child; discover authenticated redemption or remain RECOVERY_REQUIRED, with no blind respawn |
| Activate launcher | Peer UID/PID and kernel birth match expected launcher; profile/workspace/executable revalidated | Atomic single-use redemption bound to intent, server generation, pane, process birth, profile digest and workspace identity | Nonce removed; child receives activation acknowledgement | Replayed redemption cannot authorize another provider, including after restart |
| Start provider | Activated launcher and valid current admission requirements | Provider-start intent bound to that activation and existing provider allocation | Launcher exec preserves PID; provider protocol/session and observed executable establish successful start | Failure before exec is unresolved until process/protocol evidence establishes disposition; never infer startup from activation alone |
| Admit actor | Existing lifecycle reservation, binding, capsule, incarnation, external subject and allocation checks | Existing admission journal, not a terminal record | Existing admission applies and supplies its receipt | Existing lifecycle recovery rules; terminal record cannot bypass revocation |
| Retire bridge | Accepted parity/canary/cutover and no unresolved intents | Exclusive ownership transfer record; predecessor future-launch fence | Disable legacy launch path after verifying affected providers and Principal preservation | Restore only after successor launch ownership is fenced and running/unresolved work is reconciled |
| Roll back | Explicit ownership and exact live resources match recorded generation | Scoped rollback intent and fenced launch paths | Reverse only owned resources with verified completion | Ambiguity preserves resources and remains RECOVERY_REQUIRED; no global tmux kill or automatic worktree pruning |

An idle shell observation does not make replacing that shell atomic. The first
controlled launch should use newly created runtime-owned targets on a dedicated
socket, preserving inherited panes. Name collision never authorizes reclamation.
A future existing-pane cutover requires an independently evidenced stop/transfer.
Closing/detaching a client must preserve its server-backed processes. Losing the
tmux server or machine is a recovery event, not a promise that its processes survive.

## Workspace identity

Launch reservations bind canonical repository common directory, registered worktree
Git directory and filesystem identity, canonical checkout path, branch, HEAD and
porcelain-status digest. A pathname alone is insufficient. A replacement repository
at the same path must fail. Moves require explicit remapping from preserved Git
registration evidence; no automatic prune, reset, clean or branch switching.
Dirty or detached adoption requires an explicit recorded exception; launch defaults
refuse both. Another reservation or live use of the workspace prevents automatic
assignment to a different seat.

## Credentials and effective configuration

The current profile verifier retains the real HOME for provider-owned credential
and Keychain discovery. It drops inherited token, agent, tracing, proxy, shell and
Git configuration variables; fixes Git system/global config to /dev/null; checks
local/worktree config without includes; uses a pinned SSH key with IdentitiesOnly
and no SSH agent; and pins executable and store bytes. These are initial checks,
not yet a complete long-lived action boundary. Explicit git -c options, signing
configuration, transport overrides, provider discovery and push-time verification
must also be governed before full restoration acceptance.

API account, SSH account, HTTPS transport account, author/committer/signing,
repository permission, independent review and organizational authority are separate
columns. gh api user alone never proves the HTTPS Git transport used that identity.
A second account does not establish a separate reviewer: reviewer provenance must
be explicit. Diagnostics and durable receipts allowlist fields instead of persisting
raw subprocess output. Existing provider-owned plaintext storage is not described
as Keychain custody.

Filesystem checks bracket reads and pin content and identities, but checking a
path and later executing it is not atomic against a concurrent writer. Production
launch must either hold a proven immutable resolution or refuse where substitution
cannot be excluded. Same-user ambient processes are not made hostile-proof by a
private file or nonce alone. The launch design must establish its actual peer and
process fence before marking VERIFIED_ACTIVE.

## New live finding and validation

The recovered inspector used tmux pane_created, which tmux 3.7b returns empty.
The first actual CLI inspection refused before journaling. The repair uses OS
process-start observation, brackets metadata/process reads and emits v2 rather
than relabeling old evidence. Its ps timestamp is second precision and is unsuitable
as the sole activation fence above. The real canary runs on its own socket; it
must also cover daemon death at every transition, server replacement, process death,
nonce replay/wrong-peer attempts and Principal non-interference before restoration.
Executable provenance means clean Go VCS revision plus available/unmodified build
metadata. Credential executables additionally have pinned SHA-256 bytes.
```

### S068 — `go.mod` — lines 1–25, segment 1/1

Full-file SHA-256: `8e492b97264d4c553dc8e95184bd0caf2c81d1bb90c70927389843202e08ff98`. Classification: unchanged context. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```text
module github.com/zeroemployeeorg/zero-employee

go 1.27

toolchain go1.27.0

require (
	github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
	golang.org/x/sys v0.47.0
	modernc.org/sqlite v1.57.0
)

require (
	github.com/dustin/go-humanize v1.0.1 // indirect
	github.com/google/uuid v1.6.0 // indirect
	github.com/mattn/go-isatty v0.0.24 // indirect
	github.com/ncruces/go-strftime v1.0.0 // indirect
	github.com/pelletier/go-toml/v2 v2.2.3 // indirect
	github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec // indirect
	golang.org/x/text v0.14.0 // indirect
	gopkg.in/yaml.v3 v3.0.1 // indirect
	modernc.org/libc v1.74.4 // indirect
	modernc.org/mathutil v1.7.1 // indirect
	modernc.org/memory v1.11.0 // indirect
)
```

### S069 — `go.sum` — lines 1–61, segment 1/1

Full-file SHA-256: `dc28342a2cc3799617c5ec722c6b083132225cafcca5c112bd0dc9db47f65ad9`. Classification: unchanged context. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```text
github.com/dlclark/regexp2 v1.11.0 h1:G/nrcoOa7ZXlpoa/91N3X7mM3r8eIlMBBJZvsz/mxKI=
github.com/dlclark/regexp2 v1.11.0/go.mod h1:DHkYz0B9wPfa6wondMfaivmHpzrQ3v9q8cnmRbL6yW8=
github.com/dustin/go-humanize v1.0.1 h1:GzkhY7T5VNhEkwH0PVJgjz+fX1rhBrR7pRT3mDkpeCY=
github.com/dustin/go-humanize v1.0.1/go.mod h1:Mu1zIs6XwVuF/gI1OepvI0qD18qycQx+mFykh5fBlto=
github.com/google/pprof v0.0.0-20260802141513-ef3492d7dac3 h1:LMLX+LgTNWpfvCBdFebv6EsYotImrt/Ppc5cXIriCSo=
github.com/google/pprof v0.0.0-20260802141513-ef3492d7dac3/go.mod h1:jl5iWTm0/hd5PjEYEOuwAJ57L/CibdZfrqZ5XA5GrCk=
github.com/google/uuid v1.6.0 h1:NIvaJDMOsjHA8n1jAhLSgzrAzy1Hgr+hNrb57e+94F0=
github.com/google/uuid v1.6.0/go.mod h1:TIyPZe4MgqvfeYDBFedMoGGpEw/LqOeaOT+nhxU+yHo=
github.com/hashicorp/golang-lru/v2 v2.0.7 h1:a+bsQ5rvGLjzHuww6tVxozPZFVghXaHOwFs4luLUK2k=
github.com/hashicorp/golang-lru/v2 v2.0.7/go.mod h1:QeFd9opnmA6QUJc5vARoKUSoFhyfM2/ZepoAG6RGpeM=
github.com/mattn/go-isatty v0.0.24 h1:tGZZoVgT/KiqK1c8ocVLeDS8BSWMRd47J3Lbz7vsReI=
github.com/mattn/go-isatty v0.0.24/go.mod h1:nMCL3Zebbrt45jsMDgnfIwz6ydEQApk5oEI3HqDio6A=
github.com/ncruces/go-strftime v1.0.0 h1:HMFp8mLCTPp341M/ZnA4qaf7ZlsbTc+miZjCLOFAw7w=
github.com/ncruces/go-strftime v1.0.0/go.mod h1:Fwc5htZGVVkseilnfgOVb9mKy6w1naJmn9CehxcKcls=
github.com/pelletier/go-toml/v2 v2.2.3 h1:YmeHyLY8mFWbdkNWwpr+qIL2bEqT0o95WSdkNHvL12M=
github.com/pelletier/go-toml/v2 v2.2.3/go.mod h1:MfCQTFTvCcUyyvvwm1+G6H/jORL20Xlb6rzQu9GuUkc=
github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec h1:W09IVJc94icq4NjY3clb7Lk8O1qJ8BdBEF8z0ibU0rE=
github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec/go.mod h1:qqbHyh8v60DhA7CoWK5oRCqLrMHRGoxYCSS9EjAz6Eo=
github.com/santhosh-tekuri/jsonschema/v6 v6.0.3 h1:1EYB5IzjZawrrnELUi78f9fPu57HuXjmddZPjrls/28=
github.com/santhosh-tekuri/jsonschema/v6 v6.0.3/go.mod h1:JXeL+ps8p7/KNMjDQk3TCwPpBy0wYklyWTfbkIzdIFU=
golang.org/x/mod v0.37.0 h1:vF1DjpVEshcIqoEaauuHebaLk1O1forxjxBaVn884JQ=
golang.org/x/mod v0.37.0/go.mod h1:m8S8VeM9r4dzDwjrKO0a1sZP3YjeMamRRlD+fmR2Q/0=
golang.org/x/sync v0.21.0 h1:HLII4xRRTtCRkxYp4HNFF0Js/Og6q2i++KXbg0gHCwM=
golang.org/x/sync v0.21.0/go.mod h1:9xrNwdLfx4jkKbNva9FpL6vEN7evnE43NNNJQ2LF3+0=
golang.org/x/sys v0.47.0 h1:o7XGOvZQCADBQQ4Y7VNq2dRWQR7JmOUW8Kxx4ZsNgWs=
golang.org/x/sys v0.47.0/go.mod h1:4GL1E5IUh+htKOUEOaiffhrAeqysfVGipDYzABqnCmw=
golang.org/x/text v0.14.0 h1:ScX5w1eTa3QqT8oi6+ziP7dTV1S2+ALU0bI+0zXKWiQ=
golang.org/x/text v0.14.0/go.mod h1:18ZOQIKpY8NJVqYksKHtTdi31H5itFRjB5/qKTNYzSU=
golang.org/x/tools v0.47.0 h1:7Kn5x/d1svx/PzryTsqeoZN4TZwqeH5pGWjefhLi/1Q=
golang.org/x/tools v0.47.0/go.mod h1:dFHnyTvFWY212G+h7ZY4Vsp/K3U4/7W9TyVaAul8uCA=
gopkg.in/check.v1 v0.0.0-20161208181325-20d25e280405/go.mod h1:Co6ibVJAznAaIkqp8huTwlJQCZ016jof/cbN4VW5Yz0=
gopkg.in/yaml.v3 v3.0.1 h1:fxVm/GzAzEWqLHuvctI91KS9hhNmmWOoWu0XTYJS7CA=
gopkg.in/yaml.v3 v3.0.1/go.mod h1:K4uyk7z7BCEPqu6E+C64Yfv1cQ7kz7rIZviUmN+EgEM=
modernc.org/cc/v4 v4.29.1 h1:MKgdCV3WykTSPqpVrnxdEDS0HEd2FHpKZDzxzU5LyeI=
modernc.org/cc/v4 v4.29.1/go.mod h1:OnovgIhbbMXMu1aISnJ0wvVD1KnW+cAUJkIrAWh+kVI=
modernc.org/ccgo/v4 v4.34.6 h1:sBgfIwyN0TQ9C5hwIeuqyeAKyMWnbvj2fvpF4L11uzU=
modernc.org/ccgo/v4 v4.34.6/go.mod h1:SZ8YcN9NG7XVsQYdm6jYBvi8PQP1qi+kqB6OhjqI3Fk=
modernc.org/fileutil v1.4.0 h1:j6ZzNTftVS054gi281TyLjHPp6CPHr2KCxEXjEbD6SM=
modernc.org/fileutil v1.4.0/go.mod h1:EqdKFDxiByqxLk8ozOxObDSfcVOv/54xDs/DUHdvCUU=
modernc.org/gc/v2 v2.6.5 h1:nyqdV8q46KvTpZlsw66kWqwXRHdjIlJOhG6kxiV/9xI=
modernc.org/gc/v2 v2.6.5/go.mod h1:YgIahr1ypgfe7chRuJi2gD7DBQiKSLMPgBQe9oIiito=
modernc.org/gc/v3 v3.1.4 h1:2g65LGVSmFQrXeITAw97x7hCRvZFcyE1uDP+7Vng7JI=
modernc.org/gc/v3 v3.1.4/go.mod h1:HFK/6AGESC7Ex+EZJhJ2Gni6cTaYpSMmU/cT9RmlfYY=
modernc.org/goabi0 v0.2.0 h1:HvEowk7LxcPd0eq6mVOAEMai46V+i7Jrj13t4AzuNks=
modernc.org/goabi0 v0.2.0/go.mod h1:CEFRnnJhKvWT1c1JTI3Avm+tgOWbkOu5oPA8eH8LnMI=
modernc.org/libc v1.74.4 h1:fX1Omw4o2/1C2iRkkIsrQTasJQldLhRmuPreXLoWs9k=
modernc.org/libc v1.74.4/go.mod h1:eeQAS9W3sZeKYMFubydxJpII9ybHWshk+7or7bLG9co=
modernc.org/mathutil v1.7.1 h1:GCZVGXdaN8gTqB1Mf/usp1Y/hSqgI2vAGGP4jZMCxOU=
modernc.org/mathutil v1.7.1/go.mod h1:4p5IwJITfppl0G4sUEDtCr4DthTaT47/N3aT6MhfgJg=
modernc.org/memory v1.11.0 h1:o4QC8aMQzmcwCK3t3Ux/ZHmwFPzE6hf2Y5LbkRs+hbI=
modernc.org/memory v1.11.0/go.mod h1:/JP4VbVC+K5sU2wZi9bHoq2MAkCnrt2r98UGeSK7Mjw=
modernc.org/opt v0.2.0 h1:tGyef5ApycA7FSEOMraay9SaTk5zmbx7Tu+cJs4QKZg=
modernc.org/opt v0.2.0/go.mod h1:03fq9lsNfvkYSfxrfUhZCWPk1lm4cq4N+Bh//bEtgns=
modernc.org/sortutil v1.2.1 h1:+xyoGf15mM3NMlPDnFqrteY07klSFxLElE2PVuWIJ7w=
modernc.org/sortutil v1.2.1/go.mod h1:7ZI3a3REbai7gzCLcotuw9AC4VZVpYMjDzETGsSMqJE=
modernc.org/sqlite v1.57.0 h1:qNQP6xnx5M0ISNtlnxoOX0+cD5bJ0/gr9aMmndFczzg=
modernc.org/sqlite v1.57.0/go.mod h1:yCJ2cmAaIkHQ25oXWrF8H4O1lIfPYPR26yCEDj2P3pQ=
modernc.org/strutil v1.2.1 h1:UneZBkQA+DX2Rp35KcM69cSsNES9ly8mQWD71HKlOA0=
modernc.org/strutil v1.2.1/go.mod h1:EHkiggD70koQxjVdSBM3JKM7k6L0FbGE5eymy9i3B9A=
modernc.org/token v1.1.0 h1:Xl7Ap9dKaEs5kLoOQeQmPWevfnk/DM5qcLcYlA8ys6Y=
modernc.org/token v1.1.0/go.mod h1:UGzOrNV1mAFSEB63lOFHIpNRUVMvYTc6yu1SMY/XTDM=
```

### S070 — `internal/buildidentity/buildidentity_test.go` — lines 1–38, segment 1/1

Full-file SHA-256: `a54a422d4add820216360e3b2ba418a2262cad317306bbcc4dcd9afa02238a31`. Classification: unchanged context. Concatenate this file’s numbered segments without headings/fences to recover the exact file.

```go
package buildidentity

import (
	"runtime/debug"
	"testing"
)

func TestExecutableSourceDerivesCleanVCSRevision(t *testing.T) {
	const revision = "1111111111111111111111111111111111111111"
	source := ExecutableSource{Read: func() (*debug.BuildInfo, bool) {
		return &debug.BuildInfo{Settings: []debug.BuildSetting{{Key: "vcs.revision", Value: revision}, {Key: "vcs.modified", Value: "false"}}}, true
	}}
	identity := source.Current()
	if err := identity.Validate(); err != nil || identity.Revision != revision {
		t.Fatalf("identity=%+v err=%v", identity, err)
	}
}

func TestExecutableSourceRefusesUnavailableDirtyAndMalformedProvenance(t *testing.T) {
	for _, test := range []struct {
		name     string
		settings []debug.BuildSetting
		ok       bool
	}{
		{"unavailable", nil, false},
		{"missing modified", []debug.BuildSetting{{Key: "vcs.revision", Value: "1111111111111111111111111111111111111111"}}, true},
		{"dirty", []debug.BuildSetting{{Key: "vcs.revision", Value: "1111111111111111111111111111111111111111"}, {Key: "vcs.modified", Value: "true"}}, true},
		{"malformed revision", []debug.BuildSetting{{Key: "vcs.revision", Value: "not-a-sha"}, {Key: "vcs.modified", Value: "false"}}, true},
		{"duplicate revision", []debug.BuildSetting{{Key: "vcs.revision", Value: "1111111111111111111111111111111111111111"}, {Key: "vcs.revision", Value: "2222222222222222222222222222222222222222"}, {Key: "vcs.modified", Value: "false"}}, true},
	} {
		t.Run(test.name, func(t *testing.T) {
			source := ExecutableSource{Read: func() (*debug.BuildInfo, bool) { return &debug.BuildInfo{Settings: test.settings}, test.ok }}
			if err := source.Current().Validate(); err == nil {
				t.Fatal("invalid provenance admitted")
			}
		})
	}
}
```

### Exact patch for modified existing files — diff lines 1–300

New files are included in full in the source sections; this patch records all modifications to pre-existing files. Segments are consecutive and unabridged.

````diff
diff --git a/cmd/zeo/main.go b/cmd/zeo/main.go
index 9ee77e4..4872552 100644
--- a/cmd/zeo/main.go
+++ b/cmd/zeo/main.go
@@ -23,38 +23,43 @@ import (
 func main() {
 	if err := run(os.Args[1:]); err != nil {
 		fmt.Fprintln(os.Stderr, "zeo:", err)
 		var commandExit commandExitError
 		if errors.As(err, &commandExit) {
 			os.Exit(commandExit.code)
 		}
 		os.Exit(1)
 	}
 }
 
 func run(args []string) error {
+	if tool := filepath.Base(os.Args[0]); tool == "git" || tool == "gh" {
+		return terminalTool(tool, args)
+	}
 	if len(args) == 0 {
 		return errors.New("usage: zeo daemon <run|install|start|stop|status>")
 	}
 	switch args[0] {
 	case "daemon":
 		return daemon(args[1:])
 	case "debug":
 		return debug(args[1:])
 	case "migrate":
 		return migrateCommand(args[1:])
 	case "organization":
 		return organizationCommand(args[1:])
 	case "actor":
 		return actorCommand(args[1:])
+	case "terminal":
+		return terminalCommand(args[1:])
 	case "autonomy":
 		return autonomyCommand(args[1:])
 	case "capability":
 		return capabilityCommand(args[1:])
 	case "knowledge":
 		return knowledgeCommand(args[1:])
 	case "delivery":
 		return deliveryCommand(args[1:])
 	case "ci":
 		return ciCommand(args[1:])
 	case "evaluate", "persist-authorization", "prepare-merge", "certify-post-merge":
 		return governanceCommand(args)
diff --git a/contracts/contracts_test.go b/contracts/contracts_test.go
index 313a59f..32e44b9 100644
--- a/contracts/contracts_test.go
+++ b/contracts/contracts_test.go
@@ -15,33 +15,33 @@ import (
 	"github.com/zeroemployeeorg/zero-employee/internal/migrate"
 	"github.com/zeroemployeeorg/zero-employee/internal/organization"
 	"github.com/zeroemployeeorg/zero-employee/internal/providers"
 	"github.com/zeroemployeeorg/zero-employee/internal/service"
 	"github.com/zeroemployeeorg/zero-employee/internal/terminal"
 )
 
 func TestSchemasAndFixturesAreValidJSON(t *testing.T) {
 	matches, err := filepath.Glob("*.schema.json")
 	if err != nil {
 		t.Fatal(err)
 	}
-	if len(matches) != 33 {
-		t.Fatalf("schema count=%d, want 33", len(matches))
+	if len(matches) != 35 {
+		t.Fatalf("schema count=%d, want 35", len(matches))
 	}
 	fixtures, err := filepath.Glob("fixtures/*.json")
 	if err != nil {
 		t.Fatal(err)
 	}
-	if len(fixtures) != 34 {
-		t.Fatalf("fixture count=%d, want 34", len(fixtures))
+	if len(fixtures) != 36 {
+		t.Fatalf("fixture count=%d, want 36", len(fixtures))
 	}
 	for _, path := range append(matches, fixtures...) {
 		data, err := os.ReadFile(path)
 		if err != nil {
 			t.Fatal(err)
 		}
 		if !json.Valid(data) {
 			t.Fatalf("%s is not valid JSON", path)
 		}
 	}
 }
 
@@ -58,26 +58,26 @@ func TestFixturesConformToGoContractSurface(t *testing.T) {
 	decodeFixture(t, "governance-review-evidence-v1.json", &governance.ReviewEvidence{})
 	decodeFixture(t, "governance-post-merge-evidence-v1.json", &governance.PostMergeEvidence{})
 	decodeFixture(t, "governance-post-merge-record-v1.json", &governance.PostMergeRecord{})
 	decodeFixture(t, "governance-authorization-v1.json", &governance.Authorization{})
 	decodeFixture(t, "organization-project-v1.json", &organization.Project{})
 	decodeFixture(t, "organization-binding-event-v1.json", &organization.BindingEvent{})
 	decodeFixture(t, "organization-binding-receipt-v1.json", &organization.Receipt{})
 	decodeFixture(t, "organization-cutover-receipt-v1.json", &organization.CutoverReceipt{})
 	decodeFixture(t, "organization-work-packet-v1.json", &organization.WorkPacket{})
 	decodeFixture(t, "organization-delivery-session-v1.json", &organization.DeliverySession{})
 	decodeFixture(t, "organization-attempt-v1.json", &organization.Attempt{})
 	decodeFixture(t, "organization-occupancy-event-v1.json", &organization.OccupancyEvent{})
-	decodeFixture(t, "terminal-observation-v1.json", &terminal.Observation{})
-	decodeFixture(t, "terminal-adoption-plan-v1.json", &terminal.AdoptionPlan{})
+	decodeFixture(t, "terminal-observation-v2.json", &terminal.Observation{})
+	decodeFixture(t, "terminal-adoption-plan-v2.json", &terminal.AdoptionPlan{})
 }
 
 func TestFixturesValidateAgainstJSONSchemas(t *testing.T) {
 	pairs := map[string]string{
 		"execution-request.schema.json":                  "execution-request-v1.json",
 		"execution-receipt.schema.json":                  "execution-receipt-v1.json",
 		"capability-probe.schema.json":                   "capability-probe-v1.json",
 		"coordinator-lease.schema.json":                  "coordinator-lease-v1.json",
 		"unix-api-envelope.schema.json":                  "unix-api-request-v1.json",
 		"migrate_inspect.schema.json":                    "migrate-inspect-ready-v1.json",
 		"migrate_apply_result.schema.json":               "migrate-apply-result-v1.json",
 		"migrate_rollback_result.schema.json":            "migrate-rollback-result-v1.json",
@@ -95,26 +95,28 @@ func TestFixturesValidateAgainstJSONSchemas(t *testing.T) {
 		"governance_review_evidence.schema.json":         "governance-review-evidence-v1.json",
 		"governance_post_merge_evidence.schema.json":     "governance-post-merge-evidence-v1.json",
 		"governance_post_merge_record.schema.json":       "governance-post-merge-record-v1.json",
 		"governance_authorization.schema.json":           "governance-authorization-v1.json",
 		"organization_project.schema.json":               "organization-project-v1.json",
 		"organization_binding_event.schema.json":         "organization-binding-event-v1.json",
 		"organization_binding_receipt.schema.json":       "organization-binding-receipt-v1.json",
 		"organization_cutover_receipt.schema.json":       "organization-cutover-receipt-v1.json",
 		"organization_work_packet.schema.json":           "organization-work-packet-v1.json",
 		"organization_delivery_session.schema.json":      "organization-delivery-session-v1.json",
 		"organization_attempt.schema.json":               "organization-attempt-v1.json",
 		"organization_occupancy_event.schema.json":       "organization-occupancy-event-v1.json",
-		"terminal_observation.schema.json":               "terminal-observation-v1.json",
-		"terminal_adoption_plan.schema.json":             "terminal-adoption-plan-v1.json",
+		"terminal_observation.schema.json":               "terminal-observation-v2.json",
+		"terminal_adoption_plan.schema.json":             "terminal-adoption-plan-v2.json",
+		"terminal_observation_v1.schema.json":            "terminal-observation-v1.json",
+		"terminal_adoption_plan_v1.schema.json":          "terminal-adoption-plan-v1.json",
 	}
 	for schemaPath, fixturePath := range pairs {
 		schemaData, err := os.ReadFile(schemaPath)
 		if err != nil {
 			t.Fatal(err)
 		}
 		var schemaDocument any
 		if err := json.Unmarshal(schemaData, &schemaDocument); err != nil {
 			t.Fatal(err)
 		}
 		compiler := jsonschema.NewCompiler()
 		compiler.AssertFormat()
@@ -182,28 +184,28 @@ func TestFixturesValidateAgainstJSONSchemas(t *testing.T) {
 	assertFixtureMutationRejected(t, "governance_post_merge_evidence.schema.json", "governance-post-merge-evidence-v1.json", func(document map[string]any) {
 		document["default_branch_head"] = "/Users/operator/private"
 	})
 	assertFixtureMutationRejected(t, "governance_post_merge_record.schema.json", "governance-post-merge-record-v1.json", func(document map[string]any) {
 		document["receipt"].(map[string]any)["diagnostics"] = []any{map[string]any{"code": "provider.token"}}
 	})
 	assertFixtureMutationRejected(t, "governance_authorization.schema.json", "governance-authorization-v1.json", func(document map[string]any) {
 		document["git"].(map[string]any)["repository_path"] = "/Users/operator/private"
 	})
 	assertFixtureMutationRejected(t, "organization_project.schema.json", "organization-project-v1.json", func(document map[string]any) {
 		document["seats"].([]any)[0] = "integrator"
 	})
-	assertFixtureMutationRejected(t, "terminal_observation.schema.json", "terminal-observation-v1.json", func(document map[string]any) {
+	assertFixtureMutationRejected(t, "terminal_observation.schema.json", "terminal-observation-v2.json", func(document map[string]any) {
 		document["panes"].([]any)[0].(map[string]any)["provider"] = "codex"
 	})
-	assertFixtureMutationRejected(t, "terminal_adoption_plan.schema.json", "terminal-adoption-plan-v1.json", func(document map[string]any) {
+	assertFixtureMutationRejected(t, "terminal_adoption_plan.schema.json", "terminal-adoption-plan-v2.json", func(document map[string]any) {
 		document["entries"].([]any)[0].(map[string]any)["credential_state"] = "VERIFIED"
 	})
 	assertFixtureMutationRejected(t, "governance_authorization.schema.json", "governance-authorization-v1.json", func(document map[string]any) {
 		delete(document["review"].(map[string]any), "submitted_at")
 	})
 	assertFixtureMutationRejected(t, "governance_authorization.schema.json", "governance-authorization-v1.json", func(document map[string]any) {
 		document["review"].(map[string]any)["submitted_at"] = "not-a-timestamp"
 	})
 }
 
 func assertFixtureValidates(t *testing.T, schemaPath string, fixturePath string) {
 	t.Helper()
diff --git a/contracts/terminal_adoption_plan.schema.json b/contracts/terminal_adoption_plan.schema.json
index 9dd8889..a22e299 100644
--- a/contracts/terminal_adoption_plan.schema.json
+++ b/contracts/terminal_adoption_plan.schema.json
@@ -1,62 +1,62 @@
 {
   "$schema": "https://json-schema.org/draft/2020-12/schema",
   "$id": "https://zeroemployee.org/contracts/terminal_adoption_plan.schema.json",
   "title": "TerminalAdoptionPlan",
   "type": "object",
   "required": ["schema", "plan_id", "observation_id", "source", "planned_at", "maximum_age_seconds", "expected_sessions", "process_disposition", "entries"],
   "properties": {
-    "schema": { "const": "zeo.terminal-adoption-plan/v1" },
+    "schema": { "const": "zeo.terminal-adoption-plan/v2" },
     "plan_id": { "type": "string", "pattern": "^adoptionplan_[0-9a-f]{64}$" },
     "observation_id": { "type": "string", "pattern": "^observation_[0-9a-f]{64}$" },
     "source": { "$ref": "#/$defs/server" },
     "planned_at": { "type": "string", "format": "date-time" },
     "maximum_age_seconds": { "type": "integer", "minimum": 1 },
     "expected_sessions": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "type": "string", "minLength": 1 } },
     "process_disposition": { "const": "PRESERVE" },
     "entries": { "type": "array", "minItems": 1, "items": { "$ref": "#/$defs/entry" } }
   },
   "$defs": {
     "server": {
       "type": "object",
       "required": ["socket", "pid", "server_started_at"],
       "properties": {
         "socket": { "type": "string", "pattern": "^/", "minLength": 2 },
         "pid": { "type": "integer", "minimum": 1 },
         "server_started_at": { "type": "string", "format": "date-time" }
       },
       "additionalProperties": false
     },
     "pane_reference": {
       "type": "object",
-      "required": ["session_id", "window_id", "window_name", "pane_id", "pane_pid", "pane_created_at", "pane_tty"],
+      "required": ["session_id", "window_id", "window_name", "pane_id", "pane_pid", "pane_process_started_at", "pane_tty"],
       "properties": {
         "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
         "window_id": { "type": "string", "pattern": "^@[0-9]+$" },
         "window_name": { "type": "string" },
         "pane_id": { "type": "string", "pattern": "^%[0-9]+$" },
         "pane_pid": { "type": "integer", "minimum": 1 },
-        "pane_created_at": { "type": "string", "format": "date-time" },
+        "pane_process_started_at": { "type": "string", "format": "date-time" },
         "pane_tty": { "type": "string", "minLength": 1 }
       },
       "additionalProperties": false
     },
     "entry": {
       "type": "object",
       "required": ["session_name", "seat_tag", "seat_tag_authority", "disposition", "reason", "panes", "lifecycle_state", "identity_assurance", "credential_state", "control_state"],
       "properties": {
         "session_name": { "type": "string", "minLength": 1 },
         "seat_tag": { "type": "string" },
         "seat_tag_authority": { "const": "OBSERVED_METADATA" },
         "disposition": { "enum": ["ADOPT", "CREATE_REQUIRED", "CONFLICT", "UNVERIFIABLE"] },
         "reason": { "type": "string", "minLength": 1 },
         "panes": { "type": "array", "items": { "$ref": "#/$defs/pane_reference" } },
         "lifecycle_state": { "const": "OBSERVED_UNMANAGED" },
-        "identity_assurance": { "const": "TMUX_PANE_PID_AND_START" },
+        "identity_assurance": { "const": "TMUX_PANE_PID_AND_OS_START_SECONDS" },
         "credential_state": { "const": "UNKNOWN" },
         "control_state": { "const": "UNKNOWN" }
       },
       "additionalProperties": false
     }
   },
   "additionalProperties": false
 }
diff --git a/contracts/terminal_observation.schema.json b/contracts/terminal_observation.schema.json
index 0c77748..a9a7439 100644
--- a/contracts/terminal_observation.schema.json
+++ b/contracts/terminal_observation.schema.json
@@ -1,20 +1,20 @@
 {
   "$schema": "https://json-schema.org/draft/2020-12/schema",
   "$id": "https://zeroemployee.org/contracts/terminal_observation.schema.json",
   "title": "TerminalObservation",
   "type": "object",
   "required": ["schema", "observation_id", "observing_runtime_release_sha", "observed_at", "source", "sessions", "panes"],
   "properties": {
-    "schema": { "const": "zeo.terminal-observation/v1" },
+    "schema": { "const": "zeo.terminal-observation/v2" },
     "observation_id": { "type": "string", "pattern": "^observation_[0-9a-f]{64}$" },
     "observing_runtime_release_sha": { "type": "string", "pattern": "^[0-9a-f]{40}$" },
     "observed_at": { "type": "string", "format": "date-time" },
     "source": { "$ref": "#/$defs/server" },
     "sessions": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "$ref": "#/$defs/session" } },
     "panes": { "type": "array", "minItems": 1, "uniqueItems": true, "items": { "$ref": "#/$defs/pane" } }
   },
   "$defs": {
     "server": {
       "type": "object",
       "required": ["socket", "pid", "server_started_at"],
       "properties": {
@@ -26,32 +26,32 @@
     },
     "session": {
       "type": "object",
       "required": ["session_id", "session_name"],
       "properties": {
         "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
         "session_name": { "type": "string", "minLength": 1 }
       },
       "additionalProperties": false
     },
     "pane": {
       "type": "object",
-      "required": ["session_id", "session_name", "window_id", "window_name", "pane_id", "seat_tag", "dead", "pane_pid", "pane_created_at", "pane_tty", "current_command", "current_path"],
+      "required": ["session_id", "session_name", "window_id", "window_name", "pane_id", "seat_tag", "dead", "pane_pid", "pane_process_started_at", "pane_tty", "current_command", "current_path"],
       "properties": {
         "session_id": { "type": "string", "pattern": "^\\$[0-9]+$" },
         "session_name": { "type": "string", "minLength": 1 },
         "window_id": { "type": "string", "pattern": "^@[0-9]+$" },
         "window_name": { "type": "string" },
         "pane_id": { "type": "string", "pattern": "^%[0-9]+$" },
         "seat_tag": { "type": "string" },
````

