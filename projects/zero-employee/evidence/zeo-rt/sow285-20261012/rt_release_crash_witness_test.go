package release
import ("os"; "path/filepath"; "strings"; "testing")
func TestRTRollbackReconcilesOriginalInterruptedFlip(t *testing.T) {
 l:=Layout{Root:t.TempDir()}
 if _,err:=l.Install(build(t,"rt-v1",true),fakeSig{});err!=nil {t.Fatal(err)}
 if _,err:=l.Apply(build(t,"rt-v2",true),fakeSig{});err!=nil {t.Fatal(err)}
 oldRename:=rename;defer func(){rename=oldRename}()
 rename=func(from,to string)error {
  if to==filepath.Join(l.Root,"current") && strings.Contains(from,".current-") {panic("RT abrupt stop before current commit")}
  return os.Rename(from,to)
 }
 func(){defer func(){if recover()==nil {t.Fatal("fault boundary not reached")}}();l.Rollback(fakeSig{})}()
 rename=oldRename
 if _,err:=os.Stat(filepath.Join(l.Root,intentName));err!=nil {t.Fatalf("original target not retained by intent: %v",err)}
 if changed,err:=l.Reconcile(fakeSig{});err!=nil||changed=="" {t.Fatalf("reconcile: changed=%s err=%v",changed,err)}
 previous,err:=os.Readlink(filepath.Join(l.Root,"previous"));if err!=nil {t.Fatal(err)}
 current,err:=os.Readlink(filepath.Join(l.Root,"current"));if err!=nil {t.Fatal(err)}
 if previous!="releases/rt-v2" || current!="releases/rt-v1" {t.Fatalf("wrong recovered pair: current=%s previous=%s",current,previous)}
 if changed,err:=l.Reconcile(fakeSig{});err!=nil||changed!="" {t.Fatalf("second reconcile: changed=%s err=%v",changed,err)}
 if _,err:=l.Rollback(fakeSig{});err!=nil {t.Fatalf("recovered rollback unusable: %v",err)}
}
