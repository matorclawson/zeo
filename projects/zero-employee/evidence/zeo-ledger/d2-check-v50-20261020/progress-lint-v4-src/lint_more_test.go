package main

import (
	"bytes"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"
)

func TestRule2UnicodeClass(t *testing.T) {
	for name, r := range map[string]string{"LRM": "‎", "RLM": "‏", "ALM": "؜", "soft hyphen": "­", "tag": "\U000e0001", "BOM": "\ufeff", "ZWSP": "​"} {
		f := CheckContent(okPath, []byte("a"+r+"b\n"), MaxProgressBytes)
		if !has(f, 2) {
			t.Errorf("%s accepted", name)
		}
	}
	f := CheckContent(okPath, []byte("\ufeffhello\n"), MaxProgressBytes)
	if !has(f, 2) || !strings.Contains(f[0].Msg, "U+FEFF") {
		t.Errorf("a leading BOM is not refused as U+FEFF: %v", f)
	}
	if SecretCount([]byte("ghp_"+strings.Repeat("a", 10)+"­"+strings.Repeat("a", 20))) == 0 || SecretCount([]byte("ghp_"+strings.Repeat("a", 10)+"‎"+strings.Repeat("a", 20))) == 0 {
		t.Errorf("a secret split by a format character was not found")
	}
}

func TestRule1SegmentsAreASCIIAndEachSpellingIsRefusedOnItsOwn(t *testing.T) {
	for _, p := range []string{"projects/pröject/sow/s/progress/2026-10-20-x.md", "projects/p/sow/strëam/progress/2026-10-20-x.md"} {
		if !InProgressDir(p) {
			t.Errorf("%s should be in the class by location", p)
		}
		if f := CheckPath(p, "100644", false); !has(f, 1) {
			t.Errorf("non-ASCII segment accepted: %s", p)
		}
	}
	// the waiver removes the name pattern, so only the traversal and character checks speak
	cases := map[string]string{
		"leading slash": "/projects/p/sow/s/progress/a.json",
		"backslash":     "projects/p/sow/s/progress/a\\b.json",
		"nul":           "projects/p/sow/s/progress/a\x00b.json",
		"dot":           "projects/p/sow/s/progress/./a.json",
		"empty":         "projects/p/sow/s/progress//a.json",
		"dot dot":       "projects/p/sow/s/progress/../a.json",
	}
	for name, p := range cases {
		want := "empty, . or .. segment"
		if name == "leading slash" || name == "backslash" || name == "nul" {
			want = "leading slash, a backslash or a NUL"
		}
		if f := CheckPath(p, "100644", true); len(f) == 0 || !strings.Contains(f[0].Msg+" "+f[len(f)-1].Msg, want) {
			t.Errorf("%s: no finding naming %q with the waiver: %v", name, want, f)
		}
	}
}

func TestMoreSecretFamilies(t *testing.T) {
	for name, s := range map[string]string{
		"github_pat": "github_pat_" + strings.Repeat("a", 30),
		"xox":        "xoxb-" + strings.Repeat("1", 12),
		"bare sk":    "sk-" + strings.Repeat("a", 25),
	} {
		if SecretCount([]byte(s)) == 0 {
			t.Errorf("%s not found", name)
		}
	}
}

func TestRunFourMiBAndPathSecretOnSymlinkAndReplaceRefs(t *testing.T) {
	d, base := repoWithBase(t)
	if err := os.MkdirAll(filepath.Join(d, "projects/p/sow/s/progress"), 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.Symlink("/etc/hosts", filepath.Join(d, "projects/p/sow/s/progress/2026-10-20-ghp_"+strings.Repeat("b", 30)+".md")); err != nil {
		t.Fatal(err)
	}
	head := commitAll(t, d)
	var o bytes.Buffer
	if code, err := Run(d, base, head, "carry", nil, &o); err != nil || code != 1 {
		t.Fatalf("code=%d err=%v", code, err)
	}
	s := o.String()
	if !strings.Contains(s, "rule 5") || strings.Contains(s, "ghp_") {
		t.Errorf("secret in the path of a symlink not found, or text leaked:\n%s", s)
	}

	// a replace ref must not change what the lint reads
	d2, b2 := repoWithBase(t)
	rel := "projects/p/sow/s/progress/2026-10-20-a.md"
	write(t, d2, rel, "---\nsow: x\n---\n", 0o644)
	h2 := commitAll(t, d2)
	bad := gitIn(t, d2, "rev-parse", h2+":"+rel)
	cmd := exec.Command("git", "-C", d2, "hash-object", "-w", "--stdin")
	cmd.Stdin = strings.NewReader("# clean\n")
	out, err := cmd.Output()
	if err != nil {
		t.Fatal(err)
	}
	gitIn(t, d2, "replace", bad, strings.TrimSpace(string(out)))
	o.Reset()
	if code, err := Run(d2, b2, h2, "carry", nil, &o); err != nil || code != 1 || !strings.Contains(o.String(), "rule 2") {
		t.Fatalf("a replace ref hid the real bytes: code=%d err=%v\n%s", code, err, o.String())
	}
}

func TestRunRefusesABadHeadRevision(t *testing.T) {
	d, base := repoWithBase(t)
	var o bytes.Buffer
	for _, rev := range []string{"HEAD", base[:12], strings.ToUpper(base), base + "\n", ""} {
		if _, err := Run(d, base, rev, "carry", nil, &o); err == nil {
			t.Errorf("head revision %q accepted", rev)
		}
	}
}

func TestExceptionDatesAndCRGuardOnTheirOwn(t *testing.T) {
	blob := strings.Repeat("a", 40)
	hdr := exceptionsHeader + "\n"
	row := func(created, expires string) string {
		return "x\t" + blob + "\t100644\t5\t" + created + "\t" + expires + "\treason\n"
	}
	early := day("2026-10-01") // before every date, so only the order and format checks can refuse
	for name, s := range map[string]string{
		"expires before created": hdr + row("2026-10-20", "2026-10-19"),
		"created not a date":     hdr + row("2026-02-31", "2026-10-27"),
		"expires not a date":     hdr + row("2026-10-20", "2026-13-01"),
		"CR in the reason":       hdr + "x\t" + blob + "\t100644\t5\t2026-10-20\t2026-10-27\trea\rson\n",
	} {
		if _, err := readExceptions([]byte(s), early); err == nil {
			t.Errorf("%s accepted", name)
		}
	}
	if _, err := readExceptions([]byte(hdr+row("2026-10-20", "2026-10-20")), early); err != nil {
		t.Errorf("expires equal to created refused: %v", err)
	}
	if _, err := readExceptions([]byte(hdr+row("2026-10-20", "2026-10-27")), day("2026-10-27")); err != nil {
		t.Errorf("expiring today refused: %v", err)
	}
}

func TestRule2DefaultIgnorablesAndVariationSelectors(t *testing.T) {
	for name, r := range map[string]string{
		"emoji presentation selector": "️", "variation selector 1": "︀", "variation selector 16 end": "️",
		"CGJ": "͏", "mongolian free variation": "᠋", "variation selector supplement": "\U000e0100",
		"hangul filler": "ㅤ", "halfwidth hangul filler": "ﾠ", "hangul choseong filler": "ᅟ",
	} {
		if f := CheckContent(okPath, []byte("a"+r+"b\n"), MaxProgressBytes); !has(f, 2) {
			t.Errorf("%s accepted", name)
		}
	}
	// ordinary non-ASCII text, including emoji WITHOUT the presentation selector, stays legal
	if f := CheckContent(okPath, []byte("café — ñandú ✅ 日本語\n"), MaxProgressBytes); len(f) != 0 {
		t.Errorf("ordinary text refused: %v", f)
	}
}
