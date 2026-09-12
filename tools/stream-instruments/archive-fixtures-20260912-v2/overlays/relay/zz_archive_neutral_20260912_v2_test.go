// PROVES: Neutral O08-O10 inputs retain actual tolerant-read redaction, explicit degradation and strict mutation refusal.
// PAID-FAILURE: Archive filtering must preserve the malformed/unknown input and its equality assertions.
// proven-at: UNQUALIFIED - source e971f373 plus this explicit test overlay requires isolated execution.
package relay

import (
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"io/fs"
	"os"
	"path/filepath"
	"reflect"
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
func archiveRelaySnapshot(t *testing.T, root string) map[string]string {
	t.Helper()
	snapshot := map[string]string{}
	err := filepath.WalkDir(root, func(path string, entry fs.DirEntry, err error) error {
		if err != nil {
			return err
		}
		info, err := entry.Info()
		if err != nil {
			return err
		}
		rel, err := filepath.Rel(root, path)
		if err != nil {
			return err
		}
		if entry.IsDir() {
			snapshot[rel] = info.Mode().String()
			return nil
		}
		if !info.Mode().IsRegular() {
			return fmt.Errorf("unexpected fixture entry")
		}
		b, err := os.ReadFile(path)
		if err != nil {
			return err
		}
		h := sha256.Sum256(b)
		snapshot[rel] = fmt.Sprintf("%s:%d:%x", info.Mode(), info.ModTime().UnixNano(), h)
		return nil
	})
	if err != nil {
		t.Fatal("snapshot failed")
	}
	return snapshot
}
func archiveRelayNoLeak(t *testing.T, view Record, value string) {
	t.Helper()
	b, err := canonical(view)
	if err != nil {
		t.Fatal("view encoding failed")
	}
	if strings.Contains(string(b), value) {
		t.Fatal("unknown fixture value leaked into read projection")
	}
}

func TestArchiveNeutralRelayUnknownRoleAndFieldsStayReadOnly(t *testing.T) {
	v := archiveNeutralFixtures(t)
	s := testStore(t)
	sendTest(t, s)
	clean := s.ReadView("resolve", "", "master-1")
	if ReadViewExit(clean) != 0 || len(clean["rows"].([]Record)) != 1 {
		t.Fatal("clean role control failed")
	}
	r, err := s.rawInstance("master-1")
	if err != nil {
		t.Fatal(err)
	}
	r["seat_type"] = "private-future-role"
	r["future_context"] = Record{"secret": v["O08"]}
	if s.write("instances", "master-1.json", r) != nil {
		t.Fatal("fixture injection failed")
	}
	root, err := s.Root()
	if err != nil {
		t.Fatal(err)
	}
	before := archiveRelaySnapshot(t, root)
	view := s.ReadView("resolve", "", "master-1")
	if ReadViewExit(view) != 0 || !diagnosticHas(view, "unsupported_role") || !diagnosticHas(view, "unsupported_fields_omitted") {
		t.Fatal("unknown role/field classification changed")
	}
	rows := view["rows"].([]Record)
	if len(rows) != 1 || rows[0]["declared_role"] != nil || rows[0]["role_supported"] != false {
		t.Fatal("future role became known authority")
	}
	archiveRelayNoLeak(t, view, v["O08"])
	archiveRelayNoLeak(t, view, "private-future-role")
	if _, err := s.LoadInstance("master-1"); err == nil {
		t.Fatal("strict instance reader admitted unknown role")
	}
	if !reflect.DeepEqual(before, archiveRelaySnapshot(t, root)) {
		t.Fatal("inspection/refusal changed durable bytes or timestamps")
	}
}

func TestArchiveNeutralRelayInvalidBodyCannotBecomeSuccessfulEmpty(t *testing.T) {
	v := archiveNeutralFixtures(t)
	s := testStore(t)
	message := sendTest(t, s)
	clean := s.ReadView("receive", "", "sparring-1")
	if ReadViewExit(clean) != 0 || len(clean["rows"].([]Record)) != 1 {
		t.Fatal("clean inbox control failed")
	}
	message["body"] = Record{"secret": v["O09"]}
	if s.write("messages", "msg_fixture.json", message) != nil {
		t.Fatal("fixture injection failed")
	}
	root, err := s.Root()
	if err != nil {
		t.Fatal(err)
	}
	before := archiveRelaySnapshot(t, root)
	view := s.ReadView("receive", "", "sparring-1")
	if ReadViewExit(view) != 3 || view["status"] != "partial" || len(view["rows"].([]Record)) != 0 || !diagnosticHas(view, "invalid_field") {
		t.Fatal("invalid body was silently accepted or erased")
	}
	archiveRelayNoLeak(t, view, v["O09"])
	if !reflect.DeepEqual(before, archiveRelaySnapshot(t, root)) {
		t.Fatal("invalid-body read changed durable state")
	}
}

func TestArchiveNeutralRelayCanonicalRefusalAndMutationControl(t *testing.T) {
	v := archiveNeutralFixtures(t)
	t.Run("canonical schema", func(t *testing.T) {
		s := testStore(t)
		bootstrapTest(t, s)
		clean := s.ReadView("status", "", "")
		if ReadViewExit(clean) != 0 {
			t.Fatal("valid canonical control failed")
		}
		b, err := json.Marshal(Record{"schema_version": 900, "secret": v["O10"]})
		if err != nil {
			t.Fatal(err)
		}
		if s.writeBytes("", "principal-authority.json", b) != nil {
			t.Fatal("canonical fixture injection failed")
		}
		root, err := s.Root()
		if err != nil {
			t.Fatal(err)
		}
		before := archiveRelaySnapshot(t, root)
		view := s.ReadView("status", "", "")
		if ReadViewExit(view) != 3 || !diagnosticHas(view, "canonical_identity_unavailable") {
			t.Fatal("bad canonical schema was silently accepted")
		}
		archiveRelayNoLeak(t, view, v["O10"])
		if _, err := s.Resolve("principal", ""); err == nil {
			t.Fatal("strict canonical resolver accepted bad schema")
		}
		if !reflect.DeepEqual(before, archiveRelaySnapshot(t, root)) {
			t.Fatal("canonical read/refusal changed durable state")
		}
	})
	t.Run("strict mutation", func(t *testing.T) {
		s := testStore(t)
		sendTest(t, s)
		r, err := s.rawInstance("master-1")
		if err != nil {
			t.Fatal(err)
		}
		r["future_authority"] = v["O10"]
		if s.write("instances", "master-1.json", r) != nil {
			t.Fatal("unknown-authority injection failed")
		}
		// Send establishes persistent coordination metadata before strict loading.
		// Use its real ordered lock mechanism before taking the immutable baseline.
		lockEntered := false
		if err := s.messageLock("msg_archive_refusal", func() error {
			lockEntered = true
			return nil
		}); err != nil || !lockEntered {
			t.Fatal("inert message coordination fixture failed")
		}
		root, err := s.Root()
		if err != nil {
			t.Fatal(err)
		}
		before := archiveRelaySnapshot(t, root)
		view := s.ReadView("resolve", "", "master-1")
		if ReadViewExit(view) != 0 || !diagnosticHas(view, "unsupported_fields_omitted") {
			t.Fatal("tolerant unknown-field read failed")
		}
		archiveRelayNoLeak(t, view, v["O10"])
		if _, err := s.Send(SendOptions{From: "master-1", To: "sparring-1", Kind: "follow-up", Body: "Must refuse before publication.", MessageID: "msg_archive_refusal", ConversationID: "conversation-1"}); err == nil {
			t.Fatal("strict mutation accepted future authority")
		}
		if _, err := os.Stat(filepath.Join(root, "messages", "msg_archive_refusal.json")); !os.IsNotExist(err) {
			t.Fatal("refused mutation published a message")
		}
		if !reflect.DeepEqual(before, archiveRelaySnapshot(t, root)) {
			t.Fatal("refused mutation changed durable state")
		}
	})
}
