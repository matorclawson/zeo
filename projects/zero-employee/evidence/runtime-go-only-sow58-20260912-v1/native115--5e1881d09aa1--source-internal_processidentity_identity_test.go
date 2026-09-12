//go:build darwin || linux

package processidentity

import (
	"net"
	"os"
	"os/exec"
	"path/filepath"
	"testing"
	"time"
)

func TestKernelProcessIdentityAndBirthRefusal(t *testing.T) {
	identity, err := Observe(os.Getpid())
	if err != nil {
		t.Fatal(err)
	}
	if identity.PID != os.Getpid() || identity.UID != uint32(os.Getuid()) || identity.Birth == "" || !filepath.IsAbs(identity.Executable) || identity.ParentPID != os.Getppid() {
		t.Fatalf("incorrect kernel identity: %+v", identity)
	}
	if err := Verify(identity); err != nil {
		t.Fatal(err)
	}
	identity.Birth += "-different"
	if Verify(identity) == nil {
		t.Fatal("changed process birth accepted")
	}
	if _, err := Observe(-1); err == nil {
		t.Fatal("invalid pid accepted")
	}
}

func TestUnixPeerIdentityComesFromConnectingChild(t *testing.T) {
	root, err := os.MkdirTemp("/tmp", "zeo-peer-")
	if err != nil {
		t.Fatal(err)
	}
	defer os.RemoveAll(root)
	socket := filepath.Join(root, "peer.sock")
	listener, err := net.ListenUnix("unix", &net.UnixAddr{Name: socket, Net: "unix"})
	if err != nil {
		t.Fatal(err)
	}
	defer listener.Close()
	if err := listener.SetDeadline(time.Now().Add(10 * time.Second)); err != nil {
		t.Fatal(err)
	}
	child := exec.Command(os.Args[0], "-test.run=^TestProcessPeerChild$")
	child.Env = []string{"ZEO_TEST_PROCESS_PEER=" + socket}
	if err := child.Start(); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = child.Process.Kill() })
	conn, err := listener.AcceptUnix()
	if err != nil {
		t.Fatal(err)
	}
	identity, err := Peer(conn)
	if err != nil {
		conn.Close()
		t.Fatal(err)
	}
	if identity.PID != child.Process.Pid || identity.PID == os.Getpid() || identity.UID != uint32(os.Getuid()) || identity.ParentPID != os.Getpid() {
		conn.Close()
		t.Fatalf("peer was not connecting child: %+v", identity)
	}
	conn.Close()
	if err := child.Wait(); err != nil {
		t.Fatal(err)
	}
	if Verify(identity) == nil {
		t.Fatal("dead peer still verified")
	}
}

func TestProcessPeerChild(t *testing.T) {
	socket := os.Getenv("ZEO_TEST_PROCESS_PEER")
	if socket == "" {
		return
	}
	conn, err := net.DialUnix("unix", nil, &net.UnixAddr{Name: socket, Net: "unix"})
	if err != nil {
		t.Fatal(err)
	}
	defer conn.Close()
	if err := conn.SetReadDeadline(time.Now().Add(10 * time.Second)); err != nil {
		t.Fatal(err)
	}
	_, _ = conn.Read(make([]byte, 1))
}
