package seatdecl
import("os";"strings";"testing")
func TestReviewerLocationStrictKeys(t *testing.T){
 l:=locations(t);v,err:=l.Move("zeocreator",0,Location{Where:"pomar:macbook",DeclarationSHA256:strings.Repeat("a",64)});if err!=nil{t.Fatal(err)}
 file:=l.path("zeocreator",v.Revision);raw,err:=os.ReadFile(file);if err!=nil{t.Fatal(err)}
 for name,change:=range map[string]string{
 "duplicate":`"where":"pomar:other","where":"pomar:macbook"`,
 "case folded":`"Where":"pomar:other","where":"pomar:macbook"`,
 "escaped duplicate":`"\u0077here":"pomar:other","where":"pomar:macbook"`,
 "unknown":`"where":"pomar:macbook","unknown":"x"`,
 "non ASCII":`"where":"pomar:macbook","ſeat":"zeocreator"`,
 }{t.Run(name,func(t *testing.T){s:=strings.Replace(string(raw),`"where":"pomar:macbook"`,change,1);if s==string(raw){t.Fatal("fixture did not change")};if err:=os.WriteFile(file,[]byte(s),0600);err!=nil{t.Fatal(err)};if _,_,err:=l.Current("zeocreator");err==nil{t.Fatal("ambiguous or unknown location key accepted")}})}
}
