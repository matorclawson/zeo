package receiptcontrol

import (
	"encoding/json"
	"errors"
	"os"
	"sync"
	"sync/atomic"
	"syscall"
	"time"
)

type receipt struct{ Time, ClaimedSeat, DerivedSeat, Operation, Detail, PeerAddr, NodeName, Prev string }

var receiptMu sync.Mutex
var receiptFile string
var receiptPath = &receiptFile
var headOfFile func(string) (string, error)
var errReceiptCancelled = errors.New("cancelled")

func clean(s string) string { return s }
func writeReceiptC(rec receipt, cancelled *atomic.Bool) error {
	rec.Time = time.Now().UTC().Format(time.RFC3339Nano)
	rec.ClaimedSeat = clean(rec.ClaimedSeat)
	rec.DerivedSeat = clean(rec.DerivedSeat)
	rec.Operation = clean(rec.Operation)
	rec.Detail = clean(rec.Detail)
	rec.PeerAddr = clean(rec.PeerAddr)
	rec.NodeName = clean(rec.NodeName)
	// receiptMu orders this process's own writers; the flock orders writers in OTHER processes. Both are needed: a
	// mutex cannot reach another zmsgd, and taking an flock twice in one process would deadlock nothing but would
	// let two goroutines interleave their head reads on the same descriptor.
	receiptMu.Lock()
	defer receiptMu.Unlock()
	f, err := os.OpenFile(*receiptPath, os.O_APPEND|os.O_CREATE|os.O_WRONLY, 0o600)
	if err != nil {
		return err
	}
	defer f.Close()
	if err := syscall.Flock(int(f.Fd()), syscall.LOCK_EX); err != nil {
		return err
	}
	defer syscall.Flock(int(f.Fd()), syscall.LOCK_UN)
	if cancelled != nil && cancelled.Load() {
		return errReceiptCancelled
	}
	head, err := headOfFile(*receiptPath)
	if err != nil {
		return err
	}
	rec.Prev = head
	b, err := json.Marshal(rec)
	if err != nil {
		return err
	}
	b = append(b, '\n')
	if _, err := f.Write(b); err != nil {
		return err
	}
	return nil
}

func repairedWriteReceiptC(rec receipt, cancelled *atomic.Bool) error {
	rec.Time = time.Now().UTC().Format(time.RFC3339Nano)
	rec.ClaimedSeat = clean(rec.ClaimedSeat)
	rec.DerivedSeat = clean(rec.DerivedSeat)
	rec.Operation = clean(rec.Operation)
	rec.Detail = clean(rec.Detail)
	rec.PeerAddr = clean(rec.PeerAddr)
	rec.NodeName = clean(rec.NodeName)
	// receiptMu orders this process's own writers; the flock orders writers in OTHER processes. Both are needed: a
	// mutex cannot reach another zmsgd, and taking an flock twice in one process would deadlock nothing but would
	// let two goroutines interleave their head reads on the same descriptor.
	receiptMu.Lock()
	defer receiptMu.Unlock()
	f, err := os.OpenFile(*receiptPath, os.O_APPEND|os.O_CREATE|os.O_WRONLY, 0o600)
	if err != nil {
		return err
	}
	defer f.Close()
	if err := syscall.Flock(int(f.Fd()), syscall.LOCK_EX); err != nil {
		return err
	}
	defer syscall.Flock(int(f.Fd()), syscall.LOCK_UN)
	if cancelled != nil && cancelled.Load() {
		return errReceiptCancelled
	}
	head, err := headOfFile(*receiptPath)
	if err != nil {
		return err
	}
	// The head read can stall too. A returned head cannot revive an
	// attribution attempt whose request has already timed out.
	if cancelled != nil && cancelled.Load() {
		return errReceiptCancelled
	}
	rec.Prev = head
	b, err := json.Marshal(rec)
	if err != nil {
		return err
	}
	b = append(b, '\n')
	if _, err := f.Write(b); err != nil {
		return err
	}
	return nil
}
