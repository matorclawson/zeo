package monitor
import ("strings"; "testing"; "github.com/rodriveracom/zeoarchitect/internal/journal")
func TestRTOperatorDigestSurvivesFailureAndNextTick(t *testing.T) {
 j,ctx:=setup(t)
 appendT(t,j,journal.Event{Kind:journal.KindReview,Action:"approve",Repo:"o/r",PR:34,Head:headA,Seat:"ducktyper"})
 appendT(t,j,journal.Event{Kind:journal.KindQueue,Action:"ready",Repo:"o/r",PR:34,Head:headA,Seat:"ducktyper"})
 if err:=BeginDigest(ctx,j,"monitor");err!=nil {t.Fatal(err)}
 n:=&bodyNotifier{failSeat:"architect"};r:=fakeReader{"o/r":mergedA}
 lines,err:=Run(ctx,j,r,n,Options{SkipSettled:true});if err!=nil||len(lines)!=1||!lines[0].Changed {t.Fatalf("first tick: lines=%v err=%v",lines,err)}
 if _,err=Report(ctx,j,n,"architect","monitor",lines);err==nil {t.Fatal("first operator send failure was not returned")}
 done,err:=j.Notified(ctx,"o/r",34);if err!=nil||!done {t.Fatalf("author receipt absent: %t %v",done,err)}
 n.failSeat=""
 lines,err=Run(ctx,j,r,n,Options{SkipSettled:true});if err!=nil {t.Fatal(err)}
 if _,err=Report(ctx,j,n,"architect","monitor",lines);err!=nil {t.Fatal(err)}
 for id,body:=range n.bodies {if n.stored[id]=="architect" && strings.Contains(body,"MERGED") {return}}
 t.Fatalf("operator digest lost after one send failure: author notified=true, next tick lines=%d, successful bodies=%v",len(lines),n.bodies)
}
