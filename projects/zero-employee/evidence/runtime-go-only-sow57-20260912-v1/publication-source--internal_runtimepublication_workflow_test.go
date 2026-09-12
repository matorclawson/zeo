package runtimepublication

import (
	"encoding/json"
	"os"
	"reflect"
	"strings"
	"testing"

	"gopkg.in/yaml.v3"
)

func TestThinWorkflowKeepsCredentialFreeReceivingAndNoWriterBuild(t *testing.T) {
	b, e := os.ReadFile("../../.github/workflows/runtime-release-publish-v1.yml")
	if e != nil {
		t.Fatal(e)
	}
	var wf struct {
		Permissions map[string]string `yaml:"permissions"`
		Jobs        map[string]struct {
			If          string            `yaml:"if"`
			Needs       string            `yaml:"needs"`
			Environment string            `yaml:"environment"`
			Permissions map[string]string `yaml:"permissions"`
			Steps       []struct {
				Name string            `yaml:"name"`
				Uses string            `yaml:"uses"`
				Run  string            `yaml:"run"`
				Env  map[string]string `yaml:"env"`
				With map[string]any    `yaml:"with"`
			} `yaml:"steps"`
		} `yaml:"jobs"`
	}
	if e = yaml.Unmarshal(b, &wf); e != nil {
		t.Fatal(e)
	}
	if len(wf.Permissions) != 0 || len(wf.Jobs) != 2 {
		t.Fatal("global authority or extra job")
	}
	for _, name := range []string{"receive", "publish"} {
		j := wf.Jobs[name]
		if j.Environment != Environment || !strings.Contains(j.If, "github.run_attempt == 1") || !strings.Contains(j.If, "github.ref == 'refs/heads/main'") {
			t.Fatal("missing protected admission")
		}
	}
	receive := wf.Jobs["receive"]
	publish := wf.Jobs["publish"]
	if !reflect.DeepEqual(receive.Permissions, map[string]string{"contents": "read", "actions": "read"}) || !reflect.DeepEqual(publish.Permissions, map[string]string{"contents": "write", "actions": "read"}) || publish.Needs != "receive" {
		t.Fatal("job permissions or dependency changed")
	}
	check, metadata := false, false
	for _, s := range receive.Steps {
		for k := range s.Env {
			if strings.Contains(k, "TOKEN") {
				t.Fatal("token exposed to receiver commands")
			}
		}
		check = check || strings.Contains(s.Run, "runtime-publication check")
		metadata = metadata || strings.Contains(s.Run, "go version -m zeo-release-support")
		if strings.Contains(s.Run, "go build") {
			t.Fatal("publication silently compiles helper")
		}
	}
	if !check || !metadata {
		t.Fatal("missing actual offline or source receiving")
	}
	writer := false
	download := false
	for _, s := range publish.Steps {
		if strings.Contains(s.Uses, "setup-go") || strings.Contains(s.Uses, "checkout") || strings.Contains(s.Run, "go build") || strings.Contains(s.Run, "go run") {
			t.Fatal("source execution under writer authority")
		}
		if strings.Contains(s.Uses, "download-artifact") {
			download = true
			if s.With["artifact-ids"] != "${{ needs.receive.outputs.artifact_id }}" || s.With["merge-multiple"] != true {
				t.Fatal("received artifact identity or flat layout lost")
			}
		}
		if strings.Contains(s.Run, "runtime-publication publish") {
			writer = true
			if !strings.Contains(s.Run, "sha256sum --check") || !strings.Contains(s.Run, "env -i") || s.Env["HELPER_SHA256"] != "${{ vars.RUNTIME_RELEASE_HELPER_SHA256 }}" || s.Env["ZEO_RUNTIME_PUBLICATION_SETTINGS_TOKEN"] != "${{ secrets.RUNTIME_RELEASE_SETTINGS_READER_TOKEN }}" {
				t.Fatal("writer bypasses protected helper or settings boundary")
			}
		}
	}
	if !writer || !download {
		t.Fatal("orphan publication workflow")
	}
}
func TestNeutralContractMatchesProductionFieldsAndInventory(t *testing.T) {
	b, e := os.ReadFile("../../contracts/runtime-publication/contract-v1.json")
	if e != nil {
		t.Fatal(e)
	}
	var c struct {
		Repository  string   `json:"repository"`
		Plan        []string `json:"plan_fields"`
		Build       []string `json:"build_fields"`
		Asset       []string `json:"asset_fields"`
		Evidence    []string `json:"evidence_fields"`
		Observation []string `json:"observation_fields"`
		Inputs      int      `json:"input_count"`
		Published   int      `json:"published_asset_count"`
	}
	if e = json.Unmarshal(b, &c); e != nil {
		t.Fatal(e)
	}
	if c.Repository != Repository || c.Inputs != 17 || c.Published != 18 {
		t.Fatal("contract identity/count drift")
	}
	for _, pair := range []struct {
		fields []string
		value  any
	}{{c.Plan, Plan{}}, {c.Build, Build{}}, {c.Asset, Asset{}}, {c.Evidence, Evidence{}}, {c.Observation, Receipt{}}} {
		typ := reflect.TypeOf(pair.value)
		var got []string
		for i := 0; i < typ.NumField(); i++ {
			got = append(got, typ.Field(i).Tag.Get("json"))
		}
		if !reflect.DeepEqual(got, pair.fields) {
			t.Fatalf("contract fields drift: %s", typ)
		}
	}
}
