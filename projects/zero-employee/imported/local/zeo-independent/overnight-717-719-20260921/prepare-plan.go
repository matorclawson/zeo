package main

import (
	"encoding/json"
	"fmt"
	"os"
	"strings"
)

func main() {
	if err := run(); err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
}
func run() error {
	b, err := os.ReadFile("/Users/rodbot/.local/share/zeo-independent/pr131-reconcile-20260921/gate-plan.json")
	if err != nil {
		return err
	}
	var p map[string]any
	if err := json.Unmarshal(b, &p); err != nil {
		return err
	}
	p["id"] = "ci-review-ed1e4b96-v1"
	p["repository_path"] = "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-review-reliability-20260921"
	commands, ok := p["commands"].([]any)
	if !ok || len(commands) != 3 {
		return fmt.Errorf("unexpected reviewed plan")
	}
	last, ok := commands[2].(string)
	if !ok || strings.Count(last, "make verify RELEASE_BASE=") != 1 {
		return fmt.Errorf("unexpected reviewed command")
	}
	last = strings.ReplaceAll(last, "6f26535b63460b25665f5b4ea17f1dcd72e05b35", "9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b")
	last = strings.Replace(last, "make verify RELEASE_BASE=", "go test -race ./internal/authorityjson ./internal/localci ./internal/delivery; make verify RELEASE_BASE=", 1)
	commands[2] = last
	p["commands"] = commands
	b, err = json.MarshalIndent(p, "", "  ")
	if err != nil {
		return err
	}
	f, err := os.OpenFile("/Users/rodbot/.local/share/zeo-independent/overnight-717-719-20260921/gate-plan-ed1e4b96.json", os.O_CREATE|os.O_EXCL|os.O_WRONLY, 0600)
	if err != nil {
		return err
	}
	defer f.Close()
	if _, err := f.Write(append(b, '\n')); err != nil {
		return err
	}
	return f.Sync()
}
