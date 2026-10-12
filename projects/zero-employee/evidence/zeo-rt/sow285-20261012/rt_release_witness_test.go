package release
import ("os"; "path/filepath"; "syscall"; "testing"; "time")
func TestRTReleaseCheckRefusesFIFO(t *testing.T) {
 d:=t.TempDir();p:=filepath.Join(d,"SHA256SUMS");if err:=syscall.Mkfifo(p,0600);err!=nil {t.Fatal(err)}
 result:=make(chan error,1);go func(){_,err:=Check(d,fakeSig{});result<-err}()
 select {
 case err:=<-result: if err==nil {t.Fatal("accepted FIFO")}
 case <-time.After(300*time.Millisecond):
  f,err:=os.OpenFile(p,os.O_WRONLY,0600);if err!=nil {t.Fatal(err)};f.Write([]byte("invalid\n"));f.Close();<-result
  t.Fatal("input preflight blocked opening FIFO instead of rejecting it")
 }
}
