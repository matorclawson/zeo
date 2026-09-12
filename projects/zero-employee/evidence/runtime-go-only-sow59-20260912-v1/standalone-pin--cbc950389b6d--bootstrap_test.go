package bootstraptools

import (
	"archive/tar"
	"bytes"
	"compress/gzip"
	"context"
	"encoding/json"
	"errors"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

func testDir(t *testing.T) string {
	t.Helper()
	p, err := filepath.EvalSymlinks(t.TempDir())
	if err != nil {
		t.Fatal(err)
	}
	if err = os.Chmod(p, 0700); err != nil {
		t.Fatal(err)
	}
	return p
}
func testFile(t *testing.T, root, name, body string) string {
	t.Helper()
	p := filepath.Join(root, name)
	if err := os.MkdirAll(filepath.Dir(p), 0700); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(p, []byte(body), 0600); err != nil {
		t.Fatal(err)
	}
	return p
}
func readFile(t *testing.T, p string) []byte {
	t.Helper()
	b, err := os.ReadFile(p)
	if err != nil {
		t.Fatal(err)
	}
	return b
}
func signatureRunner() Runner {
	return RunnerFunc(func(_ context.Context, c Command) (CommandResult, error) {
		if c.Path == "/usr/bin/codesign" && c.Args[0] == "-dv" {
			return CommandResult{Stderr: "TeamIdentifier=APPROVED\n"}, nil
		}
		return CommandResult{}, nil
	})
}
func fixtureInstall(t *testing.T) InstallOptions {
	t.Helper()
	root := testDir(t)
	artifact := testFile(t, testDir(t), "zeo", "fixture native executable bytes")
	return InstallOptions{Root: root, Artifact: artifact, SHA256: hash(readFile(t, artifact)), Revision: strings.Repeat("a", 40), Version: "fixture-v1", TeamID: "APPROVED", Runner: signatureRunner(), MetadataVerifier: func(string, string) error { return nil }}
}
func TestInstallPreviewDoesNotCreateRootOrRunCommands(t *testing.T) {
	o := fixtureInstall(t)
	o.Root = filepath.Join(o.Root, "not-created")
	calls := 0
	o.Runner = RunnerFunc(func(context.Context, Command) (CommandResult, error) { calls++; return CommandResult{}, nil })
	r, err := InstallBinary(context.Background(), o)
	if err != nil || r.State != "WOULD-INSTALL" || calls != 0 {
		t.Fatalf("receipt=%+v calls=%d err=%v", r, calls, err)
	}
	if _, err = os.Stat(o.Root); !errors.Is(err, os.ErrNotExist) {
		t.Fatal("preview created root")
	}
}
func TestInstallPinsOneBinaryAliasAndAtomicActivation(t *testing.T) {
	o := fixtureInstall(t)
	o.Apply = true
	o.Activate = true
	r, err := InstallBinary(context.Background(), o)
	if err != nil || r.State != "ACTIVE" {
		t.Fatalf("receipt=%+v err=%v", r, err)
	}
	if string(readFile(t, r.Binary)) != "fixture native executable bytes" {
		t.Fatal("installed wrong artifact")
	}
	alias, err := os.Readlink(r.Alias)
	if err != nil || alias != "zeo" {
		t.Fatalf("alias=%s err=%v", alias, err)
	}
	current, err := os.Readlink(r.ActiveLink)
	if err != nil || current != filepath.Join("pins", o.SHA256) {
		t.Fatalf("current=%s err=%v", current, err)
	}
	receiptBytes := readFile(t, r.Manifest)
	again, err := InstallBinary(context.Background(), o)
	if err != nil || again.State != "ACTIVE" || !bytes.Equal(receiptBytes, readFile(t, r.Manifest)) {
		t.Fatalf("reuse=%+v err=%v", again, err)
	}
	if err = os.WriteFile(r.Binary, []byte("tampered"), 0700); err != nil {
		t.Fatal(err)
	}
	if _, err = InstallBinary(context.Background(), o); err == nil {
		t.Fatal("tampered installed artifact reused")
	}
	if string(readFile(t, r.Binary)) != "tampered" {
		t.Fatal("tampering silently repaired")
	}
}
func TestInstallRefusesIncompletePinsAndForeignActivation(t *testing.T) {
	o := fixtureInstall(t)
	o.Apply = true
	pin := filepath.Join(o.Root, "pins", o.SHA256)
	if err := os.MkdirAll(pin, 0700); err != nil {
		t.Fatal(err)
	}
	if _, err := InstallBinary(context.Background(), o); err == nil {
		t.Fatal("incomplete pin accepted")
	}
	o = fixtureInstall(t)
	o.Apply = true
	o.Activate = true
	current := testFile(t, o.Root, "current", "foreign file")
	if _, err := InstallBinary(context.Background(), o); err == nil {
		t.Fatal("foreign current replaced")
	}
	if string(readFile(t, current)) != "foreign file" {
		t.Fatal("foreign current changed")
	}
}
func TestInstallRejectsWrongDigestSourceCheckoutAndGoIdentity(t *testing.T) {
	o := fixtureInstall(t)
	o.SHA256 = strings.Repeat("f", 64)
	if _, err := InstallBinary(context.Background(), o); err == nil {
		t.Fatal("wrong digest accepted")
	}
	o = fixtureInstall(t)
	if err := os.Mkdir(filepath.Join(o.Root, ".git"), 0700); err != nil {
		t.Fatal(err)
	}
	if _, err := InstallBinary(context.Background(), o); err == nil {
		t.Fatal("source checkout runtime accepted")
	}
	o = fixtureInstall(t)
	o.MetadataVerifier = nil
	if _, err := InstallBinary(context.Background(), o); err == nil {
		t.Fatal("non-Go artifact accepted")
	}
}
func TestPrivateRootRefusesBroadPermissionsAndSymlinks(t *testing.T) {
	root := testDir(t)
	if err := os.Chmod(root, 0755); err != nil {
		t.Fatal(err)
	}
	if err := PrivateRoot(root, true); err == nil {
		t.Fatal("broad root permissions silently tightened")
	}
	parent := testDir(t)
	link := filepath.Join(parent, "link")
	if err := os.Symlink(root, link); err != nil {
		t.Fatal(err)
	}
	if err := PrivateRoot(link, false); err == nil {
		t.Fatal("symlink root accepted")
	}
	if err := PrivateRoot(parent+"/../other", false); err == nil {
		t.Fatal("noncanonical path accepted")
	}
}
func makeArchive(t *testing.T, entries []tar.Header, bodies []string) []byte {
	t.Helper()
	var b bytes.Buffer
	gz := gzip.NewWriter(&b)
	tw := tar.NewWriter(gz)
	for i, h := range entries {
		if h.Typeflag == tar.TypeReg {
			h.Size = int64(len(bodies[i]))
		}
		if err := tw.WriteHeader(&h); err != nil {
			t.Fatal(err)
		}
		if h.Typeflag == tar.TypeReg {
			if _, err := tw.Write([]byte(bodies[i])); err != nil {
				t.Fatal(err)
			}
		}
	}
	if err := tw.Close(); err != nil {
		t.Fatal(err)
	}
	if err := gz.Close(); err != nil {
		t.Fatal(err)
	}
	return b.Bytes()
}
func TestVerifiedExtractionPreservesOnlySelectedSafeMembers(t *testing.T) {
	root := testDir(t)
	data := makeArchive(t, []tar.Header{{Name: "tart.app/", Typeflag: tar.TypeDir, Mode: 0755}, {Name: "tart.app/Contents/MacOS/tart", Typeflag: tar.TypeReg, Mode: 0755}, {Name: "unrelated", Typeflag: tar.TypeReg, Mode: 0644}}, []string{"", "binary", "outside"})
	if err := extractPinned(data, root, "tart.app"); err != nil {
		t.Fatal(err)
	}
	if string(readFile(t, filepath.Join(root, "tart.app/Contents/MacOS/tart"))) != "binary" {
		t.Fatal("binary missing")
	}
	if _, err := os.Stat(filepath.Join(root, "unrelated")); !errors.Is(err, os.ErrNotExist) {
		t.Fatal("unselected archive member extracted")
	}
	if err := extractPinned(data, root, "tart.app"); err == nil {
		t.Fatal("archive overwrote existing binary")
	}
}
func TestExtractionRefusesTraversalAndLinks(t *testing.T) {
	for _, h := range []tar.Header{{Name: "../escape", Typeflag: tar.TypeReg, Mode: 0644}, {Name: "tool", Typeflag: tar.TypeSymlink, Linkname: "../escape"}} {
		root := testDir(t)
		data := makeArchive(t, []tar.Header{h}, []string{"bad"})
		if err := extractPinned(data, root, "tool"); err == nil {
			t.Fatalf("unsafe member accepted: %+v", h)
		}
	}
}
func fixtureTools() ToolchainTools {
	return ToolchainTools{SourceImage: ApprovedToolSourceImage, Files: []ToolchainFile{{"/usr/bin/gh", "/usr/bin/gh", strings.Repeat("a", 64)}, {"/usr/bin/jq", "/usr/bin/jq", strings.Repeat("b", 64)}, {"/usr/lib/aarch64-linux-gnu/libjq.so.1", "/usr/lib/aarch64-linux-gnu/libjq.so.1", strings.Repeat("c", 64)}}}
}
func TestToolchainRetainsMeasuredToolsWithNoResolver(t *testing.T) {
	text, err := ToolchainDockerfile(fixtureTools())
	if err != nil {
		t.Fatal(err)
	}
	for _, required := range []string{ApprovedToolSourceImage, GoCIBase, "/usr/bin/gh --version", "/usr/bin/jq --version", "sha256sum -c -", "dpkg -i", "tmux 3.3a"} {
		if !strings.Contains(text, required) {
			t.Errorf("missing %s", required)
		}
	}
	for _, forbidden := range []string{"apt-get", "curl ", "astral-sh", "zeo-ci-toolchain:v2"} {
		if strings.Contains(text, forbidden) {
			t.Errorf("unapproved toolchain behavior: %s", forbidden)
		}
	}
	tools := fixtureTools()
	tools.Files = tools.Files[:1]
	if _, err = ToolchainDockerfile(tools); err == nil {
		t.Fatal("missing retained jq accepted")
	}
	tools = fixtureTools()
	tools.SourceImage = "mutable:latest"
	if _, err = ToolchainDockerfile(tools); err == nil {
		t.Fatal("mutable source image accepted")
	}
}
func TestCICommandIsolationIsExplicit(t *testing.T) {
	o := CIOptions{Root: "/private/runtime", Docker: "/approved/docker"}
	commands := CICommands(o, "/approved/colima")
	if len(commands) != 6 {
		t.Fatal("command stages changed")
	}
	start := strings.Join(commands[0].Args, " ")
	for _, required := range []string{"--profile zeoci", "--activate=false", "--mount none", "--ssh-agent=false", "--ssh-config=false", "--network-address=false"} {
		if !strings.Contains(start, required) {
			t.Errorf("missing isolation %s", required)
		}
	}
	if !strings.Contains(strings.Join(commands[4].Args, " "), "--context colima-zeoci build --network=none") {
		t.Fatal("image build lacks exact context or network guard")
	}
	if !strings.Contains(strings.Join(commands[2].Args, " "), WoodpeckerLinuxBinarySHA) {
		t.Fatal("guest handoff lacks worker digest")
	}
}
func TestCIPreviewIsInertAndManifestFailsBeforeMutation(t *testing.T) {
	root := testDir(t)
	colima := testFile(t, root, "colima", "colima fixture")
	docker := testFile(t, root, "docker", "docker fixture")
	calls := 0
	runner := RunnerFunc(func(context.Context, Command) (CommandResult, error) { calls++; return CommandResult{}, nil })
	helper := testFile(t, root, "zeo-ci-guest", "guest helper fixture")
	options := CIOptions{Root: filepath.Join(root, "new-root"), Colima: colima, ColimaSHA256: hash([]byte("colima fixture")), Docker: docker, Tools: fixtureTools(), Runner: runner, GuestHelper: helper, GuestHelperSHA256: hash([]byte("guest helper fixture")), GuestHelperRevision: strings.Repeat("a", 40), MetadataVerifier: func(string, string, string) error { return nil }}
	r, err := BootstrapCI(context.Background(), options)
	if err != nil || r.State != "WOULD-INSTALL" || calls != 0 {
		t.Fatalf("receipt=%+v err=%v calls=%d", r, err, calls)
	}
	if _, err = os.Stat(options.Root); !errors.Is(err, os.ErrNotExist) {
		t.Fatal("preview wrote root")
	}
	options.Apply = true
	options.Tools = ToolchainTools{}
	if _, err = BootstrapCI(context.Background(), options); err == nil {
		t.Fatal("missing toolchain proof accepted")
	}
	if calls != 0 {
		t.Fatal("bad manifest triggered command")
	}
}
func TestNativeSkeletonCannotPretendTemplateWasSealed(t *testing.T) {
	s := NativeSkeleton("/private/pinned/tart")
	for _, key := range []string{"tart_home", "controller_home", "guest_build_home", "sealed_guest_os_version", "template_name", "template_content_digest", "template_manifest_digest"} {
		if !strings.HasPrefix(s[key].(string), "CHANGE-ME") {
			t.Errorf("invented sealed value %s", key)
		}
	}
	if s["base_image"] != NativeBase || s["worker_sha256"] != WoodpeckerDarwinBinarySHA || s["guest_build_user"] != "zeobuild" {
		t.Fatal("native approved boundary changed")
	}
}
func TestArtifactInputRejectsUnapprovedBytes(t *testing.T) {
	p := testFile(t, testDir(t), "tart", "unapproved")
	if _, _, err := artifactInput(p, TartArchiveSHA, TartBinarySHA); err == nil {
		t.Fatal("unapproved Tart accepted")
	}
}

type serviceFixture struct {
	t            *testing.T
	binary       string
	label        string
	loaded       bool
	unknown      bool
	bootstraps   int
	bootouts     int
	birth        string
	afterBirth   string
	unknownBirth bool
}

func (f *serviceFixture) Run(_ context.Context, c Command) (CommandResult, error) {
	f.t.Helper()
	switch c.Path {
	case "/usr/bin/plutil":
		if c.Args[0] == "-lint" {
			return CommandResult{}, nil
		}
		switch c.Args[1] {
		case "Label":
			return CommandResult{Stdout: f.label}, nil
		case "ProgramArguments.0":
			return CommandResult{Stdout: f.binary}, nil
		case "ProgramArguments":
			data, _ := json.Marshal([]string{f.binary, "bridge", "watch", "--zeo-bin", f.binary})
			return CommandResult{Stdout: string(data)}, nil
		}
	case "/bin/launchctl":
		switch c.Args[0] {
		case "print":
			if f.unknown {
				return CommandResult{ExitCode: 1, Stderr: "permission denied"}, nil
			}
			if f.loaded {
				return CommandResult{Stdout: "service = {\n pid = 42\n}\n"}, nil
			}
			return CommandResult{ExitCode: 113, Stderr: "Could not find service"}, nil
		case "bootstrap":
			f.loaded = true
			f.bootstraps++
			return CommandResult{}, nil
		case "bootout":
			f.loaded = false
			f.bootouts++
			return CommandResult{}, nil
		}
	case "/bin/ps":
		if c.Args[len(c.Args)-1] == "comm=" {
			return CommandResult{Stdout: f.binary}, nil
		}
		if f.bootouts > 0 {
			if f.unknownBirth {
				return CommandResult{ExitCode: 1, Stderr: "permission denied"}, nil
			}
			if f.afterBirth == "" {
				return CommandResult{ExitCode: 1}, nil
			}
			return CommandResult{Stdout: f.afterBirth}, nil
		}
		return CommandResult{Stdout: f.birth}, nil
	}
	f.t.Fatalf("unexpected command: %+v", c)
	return CommandResult{}, nil
}
func fixtureBridge(t *testing.T) (BridgeOptions, *serviceFixture) {
	t.Helper()
	home := testDir(t)
	bin := testFile(t, testDir(t), "zeo", "reviewed Go artifact")
	plist := testFile(t, testDir(t), "service.plist", "reviewed plist bytes")
	f := &serviceFixture{t: t, binary: bin, label: "org.example.bridge", birth: "Thu Sep 11 12:00:00 2026"}
	o := BridgeOptions{Home: home, UID: 501, Label: f.label, Plist: plist, PlistSHA256: hash(readFile(t, plist)), BinarySHA256: hash(readFile(t, bin)), Runner: f, Sleep: func(context.Context, time.Duration) error { return nil }}
	return o, f
}
func TestBridgeInstallPreviewAndIndependentExecutableIdentity(t *testing.T) {
	o, f := fixtureBridge(t)
	r, err := BridgeInstall(context.Background(), o)
	if err != nil || r.State != "WOULD-INSTALL" || f.bootstraps != 0 {
		t.Fatalf("preview=%+v err=%v", r, err)
	}
	if _, err = os.Stat(r.Destination); !errors.Is(err, os.ErrNotExist) {
		t.Fatal("preview copied plist")
	}
	o.Apply = true
	r, err = BridgeInstall(context.Background(), o)
	if err != nil || r.State != "REGISTERED_IDENTITY_CONFIRMED" || r.PID != "42" || f.bootstraps != 1 {
		t.Fatalf("install=%+v err=%v", r, err)
	}
	if string(readFile(t, r.Destination)) != "reviewed plist bytes" {
		t.Fatal("wrong plist installed")
	}
	if _, err = BridgeInstall(context.Background(), o); err == nil {
		t.Fatal("loaded service overwritten")
	}
}
func TestBridgeUnknownRegistrationNeverMutates(t *testing.T) {
	o, f := fixtureBridge(t)
	o.Apply = true
	f.unknown = true
	if _, err := BridgeInstall(context.Background(), o); err == nil {
		t.Fatal("unknown install status accepted")
	}
	if _, err := BridgeUninstall(context.Background(), o); err == nil {
		t.Fatal("unknown uninstall status accepted")
	}
	if f.bootstraps+f.bootouts != 0 {
		t.Fatal("unknown state caused lifecycle action")
	}
	if _, err := os.Stat(filepath.Join(o.Home, "Library")); !errors.Is(err, os.ErrNotExist) {
		t.Fatal("unknown state caused filesystem mutation")
	}
}
func TestBridgeUninstallDistinguishesGoneReusedAliveAndUnknownPID(t *testing.T) {
	for _, scenario := range []string{"gone", "reused", "alive", "unknown"} {
		t.Run(scenario, func(t *testing.T) {
			o, f := fixtureBridge(t)
			o.Apply = true
			f.loaded = true
			switch scenario {
			case "reused":
				f.afterBirth = "Thu Sep 11 13:00:00 2026"
			case "alive":
				f.afterBirth = f.birth
			case "unknown":
				f.unknownBirth = true
			}
			dest := filepath.Join(o.Home, "Library", "LaunchAgents", o.Label+".plist")
			if err := os.MkdirAll(filepath.Dir(dest), 0700); err != nil {
				t.Fatal(err)
			}
			if err := os.Symlink("/missing/target", dest); err != nil {
				t.Fatal(err)
			}
			r, err := BridgeUninstall(context.Background(), o)
			wantError := scenario == "alive" || scenario == "unknown"
			if (err != nil) != wantError {
				t.Fatalf("receipt=%+v err=%v", r, err)
			}
			if !wantError && r.State != "ABSENCE_CONFIRMED" {
				t.Fatalf("absence not confirmed: %+v", r)
			}
			if _, err := os.Lstat(dest); !errors.Is(err, os.ErrNotExist) {
				t.Fatal("dangling destination remained")
			}
		})
	}
}
func TestBridgeRefusesLabelPathTraversalAndUnloadedExistingPlist(t *testing.T) {
	o, _ := fixtureBridge(t)
	o.Label = "../foreign"
	if _, err := BridgeUninstall(context.Background(), o); err == nil {
		t.Fatal("label traversal accepted")
	}
	o, _ = fixtureBridge(t)
	o.Apply = true
	dest := testFile(t, o.Home, "Library/LaunchAgents/"+o.Label+".plist", "foreign")
	if _, err := BridgeInstall(context.Background(), o); err == nil {
		t.Fatal("unloaded existing plist overwritten")
	}
	if string(readFile(t, dest)) != "foreign" {
		t.Fatal("existing plist changed")
	}
}

func TestGuestHelperInstallUsesImmutableDigestPath(t *testing.T) {
	digest := strings.Repeat("a", 64)
	commands := CICommands(CIOptions{Root: "/private/root", Docker: "/approved/docker", GuestHelperSHA256: digest}, "/approved/colima")
	helper := commands[3]
	if helper.Args[len(helper.Args)-1] != digest {
		t.Fatal("helper digest not bound as argv")
	}
	script := helper.Args[6]
	if !strings.Contains(script, `pin="$root/$1"`) || !strings.Contains(script, `test -x "$pin/zeo-ci-guest"`) || strings.Contains(script, "mv ") {
		t.Fatal("helper install could overwrite a prior plan's pinned executable")
	}
}

func TestMeasuredToolchainManifestContainsObservedClosure(t *testing.T) {
	data := readFile(t, "manifests/ci-tools-linux-arm64-20260911-v1.json")
	var tools ToolchainTools
	if err := json.Unmarshal(data, &tools); err != nil {
		t.Fatal(err)
	}
	if err := tools.Validate(); err != nil {
		t.Fatal(err)
	}
	if len(tools.Files) != 7 || tools.Versions["jq"] != "1.6" || tools.Provenance == nil || tools.Provenance.OutputSHA256 != "42ac31cae1e5fefd941ca224c55aedd72b4fbfa6bb40fc483fb34577aa973cdf" {
		t.Fatalf("incomplete observed closure: %+v", tools)
	}
	text, err := ToolchainDockerfile(tools)
	if err != nil {
		t.Fatal(err)
	}
	if strings.Count(text, "cp -L -- ") != 7 || strings.Count(text, "COPY --from=approved_tools") != 7 {
		t.Fatal("SONAME referents not materialized independently")
	}
}
