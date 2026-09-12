package launchd

import (
	"bytes"
	"context"
	"encoding/xml"
	"errors"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"strconv"
	"strings"
	"time"

	"golang.org/x/sys/unix"
)

type Runner interface {
	Run(context.Context, string, ...string) ([]byte, error)
}

type ExecRunner struct{}

func (ExecRunner) Run(ctx context.Context, name string, args ...string) ([]byte, error) {
	return exec.CommandContext(ctx, name, args...).CombinedOutput()
}

type Config struct {
	Label                string
	Executable           string
	RuntimeRoot          string
	PlistPath            string
	Debug                bool
	SearchPath           string
	ClaudePermissionMode string
}

type Status struct {
	Installed bool `json:"installed"`
	Loaded    bool `json:"loaded"`
	Running   bool `json:"running"`
}

type Manager struct {
	Config             Config
	Runner             Runner
	UID                int
	afterInstallCommit func() error
}

func New(config Config) *Manager {
	if config.Label == "" {
		config.Label = "org.zeroemployee.zeo"
	}
	if config.PlistPath == "" {
		home, _ := os.UserHomeDir()
		config.PlistPath = filepath.Join(home, "Library", "LaunchAgents", config.Label+".plist")
	}
	return &Manager{Config: config, Runner: ExecRunner{}, UID: os.Getuid()}
}

func (m *Manager) domain() string  { return "gui/" + strconv.Itoa(m.UID) }
func (m *Manager) service() string { return m.domain() + "/" + m.Config.Label }

func (m *Manager) Install() error {
	data, err := Render(m.Config)
	if err != nil {
		return err
	}
	if err := os.MkdirAll(m.Config.RuntimeRoot, 0o700); err != nil {
		return err
	}
	if err := os.Chmod(m.Config.RuntimeRoot, 0o700); err != nil {
		return err
	}
	bindingRoot, err := openPrivateOwnedDirectory(filepath.Join(m.Config.RuntimeRoot, "bindings"), m.UID)
	if err != nil {
		return fmt.Errorf("binding root: %w", err)
	}
	defer bindingRoot.Close()
	if err := os.MkdirAll(filepath.Join(m.Config.RuntimeRoot, "service"), 0o700); err != nil {
		return err
	}
	dir := filepath.Dir(m.Config.PlistPath)
	if err := os.MkdirAll(dir, 0o700); err != nil {
		return err
	}
	file, err := os.CreateTemp(dir, ".zeo-plist-*")
	if err != nil {
		return err
	}
	temp := file.Name()
	defer os.Remove(temp)
	if err := file.Chmod(0o600); err != nil {
		file.Close()
		return err
	}
	if _, err := file.Write(data); err != nil {
		file.Close()
		return err
	}
	if err := file.Sync(); err != nil {
		file.Close()
		return err
	}
	if err := file.Close(); err != nil {
		return err
	}
	prior, err := capturePriorPlist(m.Config.PlistPath)
	if err != nil {
		return err
	}
	if err := bindingRoot.Revalidate(); err != nil {
		return fmt.Errorf("binding root changed before plist install: %w", err)
	}
	if err := os.Rename(temp, m.Config.PlistPath); err != nil {
		return err
	}
	if m.afterInstallCommit != nil {
		if err := m.afterInstallCommit(); err != nil {
			return rollbackInstallError(dir, m.Config.PlistPath, prior, err)
		}
	}
	parent, err := os.Open(dir)
	if err == nil {
		err = parent.Sync()
		parent.Close()
	}
	if err != nil {
		return err
	}
	if err := bindingRoot.Revalidate(); err != nil {
		return rollbackInstallError(dir, m.Config.PlistPath, prior, fmt.Errorf("binding root changed during plist install: %w", err))
	}
	return nil
}

type privateOwnedDirectory struct {
	path string
	uid  int
	fd   int
	stat unix.Stat_t
}

func openPrivateOwnedDirectory(path string, uid int) (*privateOwnedDirectory, error) {
	var observed unix.Stat_t
	err := unix.Lstat(path, &observed)
	if errors.Is(err, os.ErrNotExist) {
		if err := os.Mkdir(path, 0o700); err != nil && !errors.Is(err, os.ErrExist) {
			return nil, err
		}
		err = unix.Lstat(path, &observed)
	}
	if err != nil {
		return nil, err
	}
	if observed.Mode&unix.S_IFMT == unix.S_IFLNK {
		return nil, errors.New("symlink refused")
	}
	if observed.Mode&unix.S_IFMT != unix.S_IFDIR {
		return nil, errors.New("non-directory refused")
	}
	fd, err := unix.Open(path, unix.O_RDONLY|unix.O_DIRECTORY|unix.O_NOFOLLOW|unix.O_CLOEXEC, 0)
	if err != nil {
		return nil, fmt.Errorf("unsafe object refused: %w", err)
	}
	directory := &privateOwnedDirectory{path: path, uid: uid, fd: fd, stat: observed}
	if err := directory.Revalidate(); err != nil {
		directory.Close()
		return nil, err
	}
	return directory, nil
}

func (d *privateOwnedDirectory) Close() error { return unix.Close(d.fd) }

func (d *privateOwnedDirectory) Revalidate() error {
	var observed unix.Stat_t
	if err := unix.Lstat(d.path, &observed); err != nil {
		return fmt.Errorf("path unavailable or replaced: %w", err)
	}
	if observed.Mode&unix.S_IFMT == unix.S_IFLNK {
		return errors.New("symlink refused")
	}
	if observed.Mode&unix.S_IFMT != unix.S_IFDIR || observed.Dev != d.stat.Dev || observed.Ino != d.stat.Ino {
		return errors.New("replaced directory refused")
	}
	var opened unix.Stat_t
	if err := unix.Fstat(d.fd, &opened); err != nil {
		return err
	}
	if opened.Dev != d.stat.Dev || opened.Ino != d.stat.Ino {
		return errors.New("replaced directory refused")
	}
	if int(opened.Uid) != d.uid {
		return errors.New("wrong owner refused")
	}
	if opened.Mode&0o7777 != 0o700 {
		return fmt.Errorf("unsafe mode %04o refused", opened.Mode&0o7777)
	}
	return nil
}

type priorPlist struct {
	exists bool
	data   []byte
	mode   os.FileMode
}

func capturePriorPlist(path string) (priorPlist, error) {
	info, err := os.Lstat(path)
	if errors.Is(err, os.ErrNotExist) {
		return priorPlist{}, nil
	}
	if err != nil {
		return priorPlist{}, err
	}
	if !info.Mode().IsRegular() {
		return priorPlist{}, errors.New("existing plist is not a regular file")
	}
	data, err := os.ReadFile(path)
	if err != nil {
		return priorPlist{}, err
	}
	return priorPlist{exists: true, data: data, mode: info.Mode().Perm()}, nil
}

func rollbackInstallError(dir, path string, prior priorPlist, installErr error) error {
	var rollbackErr error
	if prior.exists {
		file, err := os.CreateTemp(dir, ".zeo-plist-rollback-*")
		if err != nil {
			rollbackErr = err
		} else {
			temp := file.Name()
			defer os.Remove(temp)
			if err = file.Chmod(prior.mode); err == nil {
				_, err = file.Write(prior.data)
			}
			if err == nil {
				err = file.Sync()
			}
			if closeErr := file.Close(); err == nil {
				err = closeErr
			}
			if err == nil {
				err = os.Rename(temp, path)
			}
			rollbackErr = err
		}
	} else {
		rollbackErr = os.Remove(path)
		if errors.Is(rollbackErr, os.ErrNotExist) {
			rollbackErr = nil
		}
	}
	if rollbackErr == nil {
		parent, err := os.Open(dir)
		if err == nil {
			rollbackErr = parent.Sync()
			if closeErr := parent.Close(); rollbackErr == nil {
				rollbackErr = closeErr
			}
		} else {
			rollbackErr = err
		}
	}
	if rollbackErr != nil {
		return fmt.Errorf("%w; plist rollback failed: %v", installErr, rollbackErr)
	}
	return installErr
}

func (m *Manager) Start(ctx context.Context) error {
	status, err := m.Status(ctx)
	if err != nil {
		return err
	}
	if !status.Installed {
		return errors.New("launchd definition is not installed")
	}
	if status.Loaded {
		output, err := m.Runner.Run(ctx, "launchctl", "kickstart", "-k", m.service())
		if err != nil {
			return fmt.Errorf("launchctl kickstart: %s: %w", strings.TrimSpace(string(output)), err)
		}
		return nil
	}
	output, err := m.Runner.Run(ctx, "launchctl", "bootstrap", m.domain(), m.Config.PlistPath)
	if err != nil {
		return fmt.Errorf("launchctl bootstrap: %s: %w", strings.TrimSpace(string(output)), err)
	}
	return nil
}

func (m *Manager) Stop(ctx context.Context) error {
	status, err := m.Status(ctx)
	if err != nil {
		return err
	}
	if !status.Loaded {
		return nil
	}
	output, err := m.Runner.Run(ctx, "launchctl", "bootout", m.service())
	if err != nil {
		return fmt.Errorf("launchctl bootout: %s: %w", strings.TrimSpace(string(output)), err)
	}
	// bootout can return while launchd still exposes the unloading service.
	// A subsequent Start must not kickstart that stale registration.
	waitCtx, cancel := context.WithTimeout(ctx, 10*time.Second)
	defer cancel()
	for {
		status, err := m.Status(waitCtx)
		if err != nil {
			return err
		}
		if !status.Loaded {
			return nil
		}
		select {
		case <-waitCtx.Done():
			return fmt.Errorf("launchctl bootout did not unload service: %w", waitCtx.Err())
		case <-time.After(50 * time.Millisecond):
		}
	}
}

func (m *Manager) Status(ctx context.Context) (Status, error) {
	_, statErr := os.Stat(m.Config.PlistPath)
	status := Status{Installed: statErr == nil}
	if statErr != nil && !errors.Is(statErr, os.ErrNotExist) {
		return status, statErr
	}
	output, err := m.Runner.Run(ctx, "launchctl", "print", m.service())
	if err != nil {
		if isServiceNotFound(output) {
			return status, nil
		}
		return status, fmt.Errorf("launchctl print %s: %s: %w", m.service(), strings.TrimSpace(string(output)), err)
	}
	status.Loaded = true
	switch {
	case bytes.Contains(output, []byte("state = running")):
		status.Running = true
	case bytes.Contains(output, []byte("state = ")):
		status.Running = false
	default:
		return status, fmt.Errorf("launchctl print %s returned no parseable service state", m.service())
	}
	return status, nil
}

func isServiceNotFound(output []byte) bool {
	message := strings.ToLower(string(output))
	return strings.Contains(message, "could not find service") ||
		strings.Contains(message, "service not found")
}

type plist struct {
	XMLName xml.Name `xml:"plist"`
	Version string   `xml:"version,attr"`
	Dict    dict     `xml:"dict"`
}

type dict struct {
	Entries []entry `xml:",any"`
}

type entry struct {
	XMLName xml.Name
	Value   string `xml:",chardata"`
}

func Render(config Config) ([]byte, error) {
	args := []string{config.Executable, "daemon", "run", "--runtime-root", config.RuntimeRoot}
	if config.Debug {
		args = append(args, "--debug")
	}
	if config.ClaudePermissionMode != "" {
		args = append(args, "--claude-permission-mode", config.ClaudePermissionMode)
	}
	var body strings.Builder
	body.WriteString(`<?xml version="1.0" encoding="UTF-8"?>` + "\n")
	body.WriteString(`<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">` + "\n")
	body.WriteString(`<plist version="1.0"><dict>` + "\n")
	writeKeyString(&body, "Label", config.Label)
	body.WriteString("<key>ProgramArguments</key><array>\n")
	for _, arg := range args {
		body.WriteString("<string>" + escape(arg) + "</string>\n")
	}
	body.WriteString("</array>\n")
	if config.SearchPath != "" {
		body.WriteString("<key>EnvironmentVariables</key><dict>\n")
		writeKeyString(&body, "PATH", config.SearchPath)
		body.WriteString("</dict>\n")
	}
	body.WriteString("<key>RunAtLoad</key><true/>\n<key>KeepAlive</key><true/>\n")
	writeKeyString(&body, "StandardOutPath", filepath.Join(config.RuntimeRoot, "service", "daemon.stdout.log"))
	writeKeyString(&body, "StandardErrorPath", filepath.Join(config.RuntimeRoot, "service", "daemon.stderr.log"))
	body.WriteString("</dict></plist>\n")
	return []byte(body.String()), nil
}

func writeKeyString(builder *strings.Builder, key, value string) {
	builder.WriteString("<key>" + escape(key) + "</key><string>" + escape(value) + "</string>\n")
}

func escape(value string) string {
	var buffer bytes.Buffer
	_ = xml.EscapeText(&buffer, []byte(value))
	return buffer.String()
}
