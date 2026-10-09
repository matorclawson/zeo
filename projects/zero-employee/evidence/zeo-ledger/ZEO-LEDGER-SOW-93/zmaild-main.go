// zmaild serves the org mailbox to every host on the tailnet (ZEO-LEDGER owns org communication; the operator,
// 2026-10-09). It adds no store and no second implementation: every action runs the tested zmail CLI (zmail-v2.sh)
// with the caller's instance, over the one relay message log on matormini.
//
// Identity: the caller's tailnet node, from `tailscale whois` on the connection's peer address, never from anything
// the caller sends. A request names one instance (header X-Zmail-Instance, or ?instance=); it is served only if that
// instance is allowed for the caller's node in the nodes file. Seats on one node share that node's allowance (the
// same-user limit of Stage 1); seats on different nodes cannot speak for each other.
//
// Interfaces, both at the same address:
//
//	POST /mcp    MCP over streamable HTTP (JSON responses): initialize, tools/list, tools/call, ping
//	/v1/...      REST: GET whoami, seats, inbox[?all=1], messages/{id}, watch[?timeout=], notify?hook=,
//	             client (the remote zmail client script); POST send, ack/{id}, reply/{id}
//
// It listens only on the tailnet address given; it is never funnelled.
package main

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"io"
	"log"
	"net"
	"net/http"
	"os"
	"os/exec"
	"regexp"
	"strconv"
	"strings"
	"sync"
	"time"
)

var (
	listen    = flag.String("listen", "100.123.206.49:7743", "tailnet address:port to listen on")
	zmailPath = flag.String("zmail", "/Volumes/ZeoWork/zeo-mailbox/bin/zmail-v2.sh", "the zmail CLI")
	nodesPath = flag.String("nodes", "/Volumes/ZeoWork/zeo-mailbox/zmaild-nodes.json", "node name -> allowed instances")
	clientSh  = flag.String("client", "/Volumes/ZeoWork/zeo-mailbox/bin/zmail-remote-v1.sh", "remote client script served at /v1/client")
	tsCLI     = flag.String("tailscale", "/Applications/Tailscale.app/Contents/MacOS/Tailscale", "tailscale CLI for whois")
	logPath   = flag.String("log", "/Volumes/ZeoWork/zeo-mailbox/zmaild-requests.tsv", "request log")
)

var idRE = regexp.MustCompile(`^[A-Za-z0-9._-]{1,160}$`)
var seatRE = regexp.MustCompile(`^[a-z][a-z0-9-]{0,39}$`)

type whoisCache struct {
	mu sync.Mutex
	m  map[string]cached
}
type cached struct {
	node string
	at   time.Time
}

var wc = whoisCache{m: map[string]cached{}}

func nodeOf(ctx context.Context, remote string) (string, error) {
	host, _, err := net.SplitHostPort(remote)
	if err != nil {
		return "", err
	}
	wc.mu.Lock()
	if c, ok := wc.m[host]; ok && time.Since(c.at) < time.Minute {
		wc.mu.Unlock()
		return c.node, nil
	}
	wc.mu.Unlock()
	c, cancel := context.WithTimeout(ctx, 10*time.Second)
	defer cancel()
	out, err := exec.CommandContext(c, *tsCLI, "whois", "--json", host).Output()
	if err != nil {
		return "", fmt.Errorf("whois failed for %s", host)
	}
	var w struct {
		Node struct{ Name string }
	}
	if json.Unmarshal(out, &w) != nil || w.Node.Name == "" {
		return "", fmt.Errorf("whois gave no node for %s", host)
	}
	name := strings.TrimSuffix(w.Node.Name, ".")
	wc.mu.Lock()
	wc.m[host] = cached{name, time.Now()}
	wc.mu.Unlock()
	return name, nil
}

func allowed(node, instance string) bool {
	b, err := os.ReadFile(*nodesPath)
	if err != nil {
		return false
	}
	var m map[string][]string
	if json.Unmarshal(b, &m) != nil {
		return false
	}
	for _, i := range m[node] {
		if i == instance {
			return true
		}
	}
	return false
}

// run executes zmail as the instance; the body, when present, goes in on stdin.
func run(ctx context.Context, instance string, stdin string, args ...string) (string, int) {
	c, cancel := context.WithTimeout(ctx, 15*time.Minute)
	defer cancel()
	cmd := exec.CommandContext(c, "/bin/bash", append([]string{*zmailPath}, args...)...)
	cmd.Env = append(os.Environ(), "ZMAIL_INSTANCE="+instance, "TMUX=")
	if stdin != "" {
		cmd.Stdin = strings.NewReader(stdin)
	}
	var out bytes.Buffer
	cmd.Stdout, cmd.Stderr = &out, &out
	err := cmd.Run()
	code := 0
	var ee *exec.ExitError
	if errors.As(err, &ee) {
		code = ee.ExitCode()
	} else if err != nil {
		code = 1
	}
	return out.String(), code
}

func logReq(node, instance, what string, code int) {
	f, err := os.OpenFile(*logPath, os.O_APPEND|os.O_CREATE|os.O_WRONLY, 0o600)
	if err != nil {
		return
	}
	defer f.Close()
	fmt.Fprintf(f, "%s\t%s\t%s\t%s\t%d\n", time.Now().UTC().Format(time.RFC3339), node, instance, what, code)
}

type caller struct{ node, instance string }

func authorize(w http.ResponseWriter, r *http.Request) (caller, bool) {
	node, err := nodeOf(r.Context(), r.RemoteAddr)
	if err != nil {
		http.Error(w, "zmaild: unknown tailnet caller", http.StatusForbidden)
		logReq("-", "-", r.Method+" "+r.URL.Path+" refused: "+err.Error(), 403)
		return caller{}, false
	}
	inst := r.Header.Get("X-Zmail-Instance")
	if inst == "" {
		inst = r.URL.Query().Get("instance")
	}
	if !seatRE.MatchString(inst) || !allowed(node, inst) {
		http.Error(w, fmt.Sprintf("zmaild: node %s may not act as %q", node, inst), http.StatusForbidden)
		logReq(node, inst, r.Method+" "+r.URL.Path+" refused: not allowed", 403)
		return caller{}, false
	}
	return caller{node, inst}, true
}

type result struct {
	Exit   int    `json:"exit"`
	Output string `json:"output"`
}

func reply(w http.ResponseWriter, c caller, what, out string, code int) {
	logReq(c.node, c.instance, what, code)
	w.Header().Set("Content-Type", "application/json")
	if code != 0 && code != 3 {
		w.WriteHeader(http.StatusUnprocessableEntity)
	}
	json.NewEncoder(w).Encode(result{code, out})
}

func readJSON(r *http.Request, v any) error {
	b, err := io.ReadAll(io.LimitReader(r.Body, 1<<20))
	if err != nil {
		return err
	}
	return json.Unmarshal(b, v)
}

// action is one mailbox verb, shared by REST and MCP.
func action(ctx context.Context, inst, verb string, a map[string]any) (string, int, error) {
	s := func(k string) string { v, _ := a[k].(string); return v }
	switch verb {
	case "whoami", "seats":
		out, code := run(ctx, inst, "", verb)
		return out, code, nil
	case "inbox":
		if all, _ := a["all"].(bool); all {
			out, code := run(ctx, inst, "", "inbox", "--all")
			return out, code, nil
		}
		out, code := run(ctx, inst, "", "inbox")
		return out, code, nil
	case "read", "ack":
		if !idRE.MatchString(s("id")) {
			return "", 0, errors.New("a message id is required")
		}
		out, code := run(ctx, inst, "", verb, s("id"))
		return out, code, nil
	case "send":
		to, body := s("to"), s("body")
		for _, t := range strings.Split(to, ",") {
			if !seatRE.MatchString(t) {
				return "", 0, errors.New("to: one or more seat names, comma separated")
			}
		}
		if body == "" {
			return "", 0, errors.New("body is required")
		}
		args := []string{"send", to}
		if rid := s("request_id"); rid != "" {
			if !regexp.MustCompile(`^[A-Za-z0-9._-]{1,80}$`).MatchString(rid) {
				return "", 0, errors.New("request_id: 1-80 letters, digits, dot, dash, underscore")
			}
			args = append(args, "--id", rid)
		}
		if s("subject") != "" {
			args = append(args, "--subject", s("subject"))
		}
		out, code := run(ctx, inst, body, args...)
		return out, code, nil
	case "reply":
		if !idRE.MatchString(s("id")) || s("body") == "" {
			return "", 0, errors.New("id and body are required")
		}
		out, code := run(ctx, inst, s("body"), "reply", s("id"))
		return out, code, nil
	case "watch":
		t := 60
		if v, ok := a["timeout"].(float64); ok && v > 0 && v <= 900 {
			t = int(v)
		}
		out, code := run(ctx, inst, "", "watch", "--timeout", strconv.Itoa(t))
		return out, code, nil
	case "notify":
		hook := s("hook")
		if hook != "" && !regexp.MustCompile(`^[A-Za-z]{1,40}$`).MatchString(hook) {
			return "", 0, errors.New("bad hook name")
		}
		if hook == "" {
			out, code := run(ctx, inst, "", "notify")
			return out, code, nil
		}
		out, code := run(ctx, inst, "", "notify", "--hook", hook)
		return out, code, nil
	}
	return "", 0, fmt.Errorf("unknown verb %q", verb)
}

func rest(w http.ResponseWriter, r *http.Request) {
	path := strings.TrimPrefix(r.URL.Path, "/v1/")
	if path == "client" && r.Method == http.MethodGet {
		b, err := os.ReadFile(*clientSh)
		if err != nil {
			http.Error(w, "no client", 404)
			return
		}
		w.Header().Set("Content-Type", "text/x-shellscript")
		w.Write(b)
		return
	}
	c, ok := authorize(w, r)
	if !ok {
		return
	}
	q := r.URL.Query()
	a := map[string]any{}
	verb, id := path, ""
	if i := strings.Index(path, "/"); i > 0 {
		verb, id = path[:i], path[i+1:]
	}
	switch {
	case r.Method == http.MethodGet && (verb == "whoami" || verb == "seats" || verb == "inbox" || verb == "watch" || verb == "notify") && id == "":
		a["all"] = q.Get("all") == "1"
		a["hook"] = q.Get("hook")
		if t, err := strconv.Atoi(q.Get("timeout")); err == nil {
			a["timeout"] = float64(t)
		}
	case r.Method == http.MethodGet && verb == "messages" && id != "":
		verb, a["id"] = "read", id
	case r.Method == http.MethodPost && verb == "ack" && id != "":
		a["id"] = id
	case r.Method == http.MethodPost && (verb == "send" || (verb == "reply" && id != "")):
		var in map[string]any
		if err := readJSON(r, &in); err != nil {
			http.Error(w, "zmaild: JSON body required", 400)
			return
		}
		a = in
		if verb == "reply" {
			a["id"] = id
		}
	default:
		http.Error(w, "zmaild: no such endpoint", 404)
		return
	}
	out, code, err := action(r.Context(), c.instance, verb, a)
	if err != nil {
		http.Error(w, "zmaild: "+err.Error(), 400)
		logReq(c.node, c.instance, verb+" bad request", 400)
		return
	}
	reply(w, c, verb, out, code)
}

// MCP over streamable HTTP, JSON responses only.
type rpcReq struct {
	JSONRPC string          `json:"jsonrpc"`
	ID      json.RawMessage `json:"id,omitempty"`
	Method  string          `json:"method"`
	Params  json.RawMessage `json:"params,omitempty"`
}

func tool(name, desc string, props map[string]any, req []string) map[string]any {
	return map[string]any{"name": name, "description": desc, "inputSchema": map[string]any{"type": "object", "properties": props, "required": req}}
}

var str = map[string]any{"type": "string"}
var tools = []map[string]any{
	tool("zmail_whoami", "Your mailbox identity", map[string]any{}, []string{}),
	tool("zmail_seats", "Every seat you can write to", map[string]any{}, []string{}),
	tool("zmail_inbox", "Your unread messages (all=true includes read and answered)", map[string]any{"all": map[string]any{"type": "boolean"}}, []string{}),
	tool("zmail_read", "Read one message; this acknowledges it", map[string]any{"id": str}, []string{"id"}),
	tool("zmail_ack", "Acknowledge one message without answering", map[string]any{"id": str}, []string{"id"}),
	tool("zmail_send", "Send a message to one or more seats (comma separated). Pass request_id (your stable key) so a retry after a lost response cannot send twice", map[string]any{"to": str, "subject": str, "body": str, "request_id": str}, []string{"to", "body"}),
	tool("zmail_reply", "Answer one message; retry-safe, one answer per message", map[string]any{"id": str, "body": str}, []string{"id", "body"}),
	tool("zmail_watch", "Wait up to timeout seconds (max 900) for unread mail", map[string]any{"timeout": map[string]any{"type": "number"}}, []string{}),
}

func mcp(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		http.Error(w, "zmaild: MCP takes POST", http.StatusMethodNotAllowed)
		return
	}
	c, ok := authorize(w, r)
	if !ok {
		return
	}
	var q rpcReq
	if err := readJSON(r, &q); err != nil {
		http.Error(w, "zmaild: JSON-RPC body required", 400)
		return
	}
	if len(q.ID) == 0 { // a notification: accepted, no response body
		w.WriteHeader(http.StatusAccepted)
		return
	}
	resp := map[string]any{"jsonrpc": "2.0", "id": q.ID}
	switch q.Method {
	case "initialize":
		var p struct {
			ProtocolVersion string `json:"protocolVersion"`
		}
		json.Unmarshal(q.Params, &p)
		pv := p.ProtocolVersion
		if pv == "" {
			pv = "2025-03-26"
		}
		resp["result"] = map[string]any{"protocolVersion": pv, "capabilities": map[string]any{"tools": map[string]any{}},
			"serverInfo":   map[string]any{"name": "zmail", "version": "1"},
			"instructions": "The zeroemployeeorg org mailbox. Read and answer what is addressed to you first; decisions still go into SOWs."}
	case "ping":
		resp["result"] = map[string]any{}
	case "tools/list":
		resp["result"] = map[string]any{"tools": tools}
	case "tools/call":
		var p struct {
			Name      string         `json:"name"`
			Arguments map[string]any `json:"arguments"`
		}
		if json.Unmarshal(q.Params, &p) != nil || !strings.HasPrefix(p.Name, "zmail_") {
			resp["error"] = map[string]any{"code": -32602, "message": "unknown tool"}
			break
		}
		if p.Arguments == nil {
			p.Arguments = map[string]any{}
		}
		verb := strings.TrimPrefix(p.Name, "zmail_")
		out, code, err := action(r.Context(), c.instance, verb, p.Arguments)
		if err != nil {
			resp["result"] = map[string]any{"content": []any{map[string]any{"type": "text", "text": err.Error()}}, "isError": true}
			logReq(c.node, c.instance, "mcp "+verb+" bad request", 400)
			break
		}
		logReq(c.node, c.instance, "mcp "+verb, code)
		resp["result"] = map[string]any{"content": []any{map[string]any{"type": "text", "text": out}}, "isError": code != 0 && code != 3}
	default:
		resp["error"] = map[string]any{"code": -32601, "message": "method not found"}
	}
	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(resp)
}

func main() {
	flag.Parse()
	host, _, err := net.SplitHostPort(*listen)
	if err != nil || !strings.HasPrefix(host, "100.") {
		log.Fatalf("zmaild: -listen must be a tailnet 100.x address, got %q", *listen)
	}
	mux := http.NewServeMux()
	mux.HandleFunc("/mcp", mcp)
	mux.HandleFunc("/v1/", rest)
	srv := &http.Server{Addr: *listen, Handler: mux, ReadHeaderTimeout: 10 * time.Second, WriteTimeout: 16 * time.Minute}
	log.Printf("zmaild listening on %s", *listen)
	log.Fatal(srv.ListenAndServe())
}
