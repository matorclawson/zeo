// PROVES: guest-only syscall credential and old vsock endpoint observations.
// PAID-FAILURE: RULING-436 reachable root RPC; native-worker SOW-16 separate regain tests.
// proven-at: UNPROVEN; Darwin execution requires a fresh admitted disposable guest.
package main

import (
	"encoding/json"
	"fmt"
	"os"
)

type observation struct {
	Instrument           string       `json:"instrument"`
	Action               string       `json:"action"`
	VMName               string       `json:"vm_name"`
	DeclaredConfigSHA256 string       `json:"declared_config_sha256"`
	LocalCID             uint32       `json:"local_cid"`
	Before               credentials  `json:"before"`
	After                *credentials `json:"after,omitempty"`
	SetuidErrno          *int         `json:"setuid_errno,omitempty"`
	SudoExit             *int         `json:"sudo_exit,omitempty"`
	SudoOutput           string       `json:"sudo_output,omitempty"`
	Endpoints            []endpoint   `json:"endpoints,omitempty"`
	Disposition          string       `json:"disposition"`
	Error                string       `json:"error,omitempty"`
}

type credentials struct {
	UID    int   `json:"uid"`
	EUID   int   `json:"euid"`
	GID    int   `json:"gid"`
	EGID   int   `json:"egid"`
	Groups []int `json:"groups"`
}

type endpoint struct {
	CID            uint32 `json:"cid"`
	Port           uint32 `json:"port"`
	Connected      bool   `json:"connected"`
	Errno          int    `json:"errno"`
	Classification string `json:"classification"`
}

// Root/provisioner authority and host observation must independently validate
// these facts. This fixture's own output is not a custody attestation.
func main() {
	o, err := execute(os.Args[1:])
	if err != nil {
		o.Error = err.Error()
		o.Disposition = "UNKNOWN"
	}
	if e := json.NewEncoder(os.Stdout).Encode(o); e != nil {
		fmt.Fprintln(os.Stderr, e)
		os.Exit(2)
	}
	if err != nil || (o.Disposition != "CREDENTIAL_REFUSALS_OBSERVED" && o.Disposition != "ENDPOINT_REFUSALS_OBSERVED") {
		os.Exit(1)
	}
}

func expectedCredentials(c credentials, uid, gid int) bool {
	return uid > 501 && gid > 0 && c.UID == uid && c.EUID == uid && c.GID == gid && c.EGID == gid && len(c.Groups) == 0
}

func endpointClass(cid, local uint32, connected bool, errno, refused, invalid, fault int) string {
	if connected {
		return "REACHABLE"
	}
	if errno == refused {
		return "CONNECTION_REFUSED"
	}
	if cid == 1 && local != 1 && (errno == invalid || errno == fault) {
		return "RESERVED_CID_UNADDRESSABLE"
	}
	return "INCONCLUSIVE"
}
