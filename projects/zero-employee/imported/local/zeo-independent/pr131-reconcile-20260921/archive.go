package main
import("archive/tar";"compress/gzip";"crypto/sha256";"encoding/hex";"encoding/json";"fmt";"io";"os";"os/exec";"path/filepath";"strings";"syscall")
const root="/Users/rodbot/.local/share/zeo/go-only-migration-20260911"
const zeo="/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64"
const colima="/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima"
const id="8ab1709de62d90152dcca0a8ba73f122478f094bcc628c84863f9919d9760ab2"
const dst="/Volumes/AIPEMedia1/zeo-independent/pr131-reconcile-20260921/pr132-qualification-archive"
func must(e error){if e!=nil{panic(e)}}
func run(ex string,args ...string)[]byte{b,e:=exec.Command(ex,args...).Output();must(e);return b}
func hash(b []byte)string{h:=sha256.Sum256(b);return hex.EncodeToString(h[:])}
func save(n string,b []byte){must(os.WriteFile(filepath.Join(dst,n),b,0600))}
func main(){
 if strings.TrimSpace(string(run(colima,"ssh","--profile","zeoci","--","docker","ps","-q")))!=""{panic("guest busy")}
 must(os.MkdirAll(filepath.Dir(dst),0700));must(os.Mkdir(dst,0700))
 d:=filepath.Join(root,"local-ci/requests",id);lock,e:=os.OpenFile(filepath.Join(d,"run.lock"),os.O_RDWR,0);must(e);must(syscall.Flock(int(lock.Fd()),syscall.LOCK_EX|syscall.LOCK_NB))
 raw:=run(zeo,"ci","local","receipt","--runtime-root",root,"--id",id)
 var r struct{State string;Exit int `json:"exit_code"`;Log string `json:"log_digest"`;Request struct{ID string;Head string `json:"head_sha"`;Source string `json:"source_digest"`;Plan string `json:"plan_id"`}};must(json.Unmarshal(raw,&r))
 if r.State!="PASSED"||r.Exit!=0||r.Request.ID!=id||r.Request.Head!="58d06c7aed009c90b3fdf3458827a10d5e42e2a1"{panic("receipt mismatch")};save("verified-receipt.json",raw)
 entries,e:=os.ReadDir(d);must(e);for _,f:=range entries{if f.Name()=="run.lock"{continue};info,e:=f.Info();must(e);if !info.Mode().IsRegular(){panic("unsafe file")};b,e:=os.ReadFile(filepath.Join(d,f.Name()));must(e);save(f.Name(),b);if f.Name()=="source.bundle"&&hash(b)!=r.Request.Source{panic("source mismatch")};if f.Name()=="output.log"&&hash(b)!=r.Log{panic("log mismatch")}}
 plan,e:=os.ReadFile(filepath.Join(root,"local-ci/plans",r.Request.Plan+".json"));must(e);save("plan.json",plan)
 f,e:=os.OpenFile(filepath.Join(dst,"guest.tar.gz"),os.O_CREATE|os.O_EXCL|os.O_WRONLY,0600);must(e);cmd:=exec.Command(colima,"ssh","--profile","zeoci","--","tar","--numeric-owner","-C","/home/rodbot.guest/zeo-ci-jobs","-czf","-","--",id);cmd.Stdout=f;cmd.Stderr=os.Stderr;must(cmd.Run());must(f.Sync());must(f.Close())
 f,e=os.Open(filepath.Join(dst,"guest.tar.gz"));must(e);gz,e:=gzip.NewReader(f);must(e);tr:=tar.NewReader(gz);sourceOK,outcomeOK:=false,false
 for{h,e:=tr.Next();if e==io.EOF{break};must(e);if h.Name!=id&&!strings.HasPrefix(h.Name,id+"/"){panic("archive path")};if h.Name==id+"/source.bundle"{s:=sha256.New();_,e=io.Copy(s,tr);must(e);sourceOK=hex.EncodeToString(s.Sum(nil))==r.Request.Source};if h.Name==id+"/outcome"{b,e:=io.ReadAll(tr);must(e);outcomeOK=strings.TrimSpace(string(b))=="0"}}
 must(gz.Close());must(f.Close());if !sourceOK||!outcomeOK{panic("archive verification")}
 manifest:=map[string]string{};files,e:=os.ReadDir(dst);must(e);for _,n:=range files{f,e:=os.Open(filepath.Join(dst,n.Name()));must(e);s:=sha256.New();_,e=io.Copy(s,f);must(e);must(f.Close());manifest[n.Name()]=hex.EncodeToString(s.Sum(nil))};b,e:=json.MarshalIndent(manifest,"","  ");must(e);save("manifest.json",b)
 must(syscall.Flock(int(lock.Fd()),syscall.LOCK_UN));must(lock.Close())
 helperHash:="7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455";helper:="/home/rodbot.guest/.local/lib/zeo-ci-guest/"+helperHash+"/zeo-ci-guest"
 save("retirement-intent.txt",[]byte(id));b=run(zeo,"ci","local","retire","--runtime-root",root,"--id",id,"--retirement-helper-binary",helper,"--retirement-helper-sha256",helperHash);save("retirement.json",b);fmt.Println(string(b))
}
