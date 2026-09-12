// PROVES: Neutral O01/O12 inputs reach the actual JWT/private-key parser and never enter its diagnostics.
// PAID-FAILURE: Archive filter plan a1df406d retains detector-shaped negative inputs after opaque-value removal.
// proven-at: UNQUALIFIED - source e971f373 plus this explicit test overlay requires isolated execution.
package delivery

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"os"
	"regexp"
	"strings"
	"testing"
	"time"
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
	var fixture struct {
		Values map[string]string `json:"values"`
	}
	if json.Unmarshal(b, &fixture) != nil || len(fixture.Values) != 12 {
		t.Fatal("neutral fixture schema mismatch")
	}
	return fixture.Values
}

func TestArchiveNeutralDeliveryInputsStillRefuseWithoutDisclosure(t *testing.T) {
	v := archiveNeutralFixtures(t)
	if !regexp.MustCompile(`^eyJ[A-Za-z0-9_-]{8,}\.[A-Za-z0-9_-]{8,}\.[A-Za-z0-9_-]{8,}$`).MatchString(v["O01"]) || !regexp.MustCompile(`^ghp_[A-Za-z0-9]{30,}$`).MatchString(v["O12"]) {
		t.Fatal("redaction input lost required detector shape")
	}
	poisoned := []byte(strings.Join([]string{"-----BEGIN " + "PRIVATE KEY-----", v["O01"], v["O12"], "archive-neutral-incomplete-key"}, "\n"))
	jwt, err := MintAppJWT(context.Background(), validAppIdentity(), fakeSecretSource{pem: poisoned}, time.Now())
	if err == nil || jwt != "" {
		t.Fatal("invalid private-key input gained a token")
	}
	diagnostic, ok := err.(DiagnosticError)
	if !ok || diagnostic.Code != "app_auth.private_key_pem_invalid" {
		t.Fatal("wrong refusal cause")
	}
	for _, text := range []string{err.Error(), diagnostic.Code} {
		for _, id := range []string{"O01", "O12"} {
			if strings.Contains(text, v[id]) {
				t.Fatal("neutral provider-shaped bytes leaked into diagnostics")
			}
		}
	}
	_, pem := generateTestRSAKeyPEM(t, 2048)
	valid, err := MintAppJWT(context.Background(), validAppIdentity(), fakeSecretSource{pem: pem}, time.Now())
	if err != nil || len(strings.Split(valid, ".")) != 3 {
		t.Fatal("positive generated-key control failed")
	}
}
