package receiptcontrol

import (
	"errors"
	"os"
	"path/filepath"
	"sync/atomic"
	"testing"
)

func TestCancellationDuringHeadRead(t *testing.T) {
	for _, tc := range []struct {
		name       string
		write      func(receipt, *atomic.Bool) error
		wantAppend bool
	}{
		{"exact-source-baseline", writeReceiptC, true}, {"bounded-fix", repairedWriteReceiptC, false},
	} {
		t.Run(tc.name, func(t *testing.T) {
			receiptFile = filepath.Join(t.TempDir(), "receipt")
			c := new(atomic.Bool)
			entered, release := make(chan struct{}), make(chan struct{})
			headOfFile = func(string) (string, error) { close(entered); <-release; return "genesis", nil }
			done := make(chan error, 1)
			go func() { done <- tc.write(receipt{Operation: "control"}, c) }()
			<-entered     // the initial cancellation check has already passed
			c.Store(true) // models the guard timeout during the head read
			close(release)
			err := <-done
			b, e := os.ReadFile(receiptFile)
			if e != nil {
				t.Fatal(e)
			}
			if tc.wantAppend {
				if err != nil || len(b) == 0 {
					t.Fatal("baseline did not reproduce late append", err, len(b))
				}
			}
			if !tc.wantAppend {
				if !errors.Is(err, errReceiptCancelled) || len(b) != 0 {
					t.Fatal("cancelled attribution appended", err, len(b))
				}
			}
		})
	}
}
