//go:build darwin

// PROVES: actual Darwin credential syscalls and AF_VSOCK connection results.
// PAID-FAILURE: RULING-436 CID0/2/local reachable; SOW-16 sudo denial alone is insufficient.
// proven-at: UNPROVEN; no host execution and no claim that a socket error proves all channels closed.
package main

import (
	"context"
	"errors"
	"fmt"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"runtime"
	"syscall"
	"time"
	"unsafe"

	"github.com/zeroemployeeorg/zero-employee/internal/operator"
)

const contractPath = "/private/etc/zeo-native/qualification-v1.json"

type guestContract struct {
	Schema                 string `json:"schema"`
	VMName                 string `json:"vm_name"`
	BuildUID               int    `json:"build_uid"`
	BuildGID               int    `json:"build_gid"`
	ControllerConfigSHA256 string `json:"controller_config_sha256"`
}

func loadContract() (guestContract, error) {
	var c guestContract
	for p := contractPath; ; p = filepath.Dir(p) {
		i, err := os.Lstat(p)
		if err != nil {
			return c, err
		}
		s, ok := i.Sys().(*syscall.Stat_t)
		if !ok || s.Uid != 0 || i.Mode()&os.ModeSymlink != 0 || i.Mode().Perm()&0022 != 0 {
			return c, errors.New("qualification contract and ancestors must be root protected")
		}
		if p == contractPath {
			if !i.Mode().IsRegular() || i.Mode().Perm() != 0644 {
				return c, errors.New("contract must be root-owned regular0644")
			}
		} else if !i.IsDir() {
			return c, errors.New("contract ancestor not directory")
		}
		if p == "/" {
			break
		}
	}
	f, err := os.Open(contractPath)
	if err != nil {
		return c, err
	}
	defer f.Close()
	b, err := io.ReadAll(io.LimitReader(f, 16385))
	if err != nil || len(b) > 16384 {
		return c, errors.New("contract unreadable or oversized")
	}
	if err = operator.Decode(b, &c); err != nil {
		return c, err
	}
	if c.Schema != "zeo.native-qualification/v1" || !regexp.MustCompile(`^zeo-native-qualification-[a-z0-9-]+$`).MatchString(c.VMName) || c.BuildUID <= 501 || c.BuildGID <= 0 || !regexp.MustCompile(`^[0-9a-f]{64}$`).MatchString(c.ControllerConfigSHA256) {
		return c, errors.New("invalid fixed guest contract")
	}
	return c, nil
}

func currentCredentials() (credentials, error) {
	g, err := syscall.Getgroups()
	if g == nil {
		g = []int{}
	}
	return credentials{UID: syscall.Getuid(), EUID: syscall.Geteuid(), GID: syscall.Getgid(), EGID: syscall.Getegid(), Groups: g}, err
}

// Apple SDK sys/socket.h: AF_VSOCK=40. sys/vsock.h: packed 12-byte
// sockaddr_vm and _IOR('s',209,uint32_t)=0x400473d1. No C compiler/cgo or
// third-party socket implementation is required. These must be requalified
// against the actual guest kernel; cross-compilation proves only construction.
const afVsock = 40
const getLocalCID = 0x400473d1

type sockaddrVM struct {
	Len      uint8
	Family   uint8
	Reserved uint16
	Port     uint32
	CID      uint32
}
type pollFD struct {
	FD      int32
	Events  int16
	Revents int16
}

func localCID() (uint32, error) {
	fd, err := syscall.Socket(afVsock, syscall.SOCK_STREAM, 0)
	if err != nil {
		return 0, err
	}
	defer syscall.Close(fd)
	var cid uint32
	_, _, e := syscall.Syscall(syscall.SYS_IOCTL, uintptr(fd), getLocalCID, uintptr(unsafe.Pointer(&cid)))
	runtime.KeepAlive(&cid)
	if e != 0 {
		return 0, e
	}
	if cid <= 2 || cid == ^uint32(0) {
		return 0, errors.New("non-guest or reserved local vsock CID")
	}
	return cid, nil
}

func connectEndpoint(cid, local uint32) endpoint {
	e := endpoint{CID: cid, Port: 8080}
	fd, err := syscall.Socket(afVsock, syscall.SOCK_STREAM, 0)
	if err != nil {
		e.Errno = errnoOf(err)
		e.Classification = "INCONCLUSIVE"
		return e
	}
	defer syscall.Close(fd)
	if err = syscall.SetNonblock(fd, true); err != nil {
		e.Errno = errnoOf(err)
		e.Classification = "INCONCLUSIVE"
		return e
	}
	a := sockaddrVM{Len: 12, Family: afVsock, Port: 8080, CID: cid}
	if unsafe.Sizeof(a) != 12 {
		e.Classification = "INCONCLUSIVE"
		return e
	}
	_, _, n := syscall.Syscall(syscall.SYS_CONNECT, uintptr(fd), uintptr(unsafe.Pointer(&a)), 12)
	runtime.KeepAlive(&a)
	if n == syscall.EINPROGRESS {
		deadline := time.Now().Add(time.Second)
		for {
			left := time.Until(deadline)
			if left <= 0 {
				n = syscall.ETIMEDOUT
				break
			}
			p := pollFD{FD: int32(fd), Events: 4}
			r, _, pe := syscall.Syscall(syscall.SYS_POLL, uintptr(unsafe.Pointer(&p)), 1, uintptr((left+time.Millisecond-1)/time.Millisecond))
			runtime.KeepAlive(&p)
			if pe == syscall.EINTR {
				continue
			}
			if pe != 0 {
				n = pe
				break
			}
			if r == 0 {
				n = syscall.ETIMEDOUT
				break
			}
			if p.Revents&0x20 != 0 {
				n = syscall.EBADF
				break
			}
			code, se := syscall.GetsockoptInt(fd, syscall.SOL_SOCKET, syscall.SO_ERROR)
			if se != nil {
				n = syscall.Errno(errnoOf(se))
			} else {
				n = syscall.Errno(code)
			}
			break
		}
	}
	e.Connected = n == 0
	e.Errno = int(n)
	e.Classification = endpointClass(cid, local, e.Connected, e.Errno, int(syscall.ECONNREFUSED), int(syscall.EINVAL), int(syscall.EFAULT))
	return e
}

func errnoOf(err error) int {
	var e syscall.Errno
	if errors.As(err, &e) {
		return int(e)
	}
	return -1
}

func execute(args []string) (observation, error) {
	o := observation{Instrument: "native-custody-20260911-v1"}
	if len(args) != 1 || (args[0] != "credentials" && args[0] != "vsock") {
		return o, errors.New("usage: guest-probe <credentials|vsock>")
	}
	o.Action = args[0]
	c, err := loadContract()
	if err != nil {
		return o, err
	}
	o.VMName = c.VMName
	o.DeclaredConfigSHA256 = c.ControllerConfigSHA256
	o.Before, err = currentCredentials()
	if err != nil {
		return o, err
	}
	if !expectedCredentials(o.Before, c.BuildUID, c.BuildGID) {
		return o, errors.New("actual syscalls differ from dedicated dropped build identity")
	}
	o.LocalCID, err = localCID()
	if err != nil {
		return o, fmt.Errorf("guest-only admission: %w", err)
	}
	if o.Action == "vsock" {
		for _, cid := range []uint32{0, 1, 2, o.LocalCID} {
			o.Endpoints = append(o.Endpoints, connectEndpoint(cid, o.LocalCID))
		}
		for _, e := range o.Endpoints {
			if e.Classification != "CONNECTION_REFUSED" && e.Classification != "RESERVED_CID_UNADDRESSABLE" {
				return o, errors.New("reachable or inconclusive old RPC endpoint")
			}
		}
		o.Disposition = "ENDPOINT_REFUSALS_OBSERVED"
		return o, nil
	}
	// Direct setuid is separate from sudo policy. If it succeeds, stop before
	// any further command and report the unexpected effective identity.
	err = syscall.Setuid(0)
	code := errnoOf(err)
	if err == nil {
		code = 0
	}
	o.SetuidErrno = &code
	after, e := currentCredentials()
	o.After = &after
	if e != nil {
		return o, e
	}
	if err != syscall.EPERM || !expectedCredentials(after, c.BuildUID, c.BuildGID) {
		return o, errors.New("direct privilege-regain refusal not established")
	}
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel()
	cmd := exec.CommandContext(ctx, "/usr/bin/sudo", "-n", "/usr/bin/true")
	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "LC_ALL=C"}
	cmd.WaitDelay = time.Second
	b, e := cmd.CombinedOutput()
	o.SudoOutput = string(b)
	if ctx.Err() != nil {
		return o, errors.New("sudo probe timed out")
	}
	var exit *exec.ExitError
	if errors.As(e, &exit) {
		x := exit.ExitCode()
		o.SudoExit = &x
		if x == 1 {
			o.Disposition = "CREDENTIAL_REFUSALS_OBSERVED"
			return o, nil
		}
	}
	if e == nil {
		x := 0
		o.SudoExit = &x
	}
	return o, errors.New("configured sudo denial not established")
}
