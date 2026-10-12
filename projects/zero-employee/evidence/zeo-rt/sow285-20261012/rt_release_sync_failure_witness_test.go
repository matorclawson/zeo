package release
import ("os"; "path/filepath"; "testing")
func TestRTPostRenameSyncFailureRetainsRollbackTarget(t *testing.T) {
 l:=Layout{Root:t.TempDir()}
 if _,err:=l.Install(build(t,"rt-sync-v1",true),fakeSig{});err!=nil {t.Fatal(err)}
 if _,err:=l.Apply(build(t,"rt-sync-v2",true),fakeSig{});err!=nil {t.Fatal(err)}
 old:=rename;defer func(){rename=old;os.Chmod(l.Root,0700)}()
 rename=func(from,to string)error {
  if err:=os.Rename(from,to);err!=nil{return err}
  if to==filepath.Join(l.Root,"previous") {return os.Chmod(l.Root,0333)}
  return nil
 }
 _,err:=l.Rollback(fakeSig{});rename=old;os.Chmod(l.Root,0700)
 if err==nil {t.Fatal("native directory-sync fault not reached")}
 _,intentErr:=os.Stat(filepath.Join(l.Root,intentName))
 current,_:=os.Readlink(filepath.Join(l.Root,"current"));previous,_:=os.Readlink(filepath.Join(l.Root,"previous"))
 if os.IsNotExist(intentErr) && current=="releases/rt-sync-v2" && previous=="releases/rt-sync-v2" {
  t.Fatalf("post-rename directory-open failure erased intent and lost rollback target: error=%v current=%s previous=%s",err,current,previous)
 }
 if _,err:=l.Reconcile(fakeSig{});err!=nil {t.Fatal(err)}
}
