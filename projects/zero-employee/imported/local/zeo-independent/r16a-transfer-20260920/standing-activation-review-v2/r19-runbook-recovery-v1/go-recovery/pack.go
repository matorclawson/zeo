package main
import("bytes";"crypto/sha256";"fmt";"os";"path/filepath";"strings")
func main(){
 base:="/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/r19-runbook-recovery-v1"
 var out bytes.Buffer
 out.WriteString("# Issue717 Act1 passed; Go Act2 readbacks\n\nAct1 was executed by the operator. Before/after fingerprints are identical and the boot IDs differ; second-boot key-event files are empty. Act2 compiled and executed as a Go program, with no owner removal or runtime activation. Scoped predicates passed for exact retained owner bytes, paused agent4, stopped/empty guest, complete repos2/3 inventory, org-worker process absence and unbound49202/49203, and empty private socket directory. Pipeline45 remains killed.\n\nThe posted runbook discrepancies remain explicit: raw owner-file SHA5467da3e differs from embedded policy digest74d31855, and the protected DuckTyper worker makes global process absence false. The observation document does not authorize owner removal. Original Act1 Python is retained as executed history; new automation is Go. No Act1 restart was repeated for a language conversion.\n\nFull process inventory is excluded from publication to avoid unrelated process arguments; other-workers-context.json contains only relevant CI worker lines. No credentials or private keys are embedded.\n")
 dirs:=[]string{"act1-dispatched","act2-readback-20260920T183606Z"}
 var files []string
 for _,d:=range dirs {err:=filepath.WalkDir(filepath.Join(base,d),func(p string,e os.DirEntry,err error)error{if err!=nil{return err};if !e.IsDir()&&e.Name()!="process-inventory.txt" {files=append(files,p)};return nil});if err!=nil{panic(err)}}
 files=append(files,filepath.Join(base,"go-recovery/act2.go"))
 for i,p:=range files {b,e:=os.ReadFile(p);if e!=nil{panic(e)};name,_:=filepath.Rel(base,p);fmt.Fprintf(&out,"\n## Evidence %d: %s\n\nSHA256 `%x`\n\n```text\n",i+1,name,sha256.Sum256(b));for j,line:=range strings.Split(strings.TrimSuffix(string(b),"\n"),"\n"){fmt.Fprintf(&out,"%04d: %s\n",j+1,line)};out.WriteString("```\n")}
 p:=filepath.Join(base,"issue-717-act1-passed-go-act2-readback-v1.md");if e:=os.WriteFile(p,out.Bytes(),0600);e!=nil{panic(e)};fmt.Printf("%s\n%d bytes\nSHA256 %x\n",p,out.Len(),sha256.Sum256(out.Bytes()))
}
