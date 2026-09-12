package releasesupport

import (
	"context"
	"errors"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

// Exercise the real script through its first signing boundary. The inert helper
// returns the inventory, then refuses sha256 before codesign or any credential
// operation can run. This tests filesystem effects, not source-text presence.
func TestPackageScriptDirectoryModesAndFreshOutput(t *testing.T) {
	script, err := filepath.Abs(filepath.Join("..", "..", "scripts", "package-zeo-runtime-v2.sh"))
	if err != nil {
		t.Fatal(err)
	}
	for _, mask := range []string{"0077", "0022"} {
		t.Run(mask, func(t *testing.T) {
			dir := t.TempDir()
			helper := filepath.Join(dir, "inert-helper")
			calls := filepath.Join(dir, "helper-calls")
			body := "#!/bin/bash\nset -eu\nprintf '%s\\n' \"$1\" >> \"$CALLS\"\ncase \"$1\" in\npackage-input) printf '%s\\n' zeo zeo-bootstrap zeo-cutover zeo-repo-check zeo-app-support zeo-native-runner zeo-release-support zeo-archive-audit zeo-org-governance ;;\nsha256) exit 73 ;;\n*) exit 74 ;;\nesac\n"
			if err := os.WriteFile(helper, []byte(body), 0700); err != nil {
				t.Fatal(err)
			}
			out := filepath.Join(dir, "fresh package")
			run := func(output string) (int, string) {
				t.Helper()
				ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
				defer cancel()
				cmd := exec.CommandContext(ctx, "/bin/bash", "-c", `umask "$1"; shift; exec /bin/bash "$@"`, "package-mode-fixture", mask, script, filepath.Join(dir, "zeo"), filepath.Join(dir, "manifest.json"), "0.13.0", "arm64", output)
				cmd.Env = []string{"HOME=" + dir, "PATH=/usr/bin:/bin:/usr/sbin:/sbin", "LC_ALL=C", "CALLS=" + calls, "ZEO_RELEASE_SUPPORT=" + helper, "ZEO_SIGNING_IDENTITY=Developer ID Application: Fixture Boundary", "ZEO_INSTALLER_SIGNING_IDENTITY=Developer ID Installer: Fixture Boundary (4CY8NU24K8)", "ZEO_INSTALLER_CERT_SHA256=" + strings.Repeat("a", 64), "ZEO_NOTARY_PROFILE=unused-fixture"}
				b, err := cmd.CombinedOutput()
				if ctx.Err() != nil {
					t.Fatalf("fixture deadline: %v: %s", ctx.Err(), b)
				}
				var exit *exec.ExitError
				if !errors.As(err, &exit) {
					t.Fatalf("expected deliberate helper refusal, got %v: %s", err, b)
				}
				return exit.ExitCode(), string(b)
			}
			if code, output := run(out); code != 73 {
				t.Fatalf("did not reach inert signing boundary: exit%d: %s", code, output)
			}
			for _, test := range []struct {
				path string
				mode os.FileMode
			}{{out, 0700}, {filepath.Join(out, "payload"), 0755}, {filepath.Join(out, "payload/usr"), 0755}, {filepath.Join(out, "payload/usr/local"), 0755}, {filepath.Join(out, "payload/usr/local/bin"), 0755}} {
				st, err := os.Lstat(test.path)
				if err != nil || !st.IsDir() || st.Mode().Perm() != test.mode {
					t.Fatalf("directory %s must have mode%04o: stat=%v err=%v", test.path, test.mode, st, err)
				}
			}
			got, err := os.ReadFile(calls)
			if err != nil || string(got) != "package-input\nsha256\n" {
				t.Fatalf("unexpected effect boundary: %q %v", got, err)
			}
			children, err := os.ReadDir(out)
			if err != nil || len(children) != 2 || children[0].Name() != "executable-names.txt" || children[1].Name() != "payload" {
				t.Fatalf("unexpected signing/package outputs: %v %v", children, err)
			}
			if code, output := run(out); code != 65 {
				t.Fatalf("existing output not refused: exit%d: %s", code, output)
			}
			link := filepath.Join(dir, "output-link")
			if err := os.Symlink(out, link); err != nil {
				t.Fatal(err)
			}
			if code, output := run(link); code != 65 {
				t.Fatalf("symlink output not refused: exit%d: %s", code, output)
			}
			after, err := os.ReadFile(calls)
			if err != nil || string(after) != string(got) {
				t.Fatalf("refused replay invoked helper: %q %v", after, err)
			}
		})
	}
}
