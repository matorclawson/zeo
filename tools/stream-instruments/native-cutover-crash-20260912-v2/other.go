//go:build !darwin

// PROVES: non-Darwin execution refuses without attempting any cutover action.
// PAID-FAILURE: R435 forbids treating a build venue as the native service venue.
// proven-at: UNPROVEN.
package main

import "errors"

func execute([]string) error { return errors.New("actual admitted Darwin guest required") }
