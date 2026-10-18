package buildadmission

import (
	"context"
	"crypto/rand"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"log"
	"net"
	"net/http"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"syscall"
	"time"
)

type uidKey struct{}
type peerRecord struct{ UID, PID int }
type APIRequest struct {
	Request        Request           `json:"request"`
	ID             string            `json:"id"`
	Token          string            `json:"token"`
	Group          int               `json:"group"`
	Result         string            `json:"result"`
	Reason         string            `json:"reason,omitempty"`
	Evidence       *RecoveryEvidence `json:"evidence,omitempty"`
	EvidenceDigest string            `json:"evidence_sha256,omitempty"`
	ConfirmID      string            `json:"confirm_native_quiescence,omitempty"`
}
type APIReply struct {
	Claim  *Claim     `json:"claim,omitempty"`
	Status *Scheduler `json:"status,omitempty"`
	Error  string     `json:"error,omitempty"`
}
type Server struct {
	mu                     sync.Mutex
	scheduler              Scheduler
	root, diskRoot, legacy string
	profiles               map[string]Resources
	fault                  string
	registry               *idRegistry
}

func readJSON(path string, v any) error {
	f, err := os.Open(path)
	if err != nil {
		return err
	}
	defer f.Close()
	d := json.NewDecoder(io.LimitReader(f, 8<<20))
	if err = d.Decode(v); err != nil {
		return err
	}
	if err = d.Decode(new(any)); err != io.EOF {
		return errors.New("capacity.trailing_json")
	}
	return nil
}
func secureDir(root string, mode os.FileMode) error {
	if !filepath.IsAbs(root) || filepath.Clean(root) != root {
		return errors.New("capacity.root_not_canonical")
	}
	if err := os.Mkdir(root, mode); err != nil && !os.IsExist(err) {
		return err
	}
	st, err := os.Lstat(root)
	if err != nil {
		return err
	}
	canonical, err := filepath.EvalSymlinks(root)
	if err != nil || canonical != root || !st.IsDir() || st.Mode().Perm()&0022 != 0 || int(st.Sys().(*syscall.Stat_t).Uid) != os.Getuid() {
		return errors.New("capacity.root_not_owned_private_writer")
	}
	return nil
}
func (s *Server) persist() error {
	if err := s.compactHistory(); err != nil {
		return err
	}
	b, err := json.MarshalIndent(s.scheduler, "", "  ")
	if err != nil {
		return err
	}
	dir := filepath.Join(s.root, "state")
	f, err := os.CreateTemp(dir, ".state-")
	if err != nil {
		return err
	}
	name := f.Name()
	defer os.Remove(name)
	if err = f.Chmod(0600); err == nil {
		_, err = f.Write(append(b, '\n'))
	}
	if err == nil {
		err = f.Sync()
	}
	closeErr := f.Close()
	if err == nil {
		err = closeErr
	}
	if err != nil {
		return err
	}
	if err = os.Rename(name, filepath.Join(dir, "claims.json")); err != nil {
		return err
	}
	d, err := os.Open(dir)
	if err != nil {
		return err
	}
	defer d.Close()
	return d.Sync()
}
func (s *Server) reconcile() {
	now := time.Now().UTC()
	for _, c := range s.scheduler.Claims {
		if terminal(c) {
			continue
		}
		uid, birth, err := requestIdentity(c.Request)
		alive := err == nil && uid == c.UID && birth == c.Birth
		if alive {
			continue
		}
		if c.State == "WAITING" || c.Group == 0 {
			c.State = "CANCELLED"
			c.HoldReason = ""
			c.Reason = "admitted_owner_departed_before_start"
			c.Ended = &now
			continue
		}
		c.State = "UNKNOWN_START"
		if c.HoldReason == "" {
			c.HoldReason = "client_departed_native_unreconciled"
		}
		c.Reason = "owner_retained:" + c.HoldReason
	}
}
func ownerPeer(c *Claim, p peerRecord) bool {
	if c == nil || c.UID != p.UID || c.PID != p.PID {
		return false
	}
	uid, birth, e := requestIdentity(c.Request)
	return e == nil && uid == p.UID && birth == c.Birth
}
func (s *Server) tick() {
	s.reconcile()
	o := Sample(s.diskRoot, s.legacy, s.profiles)
	s.scheduler.Schedule(o, time.Now().UTC())
}
func cloneClaim(c *Claim, secret bool) *Claim {
	if c == nil {
		return nil
	}
	v := *c
	if !secret {
		v.Token = ""
	}
	return &v
}
func (s *Server) handler(w http.ResponseWriter, r *http.Request) {
	w.Header().Set("Content-Type", "application/json")
	reply := APIReply{}
	code := 200
	s.mu.Lock()
	defer s.mu.Unlock()
	peer, ok := r.Context().Value(uidKey{}).(peerRecord)
	uid := peer.UID
	if !ok {
		http.Error(w, "peer credentials unavailable", 403)
		return
	}
	if r.Method == "GET" && r.URL.Path == "/v1/status" {
		if s.fault == "" {
			s.tick()
			if err := s.persist(); err != nil {
				s.fault = "capacity.durable_state_unavailable"
				log.Printf("%s: %v", s.fault, err)
			}
		}
		v := s.scheduler
		v.Claims = nil
		for _, c := range s.scheduler.Claims {
			v.Claims = append(v.Claims, cloneClaim(c, false))
		}
		reply.Status = &v
		if s.fault != "" {
			reply.Error = s.fault
		}
		_ = json.NewEncoder(w).Encode(reply)
		return
	}
	if r.Method != "POST" {
		http.Error(w, "method refused", 405)
		return
	}
	r.Body = http.MaxBytesReader(w, r.Body, 16384)
	defer r.Body.Close()
	var a APIRequest
	d := json.NewDecoder(r.Body)
	d.DisallowUnknownFields()
	err := d.Decode(&a)
	if err == nil {
		if e := d.Decode(new(any)); e != io.EOF {
			err = errors.New("capacity.trailing_json")
		}
	}
	if err != nil {
		http.Error(w, "invalid request", 400)
		return
	}
	if s.fault != "" {
		http.Error(w, s.fault, 503)
		return
	}
	// The durable snapshot is published before any granted token is returned.
	before, _ := json.Marshal(s.scheduler)
	switch r.URL.Path {
	case "/v1/submit":
		var birth string
		var owner int
		owner, birth, err = requestIdentity(a.Request)
		if err == nil && (owner != uid || a.Request.PID != peer.PID || birth != a.Request.Birth) {
			err = errors.New("capacity.process_binding_refused")
		}
		if err != nil {
			break
		}
		b := make([]byte, 32)
		_, err = rand.Read(b)
		if err != nil {
			break
		}
		if s.scheduler.Find(a.Request.ID) == nil && s.registry != nil {
			seen, e := s.registry.seen(a.Request.ID)
			if e != nil {
				err = e
				break
			}
			if seen {
				err = errors.New("capacity.original_id_retained_do_not_replay")
				break
			}
		}
		var c *Claim
		c, err = s.scheduler.Submit(a.Request, uid, hex.EncodeToString(b), time.Now().UTC())
		if err == nil && s.registry != nil {
			err = s.registry.remember([]string{c.ID})
			if err != nil {
				var restored Scheduler
				_ = json.Unmarshal(before, &restored)
				s.scheduler = restored
			}
		}
		if err == nil {
			s.tick()
			reply.Claim = cloneClaim(c, true)
		}
	case "/v1/claim":
		c := s.scheduler.Find(a.ID)
		if c == nil || !ownerPeer(c, peer) || c.Token != a.Token {
			err = errors.New("capacity.claim_identity_refused")
			break
		}
		s.tick()
		reply.Claim = cloneClaim(c, true)
	case "/v1/inherit":
		c := s.scheduler.Find(a.ID)
		if c == nil || c.Token != a.Token || c.UID != uid || c.State != "RUNNING" || (a.Request.PID != peer.PID || !descendantOf(peer.PID, c.Group, uid)) || !a.Request.Resources.fits(c.Resources) {
			err = errors.New("capacity.inherited_claim_refused")
			break
		}
		reply.Claim = cloneClaim(c, false)
	case "/v1/retain":
		c := s.scheduler.Find(a.ID)
		if c == nil || c.UID != uid || c.Token != a.Token || c.State != "RUNNING" || (a.Request.PID != peer.PID || !descendantOf(peer.PID, c.Group, uid)) {
			err = errors.New("capacity.retain_identity_refused")
			break
		}
		if a.Reason != "descendants_unreconciled" && a.Reason != "start_unreconciled" && a.Reason != "custody_unreconciled" {
			err = errors.New("capacity.retain_reason_refused")
			break
		}
		c.HoldReason = a.Reason
		c.State = "UNKNOWN_START"
		c.Reason = "owner_retained:" + a.Reason
	case "/v1/start":
		c := s.scheduler.Find(a.ID)
		if c == nil || !ownerPeer(c, peer) {
			err = errors.New("capacity.claim_missing_or_foreign_owner")
			break
		}
		if !childOf(a.Group, c.PID, uid) {
			err = errors.New("capacity.start_process_binding_refused")
			break
		}
		err = s.scheduler.Start(a.ID, a.Token, uid, a.Group)
	case "/v1/end":
		c := s.scheduler.Find(a.ID)
		if c == nil || !ownerPeer(c, peer) {
			err = errors.New("capacity.claim_missing_or_foreign_owner")
			break
		}
		err = s.scheduler.End(a.ID, a.Token, uid, a.Result, groupAlive(c.Group), time.Now().UTC())
		s.tick()
	case "/v1/cancel":
		c := s.scheduler.Find(a.ID)
		if !ownerPeer(c, peer) {
			err = errors.New("capacity.cancel_owner_refused")
			break
		}
		err = s.scheduler.Cancel(a.ID, a.Token, uid, time.Now().UTC())
	case "/v1/reconcile":
		err = s.ownerReconcile(a, peer)
		if err == nil {
			reply.Claim = cloneClaim(s.scheduler.Find(a.ID), false)
		}
	default:
		err = errors.New("capacity.operation_refused")
	}
	if e := s.persist(); e != nil {
		var restored Scheduler
		_ = json.Unmarshal(before, &restored)
		s.scheduler = restored
		s.fault = "capacity.durable_state_unavailable"
		log.Printf("%s: %v", s.fault, e)
		err = e
		reply = APIReply{}
	}
	if err != nil {
		code = 409
		reply.Error = err.Error()
	}
	w.WriteHeader(code)
	_ = json.NewEncoder(w).Encode(reply)
}
func Serve(ctx context.Context, root, diskRoot, legacy string, profiles map[string]Resources, cfg Config) error {
	if err := secureDir(root, 0755); err != nil {
		return err
	}
	if err := secureDir(filepath.Join(root, "state"), 0700); err != nil {
		return err
	}
	lock, err := regularFile(filepath.Join(root, "state", "server.lock"), os.Getuid(), true, false)
	if err != nil {
		return err
	}
	defer lock.Close()
	if err = syscall.Flock(int(lock.Fd()), syscall.LOCK_EX|syscall.LOCK_NB); err != nil {
		return errors.New("capacity.server_already_running")
	}
	defer syscall.Flock(int(lock.Fd()), syscall.LOCK_UN)
	s := &Server{root: root, diskRoot: diskRoot, legacy: legacy, profiles: profiles, scheduler: Scheduler{Config: cfg}}
	if err = s.scheduler.Validate(); err != nil {
		return err
	}
	for _, r := range profiles {
		if !r.valid() || !r.fits(cfg.Budget) {
			return errors.New("capacity.invalid_legacy_resource_profile")
		}
	}
	path := filepath.Join(root, "state", "claims.json")
	if err = boundedJSON(path, os.Getuid(), 64<<20, &s.scheduler); err != nil && !os.IsNotExist(err) {
		return fmt.Errorf("capacity.state_unreadable:%w", err)
	}
	if s.scheduler.Config != cfg {
		return errors.New("capacity.config_change_requires_reconciliation")
	}
	registry, err := openRegistry(root)
	if err != nil {
		return err
	}
	defer registry.close()
	s.registry = registry
	ids := make([]string, 0, len(s.scheduler.Claims))
	for _, c := range s.scheduler.Claims {
		ids = append(ids, c.ID)
	}
	if err = registry.remember(ids); err != nil {
		return err
	}
	s.tick()
	if err = s.persist(); err != nil {
		return err
	}
	socket := filepath.Join(root, "control.sock")
	if len(socket) > 100 {
		return errors.New("capacity.socket_path_too_long")
	}
	if st, err := os.Lstat(socket); err == nil {
		if st.Mode()&os.ModeSocket == 0 {
			return errors.New("capacity.socket_path_not_socket")
		}
		if err = os.Remove(socket); err != nil {
			return err
		}
	}
	listener, err := net.ListenUnix("unix", &net.UnixAddr{Name: socket, Net: "unix"})
	if err != nil {
		return err
	}
	defer listener.Close()
	if err = os.Chmod(socket, 0666); err != nil {
		return err
	}
	server := &http.Server{Handler: http.HandlerFunc(s.handler), ReadHeaderTimeout: 5 * time.Second, ReadTimeout: 10 * time.Second, WriteTimeout: 10 * time.Second, MaxHeaderBytes: 4096, ConnContext: func(ctx context.Context, c net.Conn) context.Context {
		u, p, e := peerIdentity(c.(*net.UnixConn))
		if e != nil {
			return ctx
		}
		return context.WithValue(ctx, uidKey{}, peerRecord{u, p})
	}}
	go func() { <-ctx.Done(); _ = server.Close() }()
	err = server.Serve(listener)
	if errors.Is(err, http.ErrServerClosed) || strings.Contains(fmt.Sprint(err), "use of closed network connection") {
		return nil
	}
	return err
}
