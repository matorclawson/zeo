// pomar-macos-hello: POMAR-CC spike. A launchd daemon in a macOS guest that
// tells the host it is alive over vsock (CID 2, port 1024), with no network
// interface involved.
package main

import (
	"encoding/binary"
	"fmt"
	"os"
	"regexp"
	"syscall"
	"time"
	"unsafe"
)

const afVsock = 40

func dial(port uint32) (int, error) {
	fd, err := syscall.Socket(afVsock, syscall.SOCK_STREAM, 0)
	if err != nil {
		return -1, err
	}
	var sa [12]byte
	sa[0], sa[1] = 12, afVsock
	binary.LittleEndian.PutUint32(sa[4:], port)
	binary.LittleEndian.PutUint32(sa[8:], 2)
	if _, _, e := syscall.Syscall(syscall.SYS_CONNECT, uintptr(fd), uintptr(unsafe.Pointer(&sa[0])), 12); e != 0 {
		syscall.Close(fd)
		return -1, e
	}
	return fd, nil
}

func main() {
	host, _ := os.Hostname()
	ver := "?"
	if b, err := os.ReadFile("/System/Library/CoreServices/SystemVersion.plist"); err == nil {
		if m := regexp.MustCompile(`<key>ProductVersion</key>\s*<string>([^<]+)</string>`).FindSubmatch(b); m != nil {
			ver = string(m[1])
		}
	}
	for i := 0; i < 300; i++ {
		fd, err := dial(1024)
		if err == nil {
			msg := fmt.Sprintf("hello from macOS %s, host %s, uid %d, pid %d, after %d tries\n", ver, host, os.Getuid(), os.Getpid(), i+1)
			syscall.Write(fd, []byte(msg))
			syscall.Close(fd)
			return
		}
		time.Sleep(2 * time.Second)
	}
	os.Exit(1)
}
