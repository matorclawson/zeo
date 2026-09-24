package publish
import("context";"testing";"github.com/zeroemployeeorg/zero-employee/internal/localci")
func TestIssue717RetainedPublicationReadOnly(t *testing.T){
s:=localci.Store{Root:"/Users/rodbot/.local/share/zeo/go-only-migration-20260911"}
k,e:=s.PublicKey();if e!=nil{t.Fatal(e)}
g:=Gate{Store:s,PublicKey:k,RequiredPlanID:"ci-woodpecker-gate-v1-53ddff2e",RequiredPlanDigest:"4ce8dd91084f273e42e4321072ab0513ed3251e2a0a921ce09ca237c83a54b50",ReceiptID:"6fa4e88617e473b457bdd1031b5050ea7dc6e37ab3f4c270f35009de99dc5eca",TargetSHA:"5929a466139177408d1718cd0175ff8320290699",Ref:"refs/heads/principal/woodpecker-gate-v1",RepositoryPath:"/Users/rodbot/code/zeroemployeeorg/zero-employee-woodpecker-gate-v1",PublisherCheckoutPath:"/Users/rodbot/.local/share/zeo-independent/ci-woodpecker-gate-v1-20260919/operator-r8.RyUezN/publisher.git",Remote:"origin",AllowedRepository:"rodriveracom/zero-employee",AllowedPushURLs:map[string]bool{"https://github.com/rodriveracom/zero-employee.git":true}}
r,d,e:=g.Verify(context.Background());if e!=nil{t.Fatal(e)};t.Logf("READ_ONLY_VERIFY_PASS head=%s receipt=%s",r.Request.HeadSHA,d)
}
