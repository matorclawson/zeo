// PROVES: Neutral O02-O05 values traverse actual Go Git survey, redaction, rendering and durable filing.
// PAID-FAILURE: Archive filtering must not turn token-count/redaction fixtures into undetected labels.
// proven-at: UNQUALIFIED - source e971f373 plus this explicit test overlay requires isolated execution.
package orientation

import (
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"
)

func archiveNeutralFixtures(t *testing.T) map[string]string {
	t.Helper()
	b, err := os.ReadFile(os.Getenv("ZEO_ARCHIVE_NEUTRAL_FIXTURES"))
	if err != nil {
		t.Fatal("neutral fixture file is mandatory")
	}
	h := sha256.Sum256(b)
	if hex.EncodeToString(h[:]) != "d789d63ee44579814446efdee8d4930a5155028db43582cb64885bb45509e267" {
		t.Fatal("neutral fixture identity mismatch")
	}
	var f struct {
		Values map[string]string `json:"values"`
	}
	if json.Unmarshal(b, &f) != nil || len(f.Values) != 12 {
		t.Fatal("neutral fixture schema mismatch")
	}
	return f.Values
}

func TestArchiveNeutralColdStartActualGitSurveyAndFiling(t *testing.T) {
	v := archiveNeutralFixtures(t)
	target := t.TempDir()
	git := func(args ...string) string {
		t.Helper()
		a := append([]string{"-c", "core.hooksPath=/dev/null", "-C", target}, args...)
		c := exec.Command("/usr/bin/git", a...)
		c.Env = []string{"PATH=/usr/bin:/bin", "HOME=/nonexistent-archive-fixture", "GIT_CONFIG_NOSYSTEM=1", "GIT_CONFIG_GLOBAL=/dev/null", "GIT_TERMINAL_PROMPT=0", "LC_ALL=C"}
		out, err := c.Output()
		if err != nil {
			t.Fatal("local fixture Git operation failed")
		}
		return strings.TrimSpace(string(out))
	}
	git("init", "-b", "main")
	git("config", "user.name", "Archive fixture")
	git("config", "user.email", "fixture@example.invalid")
	fixtureWrite(t, filepath.Join(target, "go.mod"), "module fixture.invalid/archive\n")
	fixtureWrite(t, filepath.Join(target, "README.md"), "# Archive fixture\nRead-only survey fixture.\nThird meaningful line.\n")
	fixtureWrite(t, filepath.Join(target, "Makefile"), "verify:\n\ttouch ARCHIVE_MUST_NOT_RUN\ntest:\n\ttouch ARCHIVE_MUST_NOT_RUN\n")
	git("add", ".")
	git("commit", "-m", "Neutral archive survey fixture")
	git("remote", "add", "origin", "https://github.com/example/archive-fixture.git")
	git("update-ref", "refs/remotes/origin/main", "HEAD")
	git("symbolic-ref", "refs/remotes/origin/HEAD", "refs/remotes/origin/main")
	runner := func(repo string, args ...string) Evidence {
		if len(args) > 0 && args[0] == "gh" {
			return result(args, 1, "")
		}
		return RunReadOnly(repo, args...)
	}
	clean, err := RunFullSurvey(target, runner)
	if err != nil || clean.Results[0].CannotComplete != nil || clean.Results[0].Summary["remote"] != "github.com/example/archive-fixture" {
		t.Fatal("clean identity control failed")
	}
	if clean.Results[9].Summary["committed_credential_match_count"] != 0 {
		t.Fatal("clean credential-count control failed")
	}
	remote := "https://user:" + v["O02"] + "@github.com/example/archive-fixture.git?api_key=" + v["O03"] + "#" + v["O04"]
	git("remote", "set-url", "origin", remote)
	fixtureWrite(t, filepath.Join(target, "credential-fixture.txt"), "# TODO token="+v["O05"]+"\n")
	git("add", "--", "credential-fixture.txt")
	git("commit", "-m", "Add neutral detector fixture")
	headBefore := git("rev-parse", "HEAD")
	treeBefore := git("ls-files", "--stage")
	statusBefore := git("status", "--porcelain")
	survey, err := RunFullSurvey(target, runner)
	if err != nil || len(survey.Results) != 10 {
		t.Fatal("full survey failed")
	}
	if survey.Results[0].CannotComplete == nil || survey.Results[0].Summary["remote"] != "UNKNOWN" {
		t.Fatal("credential-bearing remote was accepted")
	}
	secretItem := survey.Results[9]
	if secretItem.CannotComplete != nil || secretItem.Summary["committed_credential_match_count"] != 1 {
		t.Fatal("detector-shaped neutral fixture was not counted once")
	}
	markerItem := survey.Results[8]
	if markerItem.Summary["marker_count"] != 1 || len(markerItem.Evidence) == 0 {
		t.Fatal("historical TODO marker path did not execute")
	}
	markerExpected := "credential-fixture.txt:1:# TODO token=[REDACTED github-token-shape]"
	markerSample, ok := markerItem.Summary["marker_sample"].([]string)
	if !ok || len(markerSample) != 1 || markerSample[0] != markerExpected || strings.TrimSpace(markerItem.Evidence[0].Stdout) != markerExpected {
		t.Fatal("marker sample or actual grep evidence lost expected redaction")
	}
	encoded, err := json.Marshal(survey)
	if err != nil {
		t.Fatal(err)
	}
	if !strings.Contains(string(encoded), "credential-fixture.txt:1:github-token-shape") {
		t.Fatal("safe location/class evidence lost")
	}
	body := RenderIstAufnahme(survey, "archive-fixture", 1, "", "")
	root := fixtureCorpus(t)
	filed, err := WriteIstAufnahme(root, "archive-fixture", survey)
	if err != nil || filed.Path == "" {
		t.Fatal("actual survey filing failed")
	}
	artifact, err := os.ReadFile(filed.Path)
	if err != nil {
		t.Fatal("filed artifact unavailable")
	}
	for _, text := range []string{string(encoded), body, string(artifact)} {
		for _, id := range []string{"O02", "O03", "O04", "O05"} {
			if strings.Contains(text, v[id]) {
				t.Fatal("neutral credential bytes escaped survey/render/file boundary")
			}
		}
	}
	if headBefore != git("rev-parse", "HEAD") || treeBefore != git("ls-files", "--stage") || statusBefore != git("status", "--porcelain") {
		t.Fatal("survey changed target Git state")
	}
	if _, err := os.Stat(filepath.Join(target, "ARCHIVE_MUST_NOT_RUN")); !os.IsNotExist(err) {
		t.Fatal("survey executed target-controlled code")
	}
}
