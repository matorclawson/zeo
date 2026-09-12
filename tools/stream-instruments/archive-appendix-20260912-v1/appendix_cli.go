// PROVES: Plan pins precede all fresh local export writes; no remote/credential operation exists.
// PAID-FAILURE: An accepted older archive cannot silently authorize an expanded source closure.
// proven-at: UNQUALIFIED; execution only in the Principal's isolated venue.
package main

import (
	"bytes"
	"context"
	"errors"
	"flag"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"strings"
	"time"
)

func exportAppendix(ctx context.Context, inputs []*source, output string, result appendixResult, plan []byte) error {
	if !absoluteClean(output) || !noSymlinkPath(filepath.Dir(output)) {
		return errors.New("export parent custody invalid")
	}
	for _, src := range inputs {
		if !separatePaths(src.path, output) {
			return errors.New("export overlaps input custody")
		}
	}
	if err := os.Mkdir(output, 0700); err != nil {
		return errors.New("export destination must be new")
	}
	if err := exclusiveFile(filepath.Join(output, "INCOMPLETE"), []byte("Not qualified for transfer. Retain this directory on any failure.\n")); err != nil {
		return err
	}
	repo := filepath.Join(output, "repository.git")
	if _, err := gitOutput(ctx, "", "init", "--bare", "--object-format=sha1", "--initial-branch=appendix", repo); err != nil {
		return err
	}
	for _, o := range result.Manifest.OutputObjects {
		body, ok := result.Payload[o.OID]
		if !ok || body.kind != o.Type || len(body.body) != o.Bytes || digest(body.body) != o.SHA256 || gitOID(body.kind, body.body) != o.OID {
			return errors.New("prepared output object drift")
		}
		cmd := gitCommand(ctx, repo, "hash-object", "-w", "-t", o.Type, "--stdin")
		cmd.Stdin = bytes.NewReader(body.body)
		b, err := cmd.Output()
		if err != nil || string(b) != o.OID+"\n" {
			return errors.New("exported object identity mismatch")
		}
	}
	refs := append([]pinnedRef(nil), result.Manifest.AcceptedRefs...)
	for _, r := range result.Manifest.RuntimeRefs {
		refs = append(refs, pinnedRef{Name: r.Name, OID: r.Filtered})
	}
	refs = append(refs, result.Manifest.OrgSnapshot, result.Manifest.Information)
	var commands strings.Builder
	commands.WriteString("start\n")
	for _, r := range refs {
		if !validRefName(r.Name) || !validHex(r.OID, 40) {
			return errors.New("invalid prepared output ref")
		}
		fmt.Fprintf(&commands, "create %s %s\n", r.Name, r.OID)
	}
	commands.WriteString("prepare\ncommit\n")
	cmd := gitCommand(ctx, repo, "update-ref", "--stdin")
	cmd.Stdin = strings.NewReader(commands.String())
	if _, err := cmd.Output(); err != nil {
		return errors.New("local ref transaction failed")
	}
	defaultRef := result.Manifest.AcceptedRefs[0].Name
	for _, r := range result.Manifest.AcceptedRefs {
		if r.Name == "refs/heads/archive-info" {
			defaultRef = r.Name
		}
	}
	if _, err := gitOutput(ctx, repo, "symbolic-ref", "HEAD", defaultRef); err != nil {
		return err
	}
	if _, err := gitOutput(ctx, repo, "fsck", "--strict", "--full", "--no-reflogs"); err != nil {
		return errors.New("appendix output fsck failed")
	}
	check, err := openSource(ctx, repo)
	if err != nil {
		return err
	}
	defer check.close()
	if err := validateSourceRefs(check, refs); err != nil {
		return err
	}
	closure, err := collectClosure(check, refs)
	if err != nil {
		return err
	}
	if len(closure) != len(result.Payload) {
		return errors.New("output closure size mismatch")
	}
	for oid, want := range result.Payload {
		have, ok := closure[oid]
		if !ok || want.kind != have.kind || !bytes.Equal(want.body, have.body) {
			return errors.New("output closure bytes differ")
		}
	}
	if err := checkStoredClosure(check, closure); err != nil {
		return err
	}
	if err := exclusiveFile(filepath.Join(output, "manifest.json"), plan); err != nil {
		return err
	}
	if err := exclusiveFile(filepath.Join(output, "COMPLETE"), []byte(digest(plan)+"\n")); err != nil {
		return err
	}
	if err := os.Remove(filepath.Join(output, "INCOMPLETE")); err != nil {
		return errors.New("export completion cleanup failed")
	}
	return nil
}

func runAppendix(args []string, out, errOut io.Writer) int {
	fail := func(err error) int { fmt.Fprintln(errOut, err); return 1 }
	if len(args) == 1 && (args[0] == "help" || args[0] == "--help") {
		fmt.Fprintln(out, "archive-appendix plan|export --runtime ABS_BARE --accepted ABS_BARE --org ABS_BARE --org-provenance ABS_JSON --accepted-mapping ABS_JSON --spec ABS_JSON --spec-sha256 HEX --disclosure ABS_REVIEW --output ABS_NEW_PATH [--plan-sha256 HEX]")
		return 0
	}
	if len(args) == 0 || (args[0] != "plan" && args[0] != "export") {
		return fail(errors.New("expected plan or export"))
	}
	f := flag.NewFlagSet("archive-appendix", flag.ContinueOnError)
	f.SetOutput(io.Discard)
	runtimePath := f.String("runtime", "", "")
	acceptedPath := f.String("accepted", "", "")
	orgPath := f.String("org", "", "")
	provenancePath := f.String("org-provenance", "", "")
	mapPath := f.String("accepted-mapping", "", "")
	specPath := f.String("spec", "", "")
	specPin := f.String("spec-sha256", "", "")
	disclosurePath := f.String("disclosure", "", "")
	output := f.String("output", "", "")
	planPin := f.String("plan-sha256", "", "")
	if f.Parse(args[1:]) != nil || f.NArg() != 0 {
		return fail(errors.New("invalid appendix arguments"))
	}
	for _, p := range []string{*runtimePath, *acceptedPath, *orgPath, *provenancePath, *mapPath, *specPath, *disclosurePath, *output} {
		if !absoluteClean(p) {
			return fail(errors.New("absolute canonical paths required"))
		}
	}
	for _, p := range []string{*runtimePath, *acceptedPath, *orgPath, *provenancePath, *mapPath, *specPath, *disclosurePath} {
		if !separatePaths(p, *output) {
			return fail(errors.New("output overlaps input"))
		}
	}
	if !noSymlinkPath(filepath.Dir(*output)) {
		return fail(errors.New("output parent is not canonical"))
	}
	if _, err := os.Lstat(*output); !os.IsNotExist(err) {
		return fail(errors.New("output must not exist"))
	}
	if (args[0] == "export" && !validHex(*planPin, 64)) || (args[0] == "plan" && *planPin != "") {
		return fail(errors.New("invalid reviewed plan pin"))
	}
	var spec appendixSpec
	if err := readPinnedJSON(*specPath, *specPin, &spec); err != nil {
		return fail(err)
	}
	if err := validateAppendixSpec(spec); err != nil {
		return fail(err)
	}
	var accepted manifest
	if err := readPinnedJSON(*mapPath, spec.AcceptedMappingSHA256, &accepted); err != nil {
		return fail(err)
	}
	if err := readPinnedEvidence(*provenancePath, spec.OrgProvenanceSHA256); err != nil {
		return fail(errors.New("original org provenance binding unavailable or changed"))
	}
	// The caller's reviewed specification pins the exact separate source-specific
	// disclosure review. A filename, an old privacy pass or provider data cannot
	// replace this binding. The review is read as data and never executed.
	st, err := os.Lstat(*disclosurePath)
	if err != nil || !st.Mode().IsRegular() || st.Size() > 8<<20 || !noSymlinkPath(*disclosurePath) {
		return fail(errors.New("source-specific disclosure review unavailable"))
	}
	disclosure, err := os.ReadFile(*disclosurePath)
	if err != nil || digest(disclosure) != spec.DisclosureSHA256 {
		return fail(errors.New("source-specific disclosure review mismatch"))
	}
	exe, err := os.Executable()
	if err != nil {
		return fail(errors.New("instrument identity unavailable"))
	}
	tool, err := os.ReadFile(exe)
	if err != nil {
		return fail(errors.New("instrument identity unavailable"))
	}
	ctx, cancel := context.WithTimeout(context.Background(), 20*time.Minute)
	defer cancel()
	inputs := []*source{}
	defer func() {
		for _, src := range inputs {
			src.close()
		}
	}()
	for _, p := range []string{*runtimePath, *acceptedPath, *orgPath} {
		src, err := openSource(ctx, p)
		if err != nil {
			return fail(err)
		}
		inputs = append(inputs, src)
	}
	result, err := computeAppendix(inputs[0], inputs[1], inputs[2], spec, accepted, *specPin, digest(tool))
	if err != nil {
		return fail(err)
	}
	plan := canonicalJSON(result.Manifest)
	if args[0] == "plan" {
		err = exclusiveFile(*output, plan)
	} else {
		if digest(plan) != *planPin {
			return fail(errors.New("reviewed appendix plan changed"))
		}
		err = exportAppendix(ctx, inputs, *output, result, plan)
	}
	if err != nil {
		return fail(err)
	}
	fmt.Fprintln(out, "manifest_sha256="+digest(plan))
	return 0
}

func readPinnedEvidence(path, pin string) error {
	st, err := os.Lstat(path)
	if err != nil || !st.Mode().IsRegular() || st.Size() > 8<<20 || !noSymlinkPath(path) {
		return errors.New("evidence unavailable")
	}
	b, err := os.ReadFile(path)
	if err != nil || digest(b) != pin {
		return errors.New("evidence digest mismatch")
	}
	return nil
}
