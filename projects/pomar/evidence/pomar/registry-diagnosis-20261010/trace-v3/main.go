// Attended, read-only diagnostic. Only three named terminal attempts; no keys,
// databases, cache tarballs, sockets, network requests or service changes.
package main

import (
	"bufio"
	"bytes"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"syscall"
	"time"
)

const root = "/private/var/pomar/data/attempts"
const limit = 8 << 20

type summary struct {
	Attempt        string            `json:"attempt"`
	Hashes         map[string]string `json:"file_sha256"`
	Sizes          map[string]int    `json:"file_bytes"`
	Locked         int               `json:"locked_tarball_routes"`
	Requests       int               `json:"completed_requests"`
	DistinctGET200 int               `json:"distinct_locked_get_200_routes"`
	Missing        int               `json:"locked_routes_without_observed_get_200"`
	MissingRoutes  []string          `json:"public_locked_routes_without_observed_get_200"`
	Malformed      int               `json:"unparsed_lines"`
	Unlisted       int               `json:"requests_outside_lock"`
	CacheHits      int               `json:"cache_hits"`
	Status         map[string]int    `json:"status_counts"`
	Minutes        map[string]int    `json:"completed_requests_per_utc_minute"`
}

var linePattern = regexp.MustCompile(`^(\S+) (GET|HEAD) ("(?:[^"\\]|\\.)*") ([1-5][0-9]{2}) ([0-9]+) cache=(true|false)$`)
var publicTarball = regexp.MustCompile(`^/(@[a-z0-9._-]+/)?[a-z0-9._-]+/-/[a-z0-9._-]+\.tgz$`)

func summarize(id string, lockData, logData []byte) (summary, error) {
	var lock map[string]string
	if err := json.Unmarshal(lockData, &lock); err != nil {
		return summary{}, fmt.Errorf("invalid parsed lock")
	}
	s := summary{Attempt: id, Hashes: map[string]string{}, Sizes: map[string]int{}, Locked: len(lock), Status: map[string]int{}, Minutes: map[string]int{}}
	for n, b := range map[string][]byte{"npm-lock.json": lockData, "npmproxy.log": logData} {
		h := sha256.Sum256(b)
		s.Hashes[n] = hex.EncodeToString(h[:])
		s.Sizes[n] = len(b)
	}
	success := map[string]bool{}
	sc := bufio.NewScanner(bytes.NewReader(logData))
	sc.Buffer(make([]byte, 4096), 64<<10)
	for sc.Scan() {
		m := linePattern.FindStringSubmatch(sc.Text())
		if m == nil {
			s.Malformed++
			continue
		}
		t, err := time.Parse(time.RFC3339, m[1])
		if err != nil {
			s.Malformed++
			continue
		}
		path, err := strconv.Unquote(m[3])
		if err != nil {
			s.Malformed++
			continue
		}
		s.Requests++
		s.Status[m[4]]++
		s.Minutes[t.UTC().Format("2006-01-02T15:04Z")]++
		if m[6] == "true" {
			s.CacheHits++
		}
		if _, ok := lock[path]; !ok {
			s.Unlisted++
			continue
		}
		if m[2] == "GET" && m[4] == "200" {
			success[path] = true
		}
	}
	if sc.Err() != nil {
		return summary{}, fmt.Errorf("proxy line exceeds bound")
	}
	s.DistinctGET200 = len(success)
	s.Missing = s.Locked - len(success)
	for path := range lock {
		if !success[path] && publicTarball.MatchString(path) {
			s.MissingRoutes = append(s.MissingRoutes, path)
		}
	}
	sort.Strings(s.MissingRoutes)
	return s, nil
}

func readStable(name string) ([]byte, error) {
	// Refuse symlink traversal, including every parent component.
	for p := name; p != "/"; p = filepath.Dir(p) {
		fi, err := os.Lstat(p)
		if err != nil {
			return nil, fmt.Errorf("named file/parent unavailable")
		}
		if fi.Mode()&os.ModeSymlink != 0 {
			return nil, fmt.Errorf("symlink refused")
		}
	}
	fd, err := syscall.Open(name, syscall.O_RDONLY|syscall.O_NOFOLLOW, 0)
	if err != nil {
		return nil, fmt.Errorf("named file unavailable")
	}
	f := os.NewFile(uintptr(fd), name)
	defer f.Close()
	fi, err := f.Stat()
	if err != nil || !fi.Mode().IsRegular() || fi.Size() > limit {
		return nil, fmt.Errorf("regular file or size guard refused")
	}
	st, ok := fi.Sys().(*syscall.Stat_t)
	if !ok || st.Uid != 410 || fi.Mode().Perm()&0077 != 0 {
		return nil, fmt.Errorf("owner/private mode guard refused")
	}
	b, err := io.ReadAll(io.LimitReader(f, limit+1))
	if err != nil || len(b) > limit {
		return nil, fmt.Errorf("bounded read refused")
	}
	after, err := f.Stat()
	if err != nil || !os.SameFile(fi, after) || fi.Size() != after.Size() || !fi.ModTime().Equal(after.ModTime()) {
		return nil, fmt.Errorf("active writer conflict")
	}
	if _, err = f.Seek(0, 0); err != nil {
		return nil, err
	}
	b2, err := io.ReadAll(io.LimitReader(f, limit+1))
	if err != nil || !bytes.Equal(b, b2) {
		return nil, fmt.Errorf("active writer conflict")
	}
	return b, nil
}

func main() {
	if len(os.Args) != 1 || os.Getuid() != 0 {
		fmt.Fprintln(os.Stderr, "STOP: attended root diagnostic, no arguments")
		os.Exit(1)
	}
	out := struct {
		Scope    string    `json:"scope"`
		Observed string    `json:"observed_utc"`
		Notes    string    `json:"limits"`
		Attempts []summary `json:"attempts"`
	}{Scope: "three named terminal attempts; aggregate-only; read-only", Observed: time.Now().UTC().Format(time.RFC3339), Notes: "Proxy logs completions only; 200 does not prove npm install success; absent requests may be platform optional dependencies; no raw URI/lock values emitted."}
	for _, id := range []string{"profrod-5c5ab7d1-1791605237", "profrod-a5944490-1791641260", "profrod-66009dac-1791658842"} {
		lock, err := readStable(filepath.Join(root, id, "npm-lock.json"))
		if err != nil {
			fmt.Fprintln(os.Stderr, "STOP:", id, "lock:", err)
			os.Exit(1)
		}
		log, err := readStable(filepath.Join(root, id, "npmproxy.log"))
		if err != nil {
			fmt.Fprintln(os.Stderr, "STOP:", id, "log:", err)
			os.Exit(1)
		}
		s, err := summarize(id, lock, log)
		if err != nil {
			fmt.Fprintln(os.Stderr, "STOP:", id, err)
			os.Exit(1)
		}
		out.Attempts = append(out.Attempts, s)
	}
	e := json.NewEncoder(os.Stdout)
	e.SetIndent("", "  ")
	if e.Encode(out) != nil {
		os.Exit(1)
	}
}
