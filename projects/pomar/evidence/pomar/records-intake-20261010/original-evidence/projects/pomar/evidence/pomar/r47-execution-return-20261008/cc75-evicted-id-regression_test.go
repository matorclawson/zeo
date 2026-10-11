package claudeactor

import (
 "encoding/json"
 "fmt"
 "io"
 "sync/atomic"
 "testing"
 "time"
)

// A long-lived stdio session must not regain effect authority for an old ID.
func TestReviewOldRequestIDCannotRedispatchAfterHistoryLimit(t *testing.T) {
 inR,inW:=io.Pipe()
 var out syncBuffer
 var calls atomic.Int32
 done:=make(chan error,1)
 go func(){ done<-ServeMCPController(inR,&out,[]string{"inbox"},func(string,json.RawMessage)(bridgeReply,error){calls.Add(1);return bridgeReply{Text:"original outcome"},nil}) }()
 send:=func(id int){t.Helper();fmt.Fprintf(inW,`{"jsonrpc":"2.0","id":%d,"method":"tools/call","params":{"name":"pomar_controller_request","arguments":{"capability":"inbox","data":"same input"}}}`+"\n",id)}
 wait:=func(id string,n int){t.Helper();deadline:=time.Now().Add(5*time.Second);for len(mcpReplies(t,out.String())[id])<n&&time.Now().Before(deadline){time.Sleep(time.Millisecond)};if len(mcpReplies(t,out.String())[id])<n{t.Fatal("reply timeout")}}
 for id:=1;id<=maxRecordedCalls+1;id++{send(id);wait(fmt.Sprint(id),1)}
 baseline:=calls.Load()
 send(1);wait("1",2)
 inW.Close()
 if err:=<-done;err!=nil{t.Fatal(err)}
 if calls.Load()!=baseline{t.Fatalf("same connection redispatched original request ID: calls %d -> %d",baseline,calls.Load())}
}
