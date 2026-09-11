//go:build unix

package authorization

import (
	"os"

	"golang.org/x/sys/unix"
)

// lockFile/unlockFile mirror internal/organization/filelock_unix.go and
// internal/operator/lock_unix.go exactly in shape -- each existing package
// already keeps its own small unexported copy of this primitive rather than
// exporting one to share, so a third copy here matches the established
// local convention instead of introducing a new cross-package dependency
// for two lines of code.
func lockFile(file *os.File) error { return unix.Flock(int(file.Fd()), unix.LOCK_EX) }
func unlockFile(file *os.File)     { _ = unix.Flock(int(file.Fd()), unix.LOCK_UN) }
