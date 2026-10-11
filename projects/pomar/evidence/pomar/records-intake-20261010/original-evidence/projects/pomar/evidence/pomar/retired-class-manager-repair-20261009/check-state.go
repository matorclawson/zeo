package main

import (
	"bytes"
	"crypto/sha256"
	"encoding/base64"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"io"
	"os"
	"reflect"
	"regexp"
	"strings"
)

func main() {
	if len(os.Args) != 3 && !(len(os.Args) == 4 && os.Args[1] == "history-preserved") {
		fail()
	}
	f, err := os.Open(os.Args[2])
	if err != nil {
		fail()
	}
	defer f.Close()
	b, err := io.ReadAll(io.LimitReader(f, (64<<20)+1))
	if err != nil || len(b) > 64<<20 {
		fail()
	}
	decode := func(b []byte, v any) {
		d := json.NewDecoder(bytes.NewReader(b))
		if d.Decode(v) != nil || d.Decode(new(any)) != io.EOF {
			fail()
		}
	}
	switch os.Args[1] {
	case "history-preserved":
		rows := func(b []byte) map[string]map[string]any {
			var a []map[string]any
			d := json.NewDecoder(bytes.NewReader(b))
			d.UseNumber()
			if d.Decode(&a) != nil || d.Decode(new(any)) != io.EOF || a == nil {
				fail()
			}
			out := map[string]map[string]any{}
			for _, r := range a {
				id, ok := r["attempt"].(string)
				if !ok || id == "" || out[id] != nil {
					fail()
				}
				out[id] = r
			}
			return out
		}
		old := rows(b)
		f2, err := os.Open(os.Args[3])
		if err != nil {
			fail()
		}
		defer f2.Close()
		b2, err := io.ReadAll(io.LimitReader(f2, (64<<20)+1))
		if err != nil || len(b2) > 64<<20 {
			fail()
		}
		current := rows(b2)
		for id, r := range old {
			if !reflect.DeepEqual(r, current[id]) {
				fail()
			}
		}
		fmt.Printf("PASS all %d prior history records preserved\n", len(old))
	case "idle", "legacy-id":
		var rows []struct {
			State   string
			Attempt string
			Class   struct{ Name string }
		}
		decode(b, &rows)
		if rows == nil {
			fail()
		}
		for _, r := range rows {
			switch r.State {
			case "exited", "failed", "stopped", "timed-out", "lost":
			default:
				fail()
			}
		}
		if os.Args[1] == "idle" {
			fmt.Printf("PASS owner history: %d terminal attempts retained\n", len(rows))
			return
		}
		for _, r := range rows {
			if r.Class.Name == "ci" || r.Class.Name == "" {
				if !regexp.MustCompile(`^[a-zA-Z0-9][a-zA-Z0-9._-]{0,127}$`).MatchString(r.Attempt) {
					fail()
				}
				fmt.Print(r.Attempt)
				return
			}
		}
		fail()
	case "key":
		var k struct {
			Algorithm string `json:"algorithm"`
			KeyID     string `json:"key_id"`
			PublicKey string `json:"public_key"`
		}
		decode(b, &k)
		raw, e := base64.StdEncoding.DecodeString(k.PublicKey)
		h := sha256.Sum256(raw)
		if e != nil || len(raw) != 32 || k.Algorithm != "ed25519" || k.KeyID != "bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0" || hex.EncodeToString(h[:]) != k.KeyID {
			fail()
		}
		fmt.Println("PASS retained manager public-key binding")
	case "denied":
		s := strings.TrimSpace(string(b))
		at := strings.LastIndex(s, "\n")
		if at < 0 || s[at+1:] != "403" {
			fail()
		}
		var r struct{ Reason string }
		decode([]byte(s[:at]), &r)
		if r.Reason != "class-not-allowed" {
			fail()
		}
		fmt.Println("PASS actual legacy-class access refused")
	default:
		fail()
	}
}

func fail() { fmt.Fprintln(os.Stderr, "State check refused; retain private observation"); os.Exit(1) }
