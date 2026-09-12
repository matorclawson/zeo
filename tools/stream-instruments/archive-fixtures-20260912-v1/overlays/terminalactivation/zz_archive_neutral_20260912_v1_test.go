// PROVES: Neutral O11 preserves provider-choice catalog refusal through actual Plan/teamChoices, with a valid-catalog control.
// PAID-FAILURE: The historical empty-choice negative cannot alone isolate unknown-field refusal.
// proven-at: UNQUALIFIED - source e971f373 plus this explicit test overlay requires isolated execution.
package terminalactivation

import (
	"bytes"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"os"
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

func TestArchiveNeutralProviderCatalogUnknownFieldStillRefuses(t *testing.T) {
	v := archiveNeutralFixtures(t)
	store, p := teamFixture(t)
	if _, err := store.ConfigureTeam(p.ID, allSelections(p, "codex-gpt")); err != nil {
		t.Fatal("configuration control failed")
	}
	if _, err := store.Plan(p.ID); err != nil {
		t.Fatal("valid catalog control failed")
	}
	path := filepath.Join(store.Root, "team-provider-choices.json")
	original, err := os.ReadFile(path)
	if err != nil || !bytes.HasSuffix(original, []byte("}")) {
		t.Fatal("catalog fixture unavailable")
	}
	quoted, _ := json.Marshal(v["O11"])
	mutated := append(bytes.Clone(original[:len(original)-1]), []byte(",\"secret\":"+string(quoted)+"}")...)
	if os.WriteFile(path, mutated, 0600) != nil {
		t.Fatal("catalog injection failed")
	}
	if _, err := store.Plan(p.ID); err == nil {
		t.Fatal("otherwise-valid catalog admitted unknown secret field")
	} else if strings.Contains(err.Error(), v["O11"]) {
		t.Fatal("catalog refusal leaked field value")
	}
	after, err := os.ReadFile(path)
	if err != nil || !bytes.Equal(after, mutated) {
		t.Fatal("refusal rewrote catalog evidence")
	}
	if os.WriteFile(path, original, 0600) != nil {
		t.Fatal("catalog restore failed")
	}
	if _, err := store.Plan(p.ID); err != nil {
		t.Fatal("restored positive catalog did not recover")
	}
	historical := []byte("{\"schema\":\"zeo.team-provider-choices/v1\",\"choices\":[],\"secret\":" + string(quoted) + "}")
	if os.WriteFile(path, historical, 0600) != nil {
		t.Fatal("historical-shape injection failed")
	}
	if _, err := store.Plan(p.ID); err == nil {
		t.Fatal("historical empty/unknown catalog became accepted")
	}
}
