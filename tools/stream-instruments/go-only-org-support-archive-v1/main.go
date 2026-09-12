// PROVES: Exact admission, disclosure and plan pins precede every create-only export.
// PAID-FAILURE: An old archive approval does not admit new active org support sources.
// proven-at: UNQUALIFIED; candidate execution is confined to the isolated worker.
package main

import (
	"context"
	"errors"
	"flag"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"time"
)

func readEvidence(path, pin string) ([]byte, error) {
	if !absoluteClean(path) || !validHex(pin, 64) || !noSymlinkPath(path) {
		return nil, errors.New("evidence path or digest invalid")
	}
	st, err := os.Lstat(path)
	if err != nil || !st.Mode().IsRegular() || st.Size() > 8<<20 {
		return nil, errors.New("evidence unavailable")
	}
	f, err := os.Open(path)
	if err != nil {
		return nil, errors.New("evidence open failed")
	}
	defer f.Close()
	actual, err := f.Stat()
	if err != nil || !actual.Mode().IsRegular() || !os.SameFile(st, actual) {
		return nil, errors.New("evidence identity changed")
	}
	b, err := io.ReadAll(io.LimitReader(f, (8<<20)+1))
	if err != nil || len(b) > 8<<20 || digest(b) != pin {
		return nil, errors.New("evidence digest mismatch")
	}
	return b, nil
}
func readPinnedEvidence(path, pin string) error { _, err := readEvidence(path, pin); return err }

func runSupport(args []string, out, errOut io.Writer) int {
	fail := func(err error) int { fmt.Fprintln(errOut, err); return 1 }
	if len(args) == 1 && (args[0] == "help" || args[0] == "--help") {
		fmt.Fprintln(out, "org-support-archive plan|export --accepted ABS_BARE --accepted-manifest ABS_JSON --input ABS_BARE --source-map ABS_JSON --provenance ABS_JSON --spec ABS_JSON --spec-sha256 HEX --disclosure ABS_REVIEW --output ABS_NEW_PATH [--plan-sha256 HEX]")
		return 0
	}
	if len(args) == 0 || (args[0] != "plan" && args[0] != "export") {
		return fail(errors.New("expected plan or export"))
	}
	f := flag.NewFlagSet("org-support-archive", flag.ContinueOnError)
	f.SetOutput(io.Discard)
	acceptedPath := f.String("accepted", "", "")
	acceptedManifest := f.String("accepted-manifest", "", "")
	inputPath := f.String("input", "", "")
	sourceMap := f.String("source-map", "", "")
	provenance := f.String("provenance", "", "")
	specPath := f.String("spec", "", "")
	specPin := f.String("spec-sha256", "", "")
	disclosure := f.String("disclosure", "", "")
	output := f.String("output", "", "")
	planPin := f.String("plan-sha256", "", "")
	if f.Parse(args[1:]) != nil || f.NArg() != 0 {
		return fail(errors.New("invalid arguments"))
	}
	inputs := []string{*acceptedPath, *acceptedManifest, *inputPath, *sourceMap, *provenance, *specPath, *disclosure}
	if !absoluteClean(*output) || !noSymlinkPath(filepath.Dir(*output)) {
		return fail(errors.New("output parent custody invalid"))
	}
	for _, p := range inputs {
		if !absoluteClean(p) || !separatePaths(p, *output) {
			return fail(errors.New("input path or output overlap invalid"))
		}
	}
	if _, err := os.Lstat(*output); !os.IsNotExist(err) {
		return fail(errors.New("output must not exist"))
	}
	if (args[0] == "plan" && *planPin != "") || (args[0] == "export" && !validHex(*planPin, 64)) {
		return fail(errors.New("reviewed plan digest required only for export"))
	}
	var spec supportSpec
	if err := readPinnedJSON(*specPath, *specPin, &spec); err != nil {
		return fail(err)
	}
	if err := validateSupportSpec(spec); err != nil {
		return fail(err)
	}
	for _, binding := range [][2]string{{*sourceMap, spec.SourceMapSHA256}, {*provenance, spec.ProvenanceSHA256}, {*disclosure, spec.DisclosureSHA256}} {
		if err := readPinnedEvidence(binding[0], binding[1]); err != nil {
			return fail(err)
		}
	}
	accepted, err := loadAccepted(*acceptedManifest)
	if err != nil {
		return fail(err)
	}
	exe, err := os.Executable()
	if err != nil {
		return fail(errors.New("instrument identity unavailable"))
	}
	tool, err := os.ReadFile(exe)
	if err != nil {
		return fail(errors.New("instrument bytes unavailable"))
	}
	ctx, cancel := context.WithTimeout(context.Background(), 20*time.Minute)
	defer cancel()
	prior, err := openSource(ctx, *acceptedPath)
	if err != nil {
		return fail(err)
	}
	defer prior.close()
	inputSource, err := openSource(ctx, *inputPath)
	if err != nil {
		return fail(err)
	}
	defer inputSource.close()
	result, err := computeSupport(prior, inputSource, spec, accepted, *specPin, digest(tool))
	if err != nil {
		return fail(err)
	}
	plan := canonicalJSON(result.Manifest)
	if args[0] == "plan" {
		err = exclusiveFile(*output, plan)
	} else {
		if digest(plan) != *planPin {
			return fail(errors.New("reviewed export plan changed"))
		}
		err = exportSupport(ctx, []*source{prior, inputSource}, *output, result, plan)
	}
	if err != nil {
		return fail(err)
	}
	fmt.Fprintln(out, "manifest_sha256="+digest(plan))
	return 0
}
func main() { os.Exit(runSupport(os.Args[1:], os.Stdout, os.Stderr)) }
