// PROVES: Create-only local export retains all accepted refs and adds exactly one orphan.
// PAID-FAILURE: Archive expansion must not overwrite prior accepted custody.
// proven-at: UNQUALIFIED adaptation of exportAppendix from org6a3af437.
package main

import (
	"bytes"
	"context"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"strings"
)

func exportSupport(ctx context.Context, inputs []*source, output string, result supportResult, plan []byte) error {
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
	refs := append([]pinnedRef(nil), result.Manifest.PreservedRefs...)
	refs = append(refs, result.Manifest.AddedRef)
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
	defaultRef := result.Manifest.PreservedRefs[0].Name
	for _, r := range result.Manifest.PreservedRefs {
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
