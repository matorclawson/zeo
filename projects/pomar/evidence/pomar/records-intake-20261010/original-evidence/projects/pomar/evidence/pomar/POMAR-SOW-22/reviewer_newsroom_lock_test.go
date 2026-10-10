package pypiproxy
import("os";"testing")
func TestReviewerDeliveredNewsroomLock(t *testing.T){f,e:=os.Open("/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/zmsg-peer-reviews-20261009T2018Z/named-inputs/requirements-locked-6054093b.txt");if e!=nil{t.Fatal(e)};defer f.Close();l,e:=ParseLock(f);if e!=nil{t.Fatal(e)};if len(l)!=618{t.Fatalf("got %d unique hashes want 618",len(l))};t.Log("named export accepted: 618 unique sha256 hashes") }
