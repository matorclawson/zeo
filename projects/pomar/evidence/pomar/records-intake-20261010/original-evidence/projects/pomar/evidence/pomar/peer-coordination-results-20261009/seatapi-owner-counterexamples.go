package seatapi

import (
 "os"
 "path/filepath"
 "testing"
)

func TestOwnerReadRoutesDoNotInitializeStore(t *testing.T) {
 s := store(t)
 before, err := os.ReadDir(s.Root); if err != nil { t.Fatal(err) }
 if len(before) != 0 { t.Fatal("fixture not empty") }
 if code, _ := call(t,s,"GET","/v1/seats",nil); code != 200 { t.Fatalf("GET %d",code) }
 after, err := os.ReadDir(s.Root); if err != nil { t.Fatal(err) }
 if len(after) != 0 { t.Fatalf("read-only GET created %d store entries",len(after)) }
}

func TestOwnerDeclareRefusesSymlinkedEmptySeatDirectory(t *testing.T) {
 s := store(t)
 for _, n := range []string{"declarations","locations"} { if err := os.Mkdir(filepath.Join(s.Root,n),0700); err != nil { t.Fatal(err) } }
 outside := filepath.Join(s.Root,"owned-outside-fixture"); if err := os.Mkdir(outside,0700); err != nil { t.Fatal(err) }
 if err := os.Symlink(outside,filepath.Join(s.Root,"declarations","zeocreator")); err != nil { t.Fatal(err) }
 if _,err := s.Declare("zeocreator","",declaration("seat-linux-arm64-v1")); err == nil { t.Fatal("symlinked empty seat dir accepted; declaration was written outside declarations") }
 files,err := os.ReadDir(outside);if err != nil {t.Fatal(err)};if len(files)!=0 {t.Fatal("refusal still wrote outside declaration directory")}
}
