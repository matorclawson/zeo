// PROVES: framing rejects corrupt bindings and preserves exact original log bytes.
// PAID-FAILURE: native-worker SOW-16 requires a tested consumer, not producer-only claims.
// proven-at: UNPROVEN; tests must execute in the isolated builder.
package main

import (
	"bytes"
	"encoding/binary"
	"encoding/json"
	"io"
	"os"
	"path/filepath"
	"strings"
	"testing"

	"github.com/zeroemployeeorg/zero-employee/internal/nativecontroller"
)

func probe() nativecontroller.Request {
	return nativecontroller.Request{Schema: nativecontroller.Schema, Action: "probe", ConfigSHA256: strings.Repeat("a", 64), PolicySHA256: strings.Repeat("b", 64)}
}

func TestFrameUsesFourByteBigEndianAndExactJSON(t *testing.T) {
	r := probe()
	b, err := encode(r, nil)
	if err != nil {
		t.Fatal(err)
	}
	want := `{"schema":"zeo.native-control/v1","action":"probe","config_sha256":"` + strings.Repeat("a", 64) + `","policy_sha256":"` + strings.Repeat("b", 64) + `","request_id":"","plan_digest":"","head_sha":"","base_sha":"","base_ref":"","source_sha256":"","source_bytes":0}`
	if int(binary.BigEndian.Uint32(b[:4])) != len(want) || string(b[4:]) != want {
		t.Fatalf("unexpected frame %q", b)
	}
	if _, err := encode(r, []byte("extra")); err == nil {
		t.Fatal("accepted probe source")
	}
}

func TestDecodeRejectsMalformedAndForgedFrames(t *testing.T) {
	r := probe()
	// Independently specified wire bytes: no production encoder generates this baseline.
	raw := `{"schema":"zeo.native-control/v1","request_id":"","plan_digest":"","config_sha256":"` + r.ConfigSHA256 + `","source_sha256":"","head_sha":"","state":"READY","cleanup_complete":false,"log_sha256":"e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855","log_bytes":0}`
	frame := make([]byte, 4)
	binary.BigEndian.PutUint32(frame, uint32(len(raw)))
	frame = append(frame, raw...)
	if _, log, err := decode(r, frame); err != nil || len(log) != 0 {
		t.Fatalf("valid response refused %v", err)
	}
	for name, b := range map[string][]byte{"truncated": frame[:len(frame)-1], "trailing": append(append([]byte{}, frame...), 0), "forged config": bytes.Replace(frame, []byte(r.ConfigSHA256), []byte(strings.Repeat("c", 64)), 1), "fake stdout": []byte("PASS\n")} {
		t.Run(name, func(t *testing.T) {
			if _, _, err := decode(r, b); err == nil {
				t.Fatal("accepted invalid response")
			}
		})
	}
}

func TestOriginalBinaryLogAndBinding(t *testing.T) {
	r := probe()
	r.Action = "run"
	r.RequestID = strings.Repeat("1", 64)
	r.PlanDigest = strings.Repeat("2", 64)
	r.HeadSHA = strings.Repeat("3", 40)
	r.BaseSHA = strings.Repeat("4", 40)
	r.BaseRef = "main"
	r.SourceBytes = 3
	r.SourceSHA256 = nativecontroller.Digest([]byte("abc"))
	if _, err := encode(r, []byte("abd")); err == nil {
		t.Fatal("accepted changed source")
	}
	if _, err := encode(r, []byte("abc")); err != nil {
		t.Fatal(err)
	}
	log := []byte{'a', 0, 255, '\n'}
	zero := 0
	o := nativecontroller.Outcome{Schema: r.Schema, RequestID: r.RequestID, PlanDigest: r.PlanDigest, ConfigSHA256: r.ConfigSHA256, SourceSHA256: r.SourceSHA256, HeadSHA: r.HeadSHA, State: "PASS", ExitCode: &zero, CleanupComplete: true, LogSHA256: nativecontroller.Digest(log), LogBytes: int64(len(log))}
	var b bytes.Buffer
	if err := nativecontroller.WriteJSON(&b, o); err != nil {
		t.Fatal(err)
	}
	b.Write(log)
	_, got, err := decode(r, b.Bytes())
	if err != nil || !bytes.Equal(got, log) {
		t.Fatalf("log changed %v", err)
	}
	b.Bytes()[b.Len()-1] ^= 1
	if _, _, err := decode(r, b.Bytes()); err == nil {
		t.Fatal("accepted changed log")
	}
}

func TestMissingOrFailedTransportCannotPublishDecodedOutcome(t *testing.T) {
	dir := t.TempDir()
	b, err := json.Marshal(probe())
	if err != nil {
		t.Fatal(err)
	}
	rpath := filepath.Join(dir, "request.json")
	if err = os.WriteFile(rpath, b, 0600); err != nil {
		t.Fatal(err)
	}
	for _, status := range []string{"-1", "1", "255"} {
		out := filepath.Join(dir, "out-"+status)
		if err = run([]string{"decode", "--request", rpath, "--response", filepath.Join(dir, "response"), "--log-out", filepath.Join(dir, "log"), "--out", out, "--transport-exit", status}, io.Discard); err == nil {
			t.Fatal("accepted failed transport")
		}
		if _, err = os.Stat(out); !os.IsNotExist(err) {
			t.Fatal("published failed transport outcome")
		}
	}
}
