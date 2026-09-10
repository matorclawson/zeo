//go:build !unix

package authorization

import (
	"errors"
	"os"
)

func lockFile(_ *os.File) error { return errors.New("authorization.attempt_lock_unsupported") }
func unlockFile(_ *os.File)     {}
