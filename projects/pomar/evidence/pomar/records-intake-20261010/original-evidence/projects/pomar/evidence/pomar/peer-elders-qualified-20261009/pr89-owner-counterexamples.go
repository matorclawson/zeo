package seatdecl

import "testing"

func TestOwnerReviewStrictDeclarationRefusals(t *testing.T) {
 for name, mutate := range map[string]func(*Declaration){
  "unallocated ledger role": func(d *Declaration) { d.Identity.Role="ledger";d.Identity.AppID=1;d.Identity.InstallationID=2;d.Identity.GitAuthor="unallocated[bot] <1+unallocated[bot]@users.noreply.github.com>" },
  "newline in allowed DNS name": func(d *Declaration) { d.Network.AllowedHosts=[]string{"api.example.com\n"} },
  "tab in allowed DNS name": func(d *Declaration) { d.Network.AllowedHosts=[]string{"api.example.com\t"} },
  "parent directory lock path": func(d *Declaration) { d.Sources[0].Locks[0].Path=".." },
 } {
  t.Run(name,func(t *testing.T) {d:=valid();mutate(&d);if _,_,err:=Parse(encode(t,d));err==nil {t.Fatal("invalid declaration was accepted")}})
 }
}
