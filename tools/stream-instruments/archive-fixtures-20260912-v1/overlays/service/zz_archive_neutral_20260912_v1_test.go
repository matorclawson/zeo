// PROVES: Neutral O06/O07 process identifiers preserve refusal before any process-command lookup.
// PAID-FAILURE: Archive filtering must not erase the conflicting identity that protects an unrelated process.
// proven-at: UNQUALIFIED - source e971f373 plus this explicit test overlay requires isolated execution.
package service

import (
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"os"
	"path/filepath"
	"testing"

	"github.com/zeroemployeeorg/zero-employee/internal/domain"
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

func TestArchiveNeutralProcessOwnershipMismatchStillRefuses(t *testing.T) {
	v := archiveNeutralFixtures(t)
	dir := t.TempDir()
	file := filepath.Join(dir, "identity.json")
	marker := filepath.Join(dir, "ps-called")
	if v["O06"] == v["O07"] {
		t.Fatal("conflicting equality groups collapsed")
	}
	if err := os.WriteFile(filepath.Join(dir, "ps"), []byte("#!/bin/sh\nprintf called > \"$ZEO_ARCHIVE_PS_MARKER\"\nprintf '%s\\n' \"$ZEO_ARCHIVE_PROCESS_LINE\"\n"), 0700); err != nil {
		t.Fatal(err)
	}
	t.Setenv("PATH", dir)
	t.Setenv("ZEO_ARCHIVE_PS_MARKER", marker)
	t.Setenv("ZEO_ARCHIVE_PROCESS_LINE", "archive-fixture-exe --token "+v["O07"])
	identity := domain.ProcessIdentity{Token: v["O07"], PID: 17, Executable: "archive-fixture-exe", IdentityFile: file}
	write := func(token string, pid int) {
		t.Helper()
		b, err := json.Marshal(map[string]any{"token": token, "pid": pid})
		if err != nil {
			t.Fatal(err)
		}
		if os.WriteFile(file, b, 0600) != nil {
			t.Fatal("identity fixture write failed")
		}
	}
	manager := ProcessManager{}
	write(v["O06"], 17)
	owned, err := manager.ExactOwner(identity)
	if err != nil || owned {
		t.Fatal("conflicting neutral token gained process ownership")
	}
	if _, err := os.Stat(marker); !os.IsNotExist(err) {
		t.Fatal("token mismatch reached process-command lookup")
	}
	write(v["O07"], 18)
	owned, err = manager.ExactOwner(identity)
	if err != nil || owned {
		t.Fatal("PID mismatch gained process ownership")
	}
	if _, err := os.Stat(marker); !os.IsNotExist(err) {
		t.Fatal("PID mismatch reached process-command lookup")
	}
	write(v["O07"], 17)
	owned, err = manager.ExactOwner(identity)
	if err != nil || !owned {
		t.Fatal("matching identity and inert process-command control failed")
	}
	if _, err := os.Stat(marker); err != nil {
		t.Fatal("positive control did not reach process-command lookup")
	}
}
