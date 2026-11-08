package main

import (
	"bytes"
	"crypto/sha256"
	"encoding/hex"
	"flag"
	"fmt"
	"io"
	"os"
	"os/exec"
	"regexp"
	"strconv"
	"strings"
	"time"
)

const exceptionsHeader = "path\tblob_id\tmode\tmax_bytes\tcreated\texpires\treason"

// MaxExceptionRows keeps the records-branch-only exception list from growing: it covers the eleven JSON
// companions that left the progress class (Architect ans_f82c998c2abead55: a written, dated exception that
// expires with the deletion, and the list never grows). The caller also pins the whole file by sha256.
const MaxExceptionRows = 11

// exception binds one path to one blob, one mode and one exact size limit.
type exception struct {
	blob     string
	mode     string
	maxBytes int
}

type change struct {
	status, mode, blob, path string
}

var fortyHex = regexp.MustCompile(`^[0-9a-f]{40}$`)
var sixtyFourHex = regexp.MustCompile(`^[0-9a-f]{64}$`)

func git(root string, args ...string) ([]byte, error) {
	cmd := exec.Command("git", append([]string{"-C", root}, args...)...)
	cmd.Env = append(os.Environ(), "GIT_NO_REPLACE_OBJECTS=1", "GIT_OPTIONAL_LOCKS=0", "GIT_TERMINAL_PROMPT=0", "LC_ALL=C")
	var out, errb bytes.Buffer
	cmd.Stdout, cmd.Stderr = &out, &errb
	if err := cmd.Run(); err != nil {
		return nil, fmt.Errorf("git %s: %v: %s", strings.Join(args, " "), err, strings.TrimSpace(errb.String()))
	}
	return out.Bytes(), nil
}

// readExceptions parses the exception list: exact header, LF only, at most MaxExceptionRows rows of seven
// fields, lower-case 40-hex blob ids, mode 100644, a positive byte limit, real created and expires dates with
// expires not before created and not before today, unique paths.
func readExceptions(b []byte, today time.Time) (map[string]exception, error) {
	if bytes.ContainsRune(b, '\r') {
		return nil, fmt.Errorf("exception list has a carriage return")
	}
	m := map[string]exception{}
	lines := strings.Split(strings.TrimSuffix(string(b), "\n"), "\n")
	if len(b) == 0 || lines[0] != exceptionsHeader {
		return nil, fmt.Errorf("exception list header is not %q", exceptionsHeader)
	}
	td := today.UTC().Format("2006-01-02")
	for _, line := range lines[1:] {
		f := strings.Split(line, "\t")
		if len(f) != 7 {
			return nil, fmt.Errorf("exception row has %d fields, not 7: %q", len(f), line)
		}
		for _, x := range f {
			if x == "" {
				return nil, fmt.Errorf("exception row has an empty field: %q", line)
			}
		}
		if !fortyHex.MatchString(f[1]) {
			return nil, fmt.Errorf("exception row has a bad blob id: %q", f[1])
		}
		if f[2] != "100644" {
			return nil, fmt.Errorf("exception row mode is %q, not 100644", f[2])
		}
		mb, err := strconv.Atoi(f[3])
		if err != nil || mb < 1 {
			return nil, fmt.Errorf("exception row max_bytes is not a positive integer: %q", f[3])
		}
		if !validDate(f[4]) || !validDate(f[5]) {
			return nil, fmt.Errorf("exception row has a date that is not a real YYYY-MM-DD date: %q", line)
		}
		if f[5] < f[4] {
			return nil, fmt.Errorf("exception row expires %s before it was created %s", f[5], f[4])
		}
		if f[5] < td {
			return nil, fmt.Errorf("exception row for %q expired on %s (today %s): the list is refused whole", f[0], f[5], td)
		}
		if _, dup := m[f[0]]; dup {
			return nil, fmt.Errorf("duplicate exception path %q", f[0])
		}
		m[f[0]] = exception{blob: f[1], mode: f[2], maxBytes: mb}
		if len(m) > MaxExceptionRows {
			return nil, fmt.Errorf("exception list has more than %d rows: it never grows", MaxExceptionRows)
		}
	}
	return m, nil
}

func parseRaw(b []byte) []change {
	// git diff-tree -r -z --raw: ":oldmode newmode oldsha newsha status\0path\0"
	var out []change
	parts := bytes.Split(b, []byte{0})
	for i := 0; i+1 < len(parts); i += 2 {
		meta := strings.Fields(strings.TrimPrefix(string(parts[i]), ":"))
		if len(meta) < 5 {
			continue
		}
		out = append(out, change{status: meta[4], mode: meta[1], blob: meta[3], path: string(parts[i+1])})
	}
	return out
}

// Run lints the diff base..head. scope is "carry" (exceptions are NOT honored: the files may not be carried)
// or "records" (a listed path plus matching blob id plus mode is excepted from the name pattern only; its
// size limit, content and secret checks and the case-twin check still apply).
func Run(root, base, head, scope string, exc map[string]exception, w io.Writer) (int, error) {
	if !fortyHex.MatchString(base) || !fortyHex.MatchString(head) {
		return 0, fmt.Errorf("base and head must be full lower-case 40-hex commit ids")
	}
	raw, err := git(root, "diff-tree", "-r", "-z", "--raw", "--no-renames", "--diff-filter=ACMRT", base, head)
	if err != nil {
		return 0, err
	}
	changes := parseRaw(raw)
	tree, err := git(root, "ls-tree", "-r", "--name-only", "-z", head)
	if err != nil {
		return 0, err
	}
	twin := map[string]map[string]bool{}
	for _, p := range bytes.Split(tree, []byte{0}) {
		s := string(p)
		if InProgressDir(s) {
			k := strings.ToLower(s)
			if twin[k] == nil {
				twin[k] = map[string]bool{}
			}
			twin[k][s] = true
		}
	}
	var findings []Finding
	checked, excepted := 0, 0
	for _, c := range changes {
		if InProgressDir(c.path) {
			limit, waive := MaxProgressBytes, false
			if scope == "records" {
				if e, ok := exc[c.path]; ok && e.blob == c.blob && e.mode == c.mode {
					waive, limit = true, e.maxBytes
					excepted++
					fmt.Fprintf(w, "EXCEPTED %s (records-branch-only, blob %s, limit %d)\n", displayPath(c.path), c.blob[:12], limit)
				}
			}
			checked++
			findings = append(findings, CheckPath(c.path, c.mode, waive)...)
			if len(twin[strings.ToLower(c.path)]) > 1 {
				findings = append(findings, Finding{1, c.path, "a case-insensitive twin exists in the head tree"})
			}
			if c.mode == "100644" {
				b, err := git(root, "cat-file", "blob", c.blob)
				if err != nil {
					return 0, err
				}
				findings = append(findings, CheckContent(c.path, b, limit)...)
				findings = append(findings, CheckSecrets(c.path, b)...)
			} else {
				findings = append(findings, CheckSecrets(c.path, nil)...)
			}
		}
	}
	sortFindings(findings)
	for _, f := range findings {
		fmt.Fprintln(w, f)
	}
	fmt.Fprintf(w, "## progress-lint-v4 summary: scope=%s progress_files=%d excepted=%d findings=%d\n", scope, checked, excepted, len(findings))
	if len(findings) > 0 {
		fmt.Fprintln(w, "## progress-lint-v4 verdict: REFUSE")
		return 1, nil
	}
	fmt.Fprintln(w, "## progress-lint-v4 verdict: PASS")
	return 0, nil
}

// realMain returns the exit code: 0 pass, 1 refusal, 2 run error, 64 usage.
func realMain(args []string, stdout, stderr io.Writer, today time.Time) int {
	fs := flag.NewFlagSet("progress-lint", flag.ContinueOnError)
	fs.SetOutput(stderr)
	root := fs.String("root", ".", "org checkout")
	base := fs.String("base", "", "full base commit id")
	head := fs.String("head", "", "full head commit id")
	scope := fs.String("scope", "carry", "carry (exceptions not honored) or records (exceptions honored)")
	excFile := fs.String("exceptions", "", "exception list (scope records)")
	excSum := fs.String("exceptions-sha256", "", "sha256 the exception list file must have (scope records)")
	if err := fs.Parse(args); err != nil {
		return 64
	}
	if fs.NArg() != 0 || *base == "" || *head == "" || (*scope != "carry" && *scope != "records") {
		fmt.Fprintln(stderr, "usage: progress-lint -root <checkout> -base <40-hex> -head <40-hex> [-scope carry|records] [-exceptions file -exceptions-sha256 hex]")
		return 64
	}
	exc := map[string]exception{}
	if *scope == "records" {
		if *excFile == "" || !sixtyFourHex.MatchString(*excSum) {
			fmt.Fprintln(stderr, "scope records needs -exceptions and a 64-hex -exceptions-sha256")
			return 64
		}
		b, err := os.ReadFile(*excFile)
		if err != nil {
			fmt.Fprintln(stderr, "ERROR:", err)
			return 2
		}
		sum := sha256.Sum256(b)
		if hex.EncodeToString(sum[:]) != *excSum {
			fmt.Fprintln(stderr, "REFUSE: the exception list does not have the pinned sha256")
			return 1
		}
		if exc, err = readExceptions(b, today); err != nil {
			fmt.Fprintln(stderr, "REFUSE:", err)
			return 1
		}
	}
	code, err := Run(*root, *base, *head, *scope, exc, stdout)
	if err != nil {
		fmt.Fprintln(stderr, "ERROR:", err)
		return 2
	}
	return code
}

func main() { os.Exit(realMain(os.Args[1:], os.Stdout, os.Stderr, time.Now())) }
