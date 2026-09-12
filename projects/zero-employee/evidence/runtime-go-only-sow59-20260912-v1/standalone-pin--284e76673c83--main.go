package main

import (
	"bytes"
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"io"
	"os"
	"os/signal"
	"syscall"

	"github.com/zeroemployeeorg/zero-employee/internal/bootstraptools"
)

func main() {
	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer cancel()
	if err := runBootstrap(ctx, os.Args[1:], os.Stdout); err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
}
func runBootstrap(ctx context.Context, args []string, out io.Writer) error {
	if len(args) > 0 && args[0] == "launchers" {
		return runLaunchers(args[1:], out)
	}
	if len(args) == 0 {
		return errors.New("usage: zeo-bootstrap <install-binary|launchers|isolated-ci|native-worker|bridge-install|bridge-uninstall> [--apply]")
	}
	flags := flag.NewFlagSet(args[0], flag.ContinueOnError)
	flags.SetOutput(io.Discard)
	apply := flags.Bool("apply", false, "apply reviewed changes; default is read-only preview")
	emit := func(v any) error { enc := json.NewEncoder(out); enc.SetIndent("", "  "); return enc.Encode(v) }
	runner := bootstraptools.ExecRunner{}
	switch args[0] {
	case "install-binary":
		root := flags.String("root", "", "private source-free installation root")
		artifact := flags.String("artifact", "", "supplied released Go zeo binary")
		sha := flags.String("sha256", "", "approved artifact SHA256")
		revision := flags.String("revision", "", "full reviewed source revision")
		version := flags.String("version", "", "release version")
		activate := flags.Bool("activate", false, "atomically activate this verified pin")
		team := flags.String("team-id", "", "required Developer ID TeamIdentifier on Darwin")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return errors.New("unexpected install-binary positional arguments")
		}
		result, err := bootstraptools.InstallBinary(ctx, bootstraptools.InstallOptions{Root: *root, Artifact: *artifact, SHA256: *sha, Revision: *revision, Version: *version, Apply: *apply, Activate: *activate, TeamID: *team, Runner: runner})
		if err != nil {
			return err
		}
		return emit(result)
	case "isolated-ci":
		root := flags.String("root", "", "private runtime root")
		colima := flags.String("colima", "", "absolute approved Colima binary")
		colimaSHA := flags.String("colima-sha256", "", "approved Colima digest")
		docker := flags.String("docker", "", "absolute Docker command")
		manifest := flags.String("tools-manifest", "", "reviewed measured gh/jq library closure manifest")
		manifestSHA := flags.String("tools-manifest-sha256", "", "reviewed manifest digest")
		helper := flags.String("guest-helper", "", "supplied released zeo-ci-guest binary")
		helperSHA := flags.String("guest-helper-sha256", "", "reviewed guest helper SHA256")
		helperRevision := flags.String("guest-helper-revision", "", "guest helper full source revision")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return errors.New("unexpected isolated-ci positional arguments")
		}
		var tools bootstraptools.ToolchainTools
		if err := readManifest(*manifest, *manifestSHA, &tools); err != nil {
			return err
		}
		result, err := bootstraptools.BootstrapCI(ctx, bootstraptools.CIOptions{Root: *root, Colima: *colima, ColimaSHA256: *colimaSHA, Docker: *docker, Apply: *apply, Runner: runner, Download: bootstraptools.DownloadHTTPS, Tools: tools, GuestHelper: *helper, GuestHelperSHA256: *helperSHA, GuestHelperRevision: *helperRevision})
		if err != nil {
			return err
		}
		return emit(result)
	case "native-worker":
		root := flags.String("root", "", "private runtime root")
		tart := flags.String("tart", "", "approved Tart archive or binary")
		worker := flags.String("woodpecker", "", "approved Darwin Woodpecker archive or binary")
		goArchive := flags.String("go-archive", "", "approved Darwin Go archive")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return errors.New("unexpected native-worker positional arguments")
		}
		result, err := bootstraptools.BootstrapNative(bootstraptools.NativeOptions{Root: *root, TartInput: *tart, WoodpeckerInput: *worker, GoArchive: *goArchive, Apply: *apply})
		if err != nil {
			return err
		}
		return emit(result)
	case "bridge-install", "bridge-uninstall":
		home := flags.String("home", "", "explicit service owner's home")
		uid := flags.Int("uid", -1, "explicit service owner's numeric uid")
		label := flags.String("label", "", "exact launchd label")
		plist := flags.String("plist", "", "reviewed launchd plist")
		plistSHA := flags.String("expect-source-sha256", "", "reviewed plist digest")
		binarySHA := flags.String("binary-sha256", "", "reviewed Go executable digest")
		if err := flags.Parse(args[1:]); err != nil {
			return err
		}
		if flags.NArg() != 0 {
			return errors.New("unexpected bridge service positional arguments")
		}
		options := bootstraptools.BridgeOptions{Home: *home, UID: *uid, Label: *label, Plist: *plist, PlistSHA256: *plistSHA, BinarySHA256: *binarySHA, Apply: *apply, Runner: runner}
		var result bootstraptools.BridgeReceipt
		var err error
		if args[0] == "bridge-install" {
			result, err = bootstraptools.BridgeInstall(ctx, options)
		} else {
			result, err = bootstraptools.BridgeUninstall(ctx, options)
		}
		if err != nil {
			return err
		}
		return emit(result)
	default:
		return fmt.Errorf("unknown bootstrap command %q", args[0])
	}
}
func readManifest(path, want string, value any) error {
	if len(want) != 64 {
		return errors.New("full reviewed manifest SHA256 required")
	}
	info, err := os.Lstat(path)
	if err != nil {
		return err
	}
	if !info.Mode().IsRegular() {
		return errors.New("manifest must be a regular file")
	}
	b, err := os.ReadFile(path)
	if err != nil {
		return err
	}
	sum := sha256.Sum256(b)
	if hex.EncodeToString(sum[:]) != want {
		return errors.New("manifest digest mismatch")
	}
	decoder := json.NewDecoder(bytes.NewReader(b))
	decoder.DisallowUnknownFields()
	if err = decoder.Decode(value); err != nil {
		return err
	}
	var extra any
	if err = decoder.Decode(&extra); err != io.EOF {
		return errors.New("manifest contains trailing JSON")
	}
	return nil
}
