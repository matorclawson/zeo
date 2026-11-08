// progress-lint-v4: form checks for the plain progress records class. v4 answers the council disposition of 2026-10-20
// 10:18Z on v3: rule 4 (a SHIPPED ledger item whose check points into progress/) left this lint for good. A lexical
// imitation of a YAML reader was refused after three rounds; rule 4 now belongs to the real ledger reader in
// zero-employee (corpus.ParseFrontmatter). v1 to v3 are kept unchanged beside this one.
//
// Authority: records-owner decisions (Architect ans_cf03389f752459e4 and ans_f82c998c2abead55, 2026-10-20) on the
// council advice (ans_dfbf19ab0e779d7c): rules 1 to 5, a 64 KiB limit, refuse never truncate.
//
//	rule 1  path: projects/<project>/sow/<stream>/progress/<date>-<slug>.md with ASCII project and stream segments
//	        and a real calendar date; a regular file (git mode 100644); no "..", ".", empty segment, backslash,
//	        NUL or leading slash; the class is matched case-insensitively (a Progress or PROGRESS directory is in
//	        the class and fails the pattern); one file per name, compared case-folded over the whole path.
//	rule 2  content: valid UTF-8; no control byte except tab and LF; no character of Unicode class Cc, Cf, Zl or Zp,
//	        no variation selector and no other default-ignorable code point (U+034F, the combining grapheme joiner, is one) (this
//	        refuses the emoji presentation selector U+FE0F: a plain progress record is plain text); first line is
//	        not "---"; no line starts with a ledger key.
//	rule 3  size: at most 64 KiB (an exception row may name a larger exact limit); over the limit is refused.
//	rule 4  NOT HERE. See zero-employee; this lint never reads a ledger.
//	rule 5  secret-pattern scan over content and path; prints counts and paths only, never the matched text. A path
//	        that holds a secret pattern is withheld and named by a sha256 prefix.
//
// Only standard library. Reads git objects through the git binary; never executes repository content.
package main

import (
	"crypto/sha256"
	"encoding/hex"
	"fmt"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"time"
	"unicode"
	"unicode/utf8"
)

const MaxProgressBytes = 64 * 1024

// progressDir is broad on purpose: any project or stream spelling in the class location is checked, and one that
// is not ASCII fails the strict name pattern below.
var progressDir = regexp.MustCompile(`(?i)^projects/[^/]+/sow/[^/]+/progress(/|$)`)
var progressPath = regexp.MustCompile(`^projects/[A-Za-z0-9][A-Za-z0-9._-]*/sow/[A-Za-z0-9][A-Za-z0-9._-]*/progress/([0-9]{4}-[0-9]{2}-[0-9]{2})-[A-Za-z0-9][A-Za-z0-9-]*\.md$`)

var secretPatterns = []*regexp.Regexp{
	regexp.MustCompile(`BEGIN [A-Z ]*PRIVATE KEY`),
	regexp.MustCompile(`gh[pousr]_[A-Za-z0-9]{20,}`),
	regexp.MustCompile(`github_pat_[A-Za-z0-9_]{20,}`),
	regexp.MustCompile(`sk-ant-[A-Za-z0-9_-]{20,}`),
	regexp.MustCompile(`\bsk-[A-Za-z0-9]{20,}`),
	regexp.MustCompile(`AKIA[0-9A-Z]{16}`),
	regexp.MustCompile(`xox[baprs]-[A-Za-z0-9-]{10,}`),
	regexp.MustCompile(`server-token`),
}

// Finding is one refusal. Msg never contains file content or matched secret text. The path is quoted so a
// path holding a newline cannot forge a line of output.
type Finding struct {
	Rule int
	Path string
	Msg  string
}

// displayPath quotes a path for output; a path that itself holds a secret pattern is withheld and named by a hash prefix.
func displayPath(p string) string {
	if SecretCount([]byte(p)) > 0 {
		sum := sha256.Sum256([]byte(p))
		return fmt.Sprintf("<path withheld: secret pattern in the path, sha256 %s>", hex.EncodeToString(sum[:])[:12])
	}
	return strconv.Quote(p)
}

func (f Finding) String() string {
	return fmt.Sprintf("FAIL rule %d %s: %s", f.Rule, displayPath(f.Path), f.Msg)
}

// InProgressDir reports whether a path belongs to the progress class by location (case-insensitive).
func InProgressDir(p string) bool { return progressDir.MatchString(p) }

// validDate reports whether s is a real calendar date YYYY-MM-DD.
func validDate(s string) bool {
	if len(s) != 10 {
		return false
	}
	_, err := time.Parse("2006-01-02", s)
	return err == nil
}

// CheckPath applies rule 1 to the path and git mode. waivePattern is for an exception row only: it excuses the
// name pattern and nothing else.
func CheckPath(p, mode string, waivePattern bool) []Finding {
	var out []Finding
	if strings.HasPrefix(p, "/") || strings.Contains(p, "\\") || strings.ContainsRune(p, 0) {
		out = append(out, Finding{1, p, "path has a leading slash, a backslash or a NUL"})
	}
	for _, seg := range strings.Split(p, "/") {
		if seg == ".." || seg == "." || seg == "" {
			out = append(out, Finding{1, p, "path has an empty, . or .. segment"})
			break
		}
	}
	if !waivePattern {
		m := progressPath.FindStringSubmatch(p)
		if m == nil {
			out = append(out, Finding{1, p, "path does not match projects/<project>/sow/<stream>/progress/<date>-<slug>.md"})
		} else if !validDate(m[1]) {
			out = append(out, Finding{1, p, "the date in the file name is not a real calendar date"})
		}
	}
	if mode != "100644" {
		out = append(out, Finding{1, p, "git mode " + mode + " is not a regular non-executable file (100644)"})
	}
	return out
}

// forbiddenRune is the rule 2 class: Cc, Cf, Zl, Zp, variation selectors and the other default-ignorable
// code points, except tab and LF.
func forbiddenRune(r rune) bool {
	if r == '\t' || r == '\n' {
		return false
	}
	return unicode.Is(unicode.Cc, r) || unicode.Is(unicode.Cf, r) || unicode.Is(unicode.Zl, r) || unicode.Is(unicode.Zp, r) ||
		unicode.Is(unicode.Variation_Selector, r) || unicode.Is(unicode.Other_Default_Ignorable_Code_Point, r)
}

var ledgerLine = regexp.MustCompile(`(?im)^\s*["']?ledger["']?\s*:`)

// CheckContent applies rules 2 and 3 to the file bytes; limit is the rule 3 byte limit for this file.
func CheckContent(p string, b []byte, limit int) []Finding {
	var out []Finding
	if len(b) > limit {
		out = append(out, Finding{3, p, fmt.Sprintf("%d bytes exceeds the %d byte limit", len(b), limit)})
	}
	if !utf8.Valid(b) {
		out = append(out, Finding{2, p, "content is not valid UTF-8"})
		return out
	}
	for i, r := range string(b) {
		if forbiddenRune(r) {
			out = append(out, Finding{2, p, fmt.Sprintf("control or format character U+%04X (Unicode class Cc, Cf, Zl or Zp) at offset %d", r, i)})
			break
		}
	}
	first := string(b)
	if i := strings.IndexByte(first, '\n'); i >= 0 {
		first = first[:i]
	}
	if strings.TrimRight(first, "\r") == "---" {
		out = append(out, Finding{2, p, "first line is --- (YAML frontmatter)"})
	}
	if ledgerLine.Match(b) {
		out = append(out, Finding{2, p, "a line starts with a ledger key"})
	}
	return out
}

// stripInvisible removes every format character (class Cf: zero-width, bidi, soft hyphen, BOM, tags).
func stripInvisible(s string) string {
	return strings.Map(func(r rune) rune {
		if unicode.Is(unicode.Cf, r) {
			return -1
		}
		return r
	}, s)
}

// SecretCount applies rule 5: it returns how many pattern hits the text has (never the text itself).
func SecretCount(b []byte) int {
	s := stripInvisible(string(b))
	n := 0
	for _, re := range secretPatterns {
		n += len(re.FindAllString(s, -1))
	}
	return n
}

// CheckSecrets turns a hit count over the content and the path into a finding that carries counts only.
func CheckSecrets(p string, b []byte) []Finding {
	var out []Finding
	if n := SecretCount(b); n > 0 {
		out = append(out, Finding{5, p, fmt.Sprintf("%d secret-pattern hit(s) in the content; text not printed", n)})
	}
	if n := SecretCount([]byte(p)); n > 0 {
		out = append(out, Finding{5, p, fmt.Sprintf("%d secret-pattern hit(s) in the path; text not printed", n)})
	}
	return out
}

func sortFindings(f []Finding) {
	sort.SliceStable(f, func(i, j int) bool {
		if f[i].Path != f[j].Path {
			return f[i].Path < f[j].Path
		}
		return f[i].Rule < f[j].Rule
	})
}
