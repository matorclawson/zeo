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
)

func main() {
	if len(os.Args) != 2 {
		os.Exit(2)
	}
	var r struct {
		CallerUID         int    `json:"caller_uid"`
		Status            int    `json:"http_status"`
		Body              []byte `json:"body"`
		Outcome           string `json:"outcome"`
		Transport         string `json:"transport_outcome"`
		ResponseAvailable bool   `json:"response_available"`
		Cached            bool   `json:"cached"`
	}
	b, e := io.ReadAll(io.LimitReader(os.Stdin, (64<<20)+1))
	if e != nil || len(b) > 64<<20 {
		fail()
	}
	d := json.NewDecoder(bytes.NewReader(b))
	if d.Decode(&r) != nil || d.Decode(new(any)) != io.EOF || r.CallerUID != 65020 || r.Status != 200 || r.Outcome != "snapshot" || r.Transport != "response" || !r.ResponseAvailable || r.Cached {
		fail()
	}
	switch os.Args[1] {
	case "list":
		var entries []struct {
			Class struct {
				Name string `json:"name"`
			} `json:"class"`
		}
		if json.Unmarshal(r.Body, &entries) != nil || entries == nil {
			fail()
		}
		for _, e := range entries {
			if e.Class.Name != "ci-profrod-site" {
				fail()
			}
		}
		fmt.Printf("PASS fresh actual caller UID65020; class-scoped history entries=%d; no job submitted\n", len(entries))
	case "capacity":
		var c struct {
			Host struct {
				CPU    int   `json:"cpu_slots"`
				Memory int64 `json:"memory_bytes"`
				Budget bool  `json:"budget"`
			} `json:"host"`
			Live    *int `json:"live"`
			Classes []struct {
				Name        string `json:"name"`
				VCPU        int    `json:"vcpu"`
				Memory      int64  `json:"memory_bytes"`
				Concurrency int    `json:"concurrency"`
				Limit       int    `json:"time_limit_s"`
			} `json:"classes"`
		}
		if json.Unmarshal(r.Body, &c) != nil || c.Live == nil || *c.Live < 0 || c.Host.CPU != 8 || c.Host.Memory != 21474836480 || !c.Host.Budget || len(c.Classes) != 1 {
			fail()
		}
		v := c.Classes[0]
		if v.Name != "ci-profrod-site" || v.VCPU != 2 || v.Memory != 8589934592 || v.Concurrency != 1 || v.Limit != 10800 {
			fail()
		}
		fmt.Printf("PASS fresh class/budget readback; manager live=%d; host reservation/admission still separate\n", *c.Live)
	case "key":
		var m map[string]string
		if json.Unmarshal(r.Body, &m) != nil {
			fail()
		}
		b, e := base64.StdEncoding.DecodeString(m["public_key"])
		h := sha256.Sum256(b)
		if e != nil || len(b) != 32 || m["algorithm"] != "ed25519" || m["key_id"] != "bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0" || hex.EncodeToString(h[:]) != m["key_id"] {
			fail()
		}
		fmt.Println("PASS independently retained manager public-key binding")
	default:
		fail()
	}
}
func fail() {
	fmt.Fprintln(os.Stderr, "readback refused; preserve private reply for inspection")
	os.Exit(1)
}
