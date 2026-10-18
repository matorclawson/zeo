package release
import ("os"; "path/filepath"; "strings"; "testing")
func TestRTRollbackRetainsTargetAcrossInterruptedFlip(t *testing.T) {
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
 previous,err:=os.Readlink(filepath.Join(l.Root,"previous"));if err!=nil {t.Fatal(err)}
 current,err:=os.Readlink(filepath.Join(l.Root,"current"));if err!=nil {t.Fatal(err)}
 if previous!="releases/rt-v1" || current!="releases/rt-v2" {t.Fatalf("interrupted rollback lost original target: current=%s previous=%s",current,previous)}
}
