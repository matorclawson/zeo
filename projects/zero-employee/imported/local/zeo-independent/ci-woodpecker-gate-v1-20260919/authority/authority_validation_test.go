package delivery

import (
 "bytes"
 "encoding/json"
 "io"
 "os"
 "path/filepath"
 "testing"
 "time"
 "github.com/zeroemployeeorg/zero-employee/internal/localci"
)

// Pure document validation. No installer, provider, Keychain or runtime store calls.
func TestSOW717AuthorityDocuments(t *testing.T) {
 dir:=os.Getenv("SOW717_PACKET")
 if dir=="" {t.Fatal("SOW717_PACKET required")}
 decode:=func(name string,v any) {
  t.Helper(); b,e:=os.ReadFile(filepath.Join(dir,name)); if e!=nil {t.Fatal(e)}
  d:=json.NewDecoder(bytes.NewReader(b)); d.DisallowUnknownFields()
  if e=d.Decode(v);e!=nil {t.Fatal(e)}
  var extra any; if e=d.Decode(&extra);e!=io.EOF {t.Fatal("trailing JSON",e)}
 }
 var plan localci.Plan; decode("zero-employee-server-plan-v1.draft.json",&plan)
 if e:=plan.Validate();e!=nil {t.Fatal(e)}
 // Fill only time and digest fields from explicitly marked templates.
 var raw map[string]any; decode("zero-employee-publisher-policy-v1.template.json",&raw)
 now:=time.Now().UTC().Truncate(time.Second)
 raw["issued_at"]=now.Format(time.RFC3339);raw["expires_at"]=now.Add(30*24*time.Hour).Format(time.RFC3339)
 b,_:=json.Marshal(raw); var pub DeliveryPolicy
 d:=json.NewDecoder(bytes.NewReader(b)); d.DisallowUnknownFields();if e:=d.Decode(&pub);e!=nil {t.Fatal(e)}
 if e:=pub.Validate();e!=nil {t.Fatal(e)}
 decode("zero-employee-lifecycle-policy-v1.template.json",&raw)
 raw["template_digest"]=localci.Digest(plan);raw["publisher_digest"]=localci.Digest(pub)
 // Use a fresh map: json.Unmarshal into non-nil maps retains unrelated keys.
 var life ServerLifecyclePolicy
 lb,e:=os.ReadFile(filepath.Join(dir,"zero-employee-lifecycle-policy-v1.template.json"));if e!=nil{t.Fatal(e)}
 var lm map[string]any;if e=json.Unmarshal(lb,&lm);e!=nil{t.Fatal(e)}
 lm["template_digest"]=localci.Digest(plan);lm["publisher_digest"]=localci.Digest(pub)
 lb,_=json.Marshal(lm);d=json.NewDecoder(bytes.NewReader(lb));d.DisallowUnknownFields();if e=d.Decode(&life);e!=nil{t.Fatal(e)}
 if e=life.validate();e!=nil{t.Fatal(e)}
 if life.TemplatePlanID!=plan.ID || life.PublisherPolicyID!=pub.ID || pub.Repository!=plan.Repository || pub.RepositoryPath!=plan.RepositoryPath || pub.BaseBranch!=plan.Server.Source.TargetBranch {t.Fatal("cross-document binding mismatch")}
 if plan.Server.AgentID!=1 || plan.Server.RepositoryID!=2 || pub.Identity.ExpectedIntegrationID!=4796237 || plan.CheckName!="ci/zeo/runtime" {t.Fatal("operator identity mismatch")}
 // Negative cases exercise the actual validators, not copies of their rules.
 bad:=life;bad.MaxSourceBytes=1<<30;if bad.validate()==nil{t.Fatal("oversized source accepted")}
 badPlan:=plan;badPlan.Commands=[]string{"echo bypass"};if badPlan.Validate()==nil{t.Fatal("mixed executor accepted")}
 out:=os.Getenv("SOW717_OUTPUT")
 if out!="" {
  if e=os.Mkdir(out,0700);e!=nil{t.Fatal(e)}
  for name,obj:=range map[string]any{"zero-employee-server-plan-v1.json":plan,"zero-employee-publisher-policy-v1.json":pub,"zero-employee-lifecycle-policy-v1.json":life} {
   data,e:=json.MarshalIndent(obj,"","  ");if e!=nil{t.Fatal(e)};if e=os.WriteFile(filepath.Join(out,name),append(data,'\n'),0600);e!=nil{t.Fatal(e)}
  }
 }
 t.Logf("TYPED_VALIDATION_PASS plan=%s publisher=%s issued=%s expires=%s",localci.Digest(plan),localci.Digest(pub),pub.IssuedAt.Format(time.RFC3339),pub.ExpiresAt.Format(time.RFC3339))
}
