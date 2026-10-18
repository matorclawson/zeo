from pathlib import Path
import json
p=Path(__file__).resolve().parent;w=p/'pr106'
f=w/'internal/seatterm/seatterm_test.go';text=f.read_text();anchor='\tcase "survivor":\n';assert text.count(anchor)==1
helper='''\tcase "blocked-input":
		if exec.Command("/bin/stty", "raw", "-echo").Run() != nil { os.Exit(4) }
		os.WriteFile(os.Getenv("SEATTERM_PIDFILE"), []byte(strconv.Itoa(os.Getpid())), 0o600)
		os.Stdout.WriteString("blocked-input-ready\\n")
		time.Sleep(time.Minute)
		os.Exit(0)
'''
text=text.replace(anchor,helper+anchor,1)+'''
// Reviewer-owned fixture: a closed peer must end Attach even when the PTY
// is full because the fixed attach child isn't consuming its input.
func TestReviewerClosedPeerWithBlockedPTYInput(t *testing.T) {
 pidfile := filepath.Join(t.TempDir(), "own-helper-pid")
 cl, done := dial(t, Command{Path:os.Args[0], Env:append(os.Environ(),"SEATTERM_HELPER=blocked-input","SEATTERM_PIDFILE="+pidfile),UID:-1,GID:-1},80,24)
 cl.waitFor(t,"blocked-input-ready")
 raw, err := os.ReadFile(pidfile); if err != nil { t.Fatal(err) }
 pid, err := strconv.Atoi(string(raw)); if err != nil || pid < 1 { t.Fatal("own helper PID unavailable") }
 writerDone := make(chan struct{})
 go func(){ defer close(writerDone); for i:=0;i<128;i++ { if WriteFrame(cl.conn,Data,bytes.Repeat([]byte{'a'},MaxData))!=nil{return} } }()
 time.Sleep(300*time.Millisecond)
 cl.conn.Close()
 select {
 case <-done:
 case <-time.After(DrainTimeout+3*time.Second):
   // Only this just-spawned sleeping fixture; no process group/foreign actor.
   syscall.Kill(pid,syscall.SIGKILL)
   select { case <-done: case <-time.After(5*time.Second):t.Fatal("fixture cleanup failed") }
   t.Fatal("closed peer held Attach behind unbounded PTY input write")
 }
 <-writerDone
}
'''
out=p/'seatterm-review-overlay-test.go';out.write_text(text)
f2=w/'cmd/pomar/seat_up_test.go';text2=f2.read_text()+'''
// Reviewer-owned API fixture: unchanged environment label isn't a binding
// to the current declaration source; an already-running stale source must
// remain intact while up refuses claiming it matches the new declaration.
func TestReviewerSeatUpRefusesStaleRunningSource(t *testing.T) {
 root, store, f := lifecycleHost(t)
 sum := declareSeat(t,store,"2.1.280")
 locations := seatdecl.Locations{Dir:filepath.Join(store.Root,"locations")}
 os.Mkdir(locations.Dir,0o700)
 if _,err:=locations.Move("zeocreator",0,seatdecl.Location{Where:"pomar:macbook",DeclarationSHA256:sum});err!=nil{t.Fatal(err)}
 f.envs["seat-zeocreator"]=map[string]any{"phase":"running","spec":map[string]string{"profile":"seat-zeocreator","session":"retained-session","incarnation":"retained-incarnation","sourceSHA":strings.Repeat("a",40)}}
 var out, errb bytes.Buffer
 code:=seatUpCmd([]string{"-root",root,"-records",records(t),"-here","pomar:macbook","zeocreator"},&out,&errb)
 if code==0 {t.Fatalf("current location's source c was accepted against retained source a: %s",out.String())}
 if f.creates!=0 || f.starts!=0 || f.stops!=0 {t.Fatal("mismatch mutated retained environment")}
}
'''
out2=p/'seat-up-review-overlay-test.go';out2.write_text(text2)
(p/'review-overlay.json').write_text(json.dumps({'Replace':{str(f):str(out),str(f2):str(out2)}},indent=2)+'\n')
