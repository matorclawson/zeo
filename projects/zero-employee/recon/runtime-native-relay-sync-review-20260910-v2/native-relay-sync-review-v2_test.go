// Independent actual coordinator sync review. Isolated CI only.
package service

import (
	"bytes"
	"context"
	"os"
	"path/filepath"
	"testing"

	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
)

func TestPrincipalReviewNativeRelaySyncPreservesNativeRows(t *testing.T) {
	for _, runtimeName := range []string{"claude", "unknown-runtime"} {
		t.Run(runtimeName, func(t *testing.T) {
			root, err := filepath.EvalSymlinks(t.TempDir())
			if err != nil {
				t.Fatal(err)
			}
			if err = os.Chmod(root, 0700); err != nil {
				t.Fatal(err)
			}
			if err = os.MkdirAll(filepath.Join(root, "terminal-activation"), 0700); err != nil {
				t.Fatal(err)
			}
			store := terminalactivation.ProjectStore{Root: root}
			relayRoot, err := store.RelayRoot("review")
			if err != nil {
				t.Fatal(err)
			}
			dir := filepath.Join(relayRoot, "instances")
			if err = os.MkdirAll(dir, 0700); err != nil {
				t.Fatal(err)
			}
			file := filepath.Join(dir, "native-sparring.json")
			raw := []byte("{\"schema_version\":1,\"seat_type\":\"sparring\",\"instance_id\":\"native-sparring\",\"runtime\":\"" + runtimeName + "\",\"runtime_address\":\"actual-provider-session\",\"status\":\"active\",\"write_authority\":\"ruling-only\",\"extension_preserve\":\"unknown-fields-must-survive\"}\n")
			if err = os.WriteFile(file, raw, 0600); err != nil {
				t.Fatal(err)
			}
			coordinator := Coordinator{RuntimeRoot: root}
			for tick := 0; tick < 2; tick++ {
				err = coordinator.syncProjectRelay(context.Background(), terminalactivation.ProjectPlan{ID: "review"}, ProjectStatus{})
				if runtimeName == "claude" && err != nil {
					t.Fatalf("native row stopped actual sync: %v", err)
				}
				if runtimeName != "claude" && (err == nil || err.Error() != "project.relay_foreign_instance") {
					t.Fatalf("unknown runtime not refused by actual sync: %v", err)
				}
				after, readErr := os.ReadFile(file)
				if readErr != nil || !bytes.Equal(raw, after) {
					t.Fatalf("sync changed native identity, authority or unknown fields: %s %v", after, readErr)
				}
			}
		})
	}
}
