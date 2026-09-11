//go:build !darwin

// PROVES: non-Darwin execution cannot run the actual guest probe.
// PAID-FAILURE: RULING-435 prohibits substituting a host identity in native tests.
// proven-at: UNPROVEN; isolated negative-control execution required.
package main

import "errors"

func execute(args []string) (observation, error) {
	return observation{Instrument: "native-custody-20260911-v1"}, errors.New("Darwin disposable guest required")
}
