// prehash reads a GitHub body_html on stdin and prints, for each code block,
// its line count and the sha256 of its text with one final newline (what the
// runbook's pbpaste line produces from the copy button's content).
package main

import (
	"crypto/sha256"
	"fmt"
	"html"
	"io"
	"os"
	"regexp"
	"strings"
)

var (
	pre  = regexp.MustCompile(`(?s)<pre[^>]*>(.*?)</pre>`)
	clip = regexp.MustCompile(`data-snippet-clipboard-copy-content="([^"]*)"`)
	tag  = regexp.MustCompile(`<[^>]+>`)
)

func main() {
	b, _ := io.ReadAll(os.Stdin)
	s := string(b)
	fmt.Printf("clipboard attributes: %d\n", len(clip.FindAllString(s, -1)))
	for i, m := range clip.FindAllStringSubmatch(s, -1) {
		report("clip", i, html.UnescapeString(m[1]))
	}
	for i, m := range pre.FindAllStringSubmatch(s, -1) {
		report("pre", i, html.UnescapeString(tag.ReplaceAllString(m[1], "")))
	}
}

func report(kind string, i int, t string) {
	t = strings.ReplaceAll(t, "\r", "")
	if !strings.HasSuffix(t, "\n") {
		t += "\n"
	}
	fmt.Printf("%s %2d lines=%4d sha256=%x\n", kind, i, strings.Count(t, "\n"), sha256.Sum256([]byte(t)))
}
