package main

import (
	"os"
	"os/exec"
	"strings"
	"testing"
)

// Re-enter the actual main function in the already compiled test executable.
// No candidate source compilation, provider connection or credential is needed.
func TestRuntimePublicationActualMainDispatch(t *testing.T) {
	if os.Getenv("ZEO_RELEASE_PUBLICATION_MAIN_TEST") == "1" {
		os.Args = []string{"zeo-release-support", "runtime-publication", "check", "--plan", "relative", "--plan-sha256", strings.Repeat("a", 64), "--assets", "relative"}
		main()
		return
	}
	executable, e := os.Executable()
	if e != nil {
		t.Fatal(e)
	}
	cmd := exec.Command(executable, "-test.run=^TestRuntimePublicationActualMainDispatch$")
	cmd.Env = []string{"ZEO_RELEASE_PUBLICATION_MAIN_TEST=1"}
	b, e := cmd.CombinedOutput()
	if exit, ok := e.(*exec.ExitError); !ok || exit.ExitCode() != 1 {
		t.Fatalf("actual main exit=%v output=%s", e, b)
	}
	if string(b) != "REFUSED: absolute plan and independently reviewed SHA256 required\n" {
		t.Fatalf("actual dispatcher did not reach publication contract: %s", b)
	}
}
