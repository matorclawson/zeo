# Qualification checkpoint v24 — ruling relationship revisions

Ruling checks previously chose a SOW by update date alone. Two revisions written on the same day could therefore use the older receipt or question state, depending on file order. This change selects a unique highest numeric/alphabetic revision, reports ambiguous references, and prevents another project's later SOW from satisfying the requester’s receipt.

Tests cover both file orders, receipt addition and removal, question closure, numeric/alphabetic sequence boundaries, duplicate tips, mixed revision schemes, cross-project references, and legacy date ordering. Full qualification is recorded separately in the signed receipt.

This is a prerequisite for durable ruling integration. Legacy path references still use the existing basename lookup. The work-ledger append store, authenticated socket verbs, mirrors, projections, distillation and remaining #717/#719 acceptance are still outstanding. No live ledger charter or operational activation is part of this change.

## Exact-head plan

```json
{
  "check_name": "ci/zeo/runtime",
  "colima": {
    "path": "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima",
    "sha256": "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf"
  },
  "commands": [
    "mkdir -m 0777 /tmp/zeo-publication",
    "chown -R nobody:$(id -g nobody) /woodpecker/src",
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-a4f2c66f-v1",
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

## Verified signed receipt

```json
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"ecfcf574cb71ec70ec28f0cb3e8dbf7ba3c036b38666526d07eea8cbd2d6721b","plan_id":"ci-review-a4f2c66f-v1","plan_digest":"6fc94a199f46f5f556866c5566d716d59a15a07981ae68ca20d04ed728e5efb4","repository":"rodriveracom/zero-employee","head_sha":"a4f2c66f374cd10fe120be1e3ba4f14e054e9f93","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"ccc78d859e5d9ea580b30703a416dcfa6342972137e9a9bdee01a7cb2cd2f985","generation":"corpusrelations1","created_at":"2026-09-21T13:55:46.545778Z"},"plan_digest":"6fc94a199f46f5f556866c5566d716d59a15a07981ae68ca20d04ed728e5efb4","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T13:55:57.185014Z","completed_at":"2026-09-21T14:03:41.712703Z","log_digest":"5f0fbe27b347e4add1341332ae437e13ec5fc7e74f50e6e5efb3cd678d5f28f6","log_bytes":23384,"signature":"HjOaS9TWwXKpRJA9LdSRRPGLrNaBhA0uuy9wQNMW62y49IEwCZYIC2khGgOsH3OHOSWgyTAVIWYQgHtjVn0SBg=="}

```

## Receipt-bound source publication

```json
{"receipt_digest":"sha256:be86278f9af8d7daed2cade9b710e9ca93c223016a02b064ac7e71c1b05bf415","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"ecfcf574cb71ec70ec28f0cb3e8dbf7ba3c036b38666526d07eea8cbd2d6721b","sha":"a4f2c66f374cd10fe120be1e3ba4f14e054e9f93","state":"PUBLISHED"}

```

## Capacity and clock

```text
Mon Sep 21 13:53:05 UTC 2026
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17889356   1315508  94% /
/dev/vdb1       40971488 15176500  23681556  40% /var/lib/docker
576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6  /home/rodbot.guest/.local/bin/woodpecker-cli
CLOCK_AND_CAPACITY_PASS
Mon Sep 21 14:04:30 UTC 2026
CLOCK_PASS_NO_CONTAINERS

```

Host capacity was restored by preserving the inactive uv cache on the external evidence volume; all 178,991 regular-file SHA256 hashes matched. Prior terminal guest receipt/source/log/outcome were archived and verified before qualified retirement. No candidate code ran on the host.

## Complete source and test delta

```diff
commit a4f2c66f374cd10fe120be1e3ba4f14e054e9f93
Author:     Mator Clawson <mator@aiautomators.club>
AuthorDate: Mon Sep 21 14:51:36 2026 +0100
Commit:     Mator Clawson <mator@aiautomators.club>
CommitDate: Mon Sep 21 14:51:36 2026 +0100

    Resolve ruling relationships against a unique SOW revision

diff --git a/internal/corpus/lint.go b/internal/corpus/lint.go
index 387f8bdd..7e88a405 100644
--- a/internal/corpus/lint.go
+++ b/internal/corpus/lint.go
@@ -85,7 +85,7 @@ func LintBytes(path string, data []byte, opts Options) Report {
 	return lintBytes(path, data, opts, nil, nil)
 }
 
-func lintBytes(path string, data []byte, opts Options, sowIndex, knownStems map[string]Document) Report {
+func lintBytes(path string, data []byte, opts Options, sowIndex map[string]relationTarget, knownStems map[string]Document) Report {
 	r := Report{Path: path, Findings: []Finding{}}
 	fm, body, err := ParseFrontmatter(data)
 	if errors.Is(err, ErrNoFrontmatter) {
diff --git a/internal/corpus/relations.go b/internal/corpus/relations.go
index b01b3787..8f038c56 100644
--- a/internal/corpus/relations.go
+++ b/internal/corpus/relations.go
@@ -83,23 +83,66 @@ func docKey(d Document) string {
 	return fmt.Sprintf("%s#%d", String(d.Frontmatter["sow"]), n)
 }
 
+type relationTarget struct {
+	Document
+	ambiguous bool
+}
+
+// Relationship references omit project and revision. Resolve only a unique tip
+// in one namespace; dates must not override an explicit revision sequence.
+func relationIndex(all []Document) map[string]relationTarget {
+	groups := map[string][]Document{}
+	for _, d := range all {
+		if key := docKey(d); key != "" {
+			groups[key] = append(groups[key], d)
+		}
+	}
+	index := map[string]relationTarget{}
+	for key, docs := range groups {
+		best := docs[0]
+		kind, rank := revRank(best.Frontmatter["rev"])
+		ties, ambiguous := 1, false
+		for _, d := range docs[1:] {
+			if String(d.Frontmatter["project"]) != String(best.Frontmatter["project"]) || filepath.Clean(filepath.Dir(d.Path)) != filepath.Clean(filepath.Dir(best.Path)) {
+				ambiguous = true
+			}
+			k, n := revRank(d.Frontmatter["rev"])
+			if k != kind {
+				ambiguous = true
+				continue
+			}
+			cmp := 0
+			if n > rank {
+				cmp = 1
+			} else if n < rank {
+				cmp = -1
+			}
+			if kind == "" {
+				// Preserve legacy date ordering only when neither has a revision.
+				if String(d.Frontmatter["rev"]) != "" || String(best.Frontmatter["rev"]) != "" {
+					ambiguous = true
+				}
+				cmp = strings.Compare(String(d.Frontmatter["updated"]), String(best.Frontmatter["updated"]))
+			}
+			if cmp > 0 {
+				best, rank, ties = d, n, 1
+			} else if cmp == 0 {
+				ties++
+			}
+		}
+		index[key] = relationTarget{best, ambiguous || ties != 1}
+	}
+	return index
+}
+
 // GradeCorpus uses the whole corpus for resolution even when targets contains one
 // file. This prevents single-file commit checks from losing the asker's receipt.
 func GradeCorpus(targets, all []Document, opts Options) []Report {
 	reports := make([]Report, 0, len(targets))
-	index := map[string]Document{}
+	index := relationIndex(all)
 	stems := map[string]Document{}
 	for _, d := range all {
 		stems[strings.TrimSuffix(filepath.Base(d.Path), ".md")] = d
-		if d.Frontmatter == nil {
-			continue
-		}
-		if key := docKey(d); key != "" {
-			old, ok := index[key]
-			if !ok || String(d.Frontmatter["updated"]) > String(old.Frontmatter["updated"]) {
-				index[key] = d
-			}
-		}
 	}
 	collisions := collisionFindings(targets, opts.Root)
 	streams := StreamIndex(all)
@@ -121,7 +164,7 @@ func GradeCorpus(targets, all []Document, opts Options) []Report {
 	}
 	return reports
 }
-func gradeRequesters(r *Report, d Document, index, stems map[string]Document, opts Options) {
+func gradeRequesters(r *Report, d Document, index map[string]relationTarget, stems map[string]Document, opts Options) {
 	rb := String(d.Frontmatter["requested_by"])
 	if rb == "" {
 		return
@@ -139,8 +182,10 @@ func gradeRequesters(r *Report, d Document, index, stems map[string]Document, op
 		if m := streamRefRE.FindStringSubmatch(e); m != nil {
 			n, _ := integer(m[2])
 			key := fmt.Sprintf("%s#%d", m[1], n)
-			if _, ok := index[key]; !ok {
+			if target, ok := index[key]; !ok {
 				r.add(severity(opts.CommitMode), "requested_by-ghost-stream-n", "requested_by names absent SOW "+e)
+			} else if target.ambiguous {
+				r.add(severity(opts.CommitMode), "requested_by-ambiguous-stream-n", "requested_by has no unique SOW revision: "+e)
 			}
 		} else {
 			m := pathRefRE.FindStringSubmatch(e)
@@ -153,7 +198,7 @@ func gradeRequesters(r *Report, d Document, index, stems map[string]Document, op
 		}
 	}
 }
-func gradeReceipts(r *Report, d Document, index, stems map[string]Document, opts Options) {
+func gradeReceipts(r *Report, d Document, index map[string]relationTarget, stems map[string]Document, opts Options) {
 	rb := String(d.Frontmatter["requested_by"])
 	if rb == "" || operatorForm(rb) {
 		return
@@ -167,7 +212,13 @@ func gradeReceipts(r *Report, d Document, index, stems map[string]Document, opts
 		var ok bool
 		if m := streamRefRE.FindStringSubmatch(e); m != nil {
 			n, _ := integer(m[2])
-			target, ok = index[fmt.Sprintf("%s#%d", m[1], n)]
+			var selected relationTarget
+			selected, ok = index[fmt.Sprintf("%s#%d", m[1], n)]
+			if selected.ambiguous {
+				r.add(severity(opts.CommitMode), "resolved-by-ambiguous-stream-n", "receipt has no unique asking SOW revision: "+e)
+				continue
+			}
+			target = selected.Document
 		} else if m := pathRefRE.FindStringSubmatch(e); m != nil {
 			target, ok = stems[strings.TrimSuffix(filepath.Base(m[1]), ".md")]
 		}
@@ -180,7 +231,7 @@ func gradeReceipts(r *Report, d Document, index, stems map[string]Document, opts
 		if numbered && sid != "" {
 			for _, later := range index {
 				ln, lok := Identity(later.Path, later.Frontmatter)
-				if lok && ln >= n && String(later.Frontmatter["sow"]) == sid && cites(later.Frontmatter, nnn) {
+				if !later.ambiguous && lok && ln >= n && String(later.Frontmatter["sow"]) == sid && String(later.Frontmatter["project"]) == String(target.Frontmatter["project"]) && filepath.Clean(filepath.Dir(later.Path)) == filepath.Clean(filepath.Dir(target.Path)) && cites(later.Frontmatter, nnn) {
 					receipt = true
 					break
 				}
@@ -191,7 +242,7 @@ func gradeReceipts(r *Report, d Document, index, stems map[string]Document, opts
 		}
 	}
 }
-func gradeResolves(r *Report, d Document, index map[string]Document, opts Options) {
+func gradeResolves(r *Report, d Document, index map[string]relationTarget, opts Options) {
 	v := d.Frontmatter["resolves"]
 	if v == nil {
 		return
@@ -213,6 +264,10 @@ func gradeResolves(r *Report, d Document, index map[string]Document, opts Option
 			r.add(severity(opts.CommitMode), "resolves-ghost-stream-n", "resolves names absent SOW "+e)
 			continue
 		}
+		if target.ambiguous {
+			r.add(severity(opts.CommitMode), "resolves-ambiguous-stream-n", "resolves has no unique SOW revision: "+e)
+			continue
+		}
 		questions, _ := target.Frontmatter["open_questions"].([]any)
 		var question map[string]any
 		for _, v := range questions {
diff --git a/internal/corpus/relations_revision_test.go b/internal/corpus/relations_revision_test.go
new file mode 100644
index 00000000..f1db5e1f
--- /dev/null
+++ b/internal/corpus/relations_revision_test.go
@@ -0,0 +1,114 @@
+package corpus
+
+import (
+	"fmt"
+	"testing"
+)
+
+func TestRulingRelationshipsSelectRevisionBeforeDate(t *testing.T) {
+	for _, revisions := range [][2]string{{"1", "2"}, {"9", "10"}, {"a", "b"}, {"z", "aa"}} {
+		for _, reverse := range []bool{false, true} {
+			for _, latestCloses := range []bool{false, true} {
+				t.Run(fmt.Sprintf("%s-%s/reverse=%t/closes=%t", revisions[0], revisions[1], reverse, latestCloses), func(t *testing.T) {
+					root := fixtureRoot(t)
+					makeRevision := func(rev, name string, closes bool) Document {
+						extra := "rev: " + rev + "\nopen_questions:\n- id: q\n  status: OPEN\n"
+						if closes {
+							extra = "rev: " + rev + "\nresolved_by: 'ruling: RULING-900'\nopen_questions:\n- id: q\n  status: RESOLVED\n"
+						}
+						return fixtureDoc(t, root, "projects/demo/sow/a/a-SOW-1-"+name+".md", sowText("a", "demo", 1, "FINDING", extra))
+					}
+					old := makeRevision(revisions[0], "old", !latestCloses)
+					current := makeRevision(revisions[1], "current", latestCloses)
+					ruling := fixtureDoc(t, root, "ruling/RULING-900-answer.md", "---\ngenre: ruling\nruling: '900'\nstatus: ACTIVE\nlanding_commit: self\nrequested_by: a#1\nresolves: [a#1#q]\n---\n")
+					all := []Document{old, current, ruling}
+					if reverse {
+						all = []Document{current, old, ruling}
+					}
+					report := GradeCorpus([]Document{ruling}, all, Options{Root: root, CurrentRev: 17, CommitMode: true})[0]
+					for _, code := range []string{"resolved-by-missing-citation", "resolves-missing-landed-closure"} {
+						if hasCode(report, code) == latestCloses {
+							t.Fatalf("wrong revision selected for %s: %#v", code, report)
+						}
+					}
+					if latestCloses && report.Status != "PASS" {
+						t.Fatalf("valid current receipt rejected: %#v", report)
+					}
+				})
+			}
+		}
+	}
+}
+
+func TestRulingRelationshipsRefuseAmbiguousTargets(t *testing.T) {
+	for _, scenario := range []string{"duplicate-tip", "cross-project", "mixed-revisions", "legacy-date-tie"} {
+		t.Run(scenario, func(t *testing.T) {
+			root := fixtureRoot(t)
+			rev, project := "rev: 2\n", "demo"
+			if scenario == "legacy-date-tie" {
+				rev = ""
+			}
+			a := fixtureDoc(t, root, "projects/demo/sow/a/a-SOW-1-first.md", sowText("a", "demo", 1, "FINDING", rev+"resolved_by: 'ruling: RULING-900'\nopen_questions:\n- id: q\n  status: RESOLVED\n"))
+			if scenario == "cross-project" {
+				project = "other"
+			}
+			if scenario == "mixed-revisions" {
+				rev = "rev: b\n"
+			}
+			b := fixtureDoc(t, root, "projects/"+project+"/sow/a/a-SOW-1-second.md", sowText("a", project, 1, "FINDING", rev))
+			ruling := fixtureDoc(t, root, "ruling/RULING-900-answer.md", "---\ngenre: ruling\nruling: '900'\nstatus: ACTIVE\nlanding_commit: self\nrequested_by: a#1\nresolves: [a#1#q]\n---\n")
+			for _, all := range [][]Document{{a, b, ruling}, {b, a, ruling}} {
+				report := GradeCorpus([]Document{ruling}, all, Options{Root: root, CurrentRev: 17, CommitMode: true})[0]
+				for _, code := range []string{"requested_by-ambiguous-stream-n", "resolved-by-ambiguous-stream-n", "resolves-ambiguous-stream-n"} {
+					if !hasCode(report, code) {
+						t.Fatalf("missing %s: %#v", code, report)
+					}
+				}
+				if report.Status != "FAIL" {
+					t.Fatalf("ambiguous target passed: %#v", report)
+				}
+			}
+		})
+	}
+}
+
+func TestLaterReceiptCannotCrossProject(t *testing.T) {
+	root := fixtureRoot(t)
+	ask := fixtureDoc(t, root, "projects/demo/sow/a/a-SOW-1-ask.md", sowText("a", "demo", 1, "FINDING", "rev: 1\n"))
+	foreign := fixtureDoc(t, root, "projects/other/sow/a/a-SOW-2-receipt.md", sowText("a", "other", 2, "FINDING", "rev: 1\nresolved_by: 'ruling: RULING-900'\n"))
+	ruling := fixtureDoc(t, root, "ruling/RULING-900-answer.md", "---\ngenre: ruling\nruling: '900'\nstatus: ACTIVE\nlanding_commit: self\nrequested_by: a#1\n---\n")
+	report := GradeCorpus([]Document{ruling}, []Document{ask, foreign, ruling}, Options{Root: root, CurrentRev: 17, CommitMode: true})[0]
+	if !hasCode(report, "resolved-by-missing-citation") {
+		t.Fatalf("foreign receipt accepted: %#v", report)
+	}
+}
+
+func TestRelationIndexLegacyDatesAndUniqueTip(t *testing.T) {
+	doc := func(path, rev, updated string) Document {
+		return Document{Path: "projects/demo/sow/a/" + path, Frontmatter: map[string]any{"sow": "a", "project": "demo", "n": 1, "rev": rev, "updated": updated}}
+	}
+	for _, tt := range []struct {
+		name string
+		docs []Document
+		want string
+	}{
+		{"legacy dates", []Document{doc("old.md", "", "2026-09-20"), doc("current.md", "", "2026-09-21")}, "current.md"},
+		{"revision beats date", []Document{doc("old.md", "1", "2026-09-21"), doc("current.md", "2", "2026-09-20")}, "current.md"},
+		{"unique higher tip", []Document{doc("old.md", "1", "2026-09-21"), doc("duplicate-old.md", "1", "2026-09-21"), doc("current.md", "2", "2026-09-21")}, "current.md"},
+	} {
+		t.Run(tt.name, func(t *testing.T) {
+			for _, reverse := range []bool{false, true} {
+				docs := append([]Document(nil), tt.docs...)
+				if reverse {
+					for i, j := 0, len(docs)-1; i < j; i, j = i+1, j-1 {
+						docs[i], docs[j] = docs[j], docs[i]
+					}
+				}
+				selected := relationIndex(docs)["a#1"]
+				if selected.ambiguous || selected.Path != "projects/demo/sow/a/"+tt.want {
+					t.Fatalf("wrong tip: %#v", selected)
+				}
+			}
+		})
+	}
+}

```

## Full gate log

```text
Note: switching to 'a4f2c66f374cd10fe120be1e3ba4f14e054e9f93'.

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
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "a4f2c66f374cd10fe120be1e3ba4f14e054e9f93"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L10:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L11:1s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:1s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L13:1s] go: downloading golang.org/x/text v0.14.0
[verification:L14:4s] go: downloading github.com/google/uuid v1.6.0
[verification:L15:8s] go: downloading modernc.org/libc v1.74.4
[verification:L16:14s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L17:14s] go: downloading modernc.org/mathutil v1.7.1
[verification:L18:14s] go: downloading modernc.org/memory v1.11.0
[verification:L19:14s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L20:29s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.388s
[verification:L21:29s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	1.295s
[verification:L22:31s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.133s
[verification:L23:46s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.310s
[verification:L24:47s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.026s
[verification:L25:57s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.691s
[verification:L26:57s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.689s
[verification:L27:57s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.037s
[verification:L28:70s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	13.323s
[verification:L29:134s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	73.887s
[verification:L30:134s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.147s
[verification:L31:134s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	37.940s
[verification:L32:146s] project registry valid
[verification:L33:146s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L34:146s]   zeo-app: PLANNED (verify-app)
[verification:L35:146s] [34mRunning Go Unit 1 gate...(B[m
[verification:L36:196s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.362s
[verification:L37:196s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.012s
[verification:L38:196s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.021s
[verification:L39:196s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.008s
[verification:L40:196s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L41:196s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L42:196s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L43:196s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.054s
[verification:L44:196s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L45:196s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.019s
[verification:L46:196s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L47:196s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.012s
[verification:L48:196s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L49:196s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.284s
[verification:L50:196s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.454s
[verification:L51:196s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.307s
[verification:L52:196s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.508s
[verification:L53:196s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.027s
[verification:L54:196s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.169s
[verification:L55:196s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.052s
[verification:L56:198s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.344s
[verification:L57:203s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.794s
[verification:L58:203s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.006s
[verification:L59:203s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.007s
[verification:L60:203s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.656s
[verification:L61:203s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L62:244s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	40.643s
[verification:L63:244s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.270s
[verification:L64:244s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.028s
[verification:L65:244s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.008s
[verification:L66:244s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	5.975s
[verification:L67:244s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	3.153s
[verification:L68:244s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.436s
[verification:L69:244s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.391s
[verification:L70:244s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	11.842s
[verification:L71:244s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	8.139s
[verification:L72:245s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.040s
[verification:L73:245s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.014s
[verification:L74:246s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.013s
[verification:L75:249s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	3.350s
[verification:L76:249s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.023s
[verification:L77:249s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.159s
[verification:L78:250s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.005s
[verification:L79:314s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	64.587s
[verification:L80:314s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	11.676s
[verification:L81:314s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.032s
[verification:L82:314s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.364s
[verification:L83:314s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.006s
[verification:L84:314s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	47.488s
[verification:L85:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	128.080s
[verification:L86:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	3.024s
[verification:L87:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.669s
[verification:L88:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.240s
[verification:L89:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.958s
[verification:L90:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.082s
[verification:L91:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	13.421s
[verification:L92:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.016s
[verification:L93:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	2.183s
[verification:L94:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.046s
[verification:L95:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.064s
[verification:L96:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.112s
[verification:L97:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.067s
[verification:L98:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.008s
[verification:L99:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.012s
[verification:L100:443s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L101:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.006s
[verification:L102:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.512s
[verification:L103:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.008s
[verification:L104:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.682s
[verification:L105:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.071s
[verification:L106:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.207s
[verification:L107:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.043s
[verification:L108:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.391s
[verification:L109:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.380s
[verification:L110:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.156s
[verification:L111:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	11.199s
[verification:L112:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.122s
[verification:L113:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.794s
[verification:L114:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.023s
[verification:L115:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.589s
[verification:L116:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.067s
[verification:L117:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.083s
[verification:L118:443s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	17.403s
[verification:L119:444s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.466s
[verification:L120:462s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.442s
[verification:L121:462s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	1.271s
[verification:L122:462s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.148s
[verification:L123:462s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.791s
[verification:L124:462s] [32m=== make verify-go GREEN ===(B[m
[verification:L125:462s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L126:462s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L127:462s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L128:462s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L129:462s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L130:462s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L131:462s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L132:462s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L133:462s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L134:462s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L135:462s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L136:462s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L137:462s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L138:462s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L139:462s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L140:462s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L141:462s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L142:462s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L143:462s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L144:462s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L145:462s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L146:462s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L147:462s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L148:462s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L149:462s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L150:462s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L151:462s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L152:462s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L153:462s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L154:462s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L155:462s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L156:462s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L157:462s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L158:462s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L159:462s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L160:462s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:54: process-handle signal; verify test owns the child
[verification:L161:462s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L162:462s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L163:462s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L164:462s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L165:462s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L166:462s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L167:462s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L168:462s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L169:462s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L170:462s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L171:462s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L172:462s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L173:462s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L174:462s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L175:462s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L176:462s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L177:462s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L178:462s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L179:462s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L180:462s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L181:462s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L182:462s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L183:462s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L184:462s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L185:462s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L186:462s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L187:462s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L188:462s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L189:462s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L190:462s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L191:462s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L192:462s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L193:463s] 
[verification:L194:463s] [32m=== make verify GREEN (registry + active projects) ===(B[m


```
