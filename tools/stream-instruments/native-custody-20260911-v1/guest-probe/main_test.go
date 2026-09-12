// PROVES: pure result classification refuses privilege, reachability and uncertainty.
// PAID-FAILURE: RULING-435 host execution prohibition and RULING-436 channel enumeration.
// proven-at: UNPROVEN; no test invokes execute, setuid, sudo, socket or any real guest action.
package main

import "testing"

func TestCredentialAdmission(t *testing.T) {
	c := credentials{UID: 502, EUID: 502, GID: 20, EGID: 20, Groups: []int{}}
	if !expectedCredentials(c, 502, 20) {
		t.Fatal("refused exact dropped credentials")
	}
	for _, bad := range []credentials{{UID: 502, EUID: 0, GID: 20, EGID: 20}, {UID: 502, EUID: 502, GID: 20, EGID: 0}, {UID: 502, EUID: 502, GID: 20, EGID: 20, Groups: []int{20}}} {
		if expectedCredentials(bad, 502, 20) {
			t.Fatal("accepted privileged or inherited groups")
		}
	}
	if expectedCredentials(c, 501, 20) || expectedCredentials(c, 502, 0) {
		t.Fatal("accepted forbidden identity")
	}
}

func TestEndpointClassification(t *testing.T) {
	for _, x := range []struct {
		cid       uint32
		connected bool
		errno     int
		want      string
	}{{0, true, 0, "REACHABLE"}, {2, false, 61, "CONNECTION_REFUSED"}, {3, false, 60, "INCONCLUSIVE"}, {3, false, 0, "INCONCLUSIVE"}, {3, false, 14, "INCONCLUSIVE"}, {1, false, 14, "RESERVED_CID_UNADDRESSABLE"}, {1, false, 22, "RESERVED_CID_UNADDRESSABLE"}, {1, false, 60, "INCONCLUSIVE"}} {
		if got := endpointClass(x.cid, 3, x.connected, x.errno, 61, 22, 14); got != x.want {
			t.Fatalf("%+v got %s", x, got)
		}
	}
}
