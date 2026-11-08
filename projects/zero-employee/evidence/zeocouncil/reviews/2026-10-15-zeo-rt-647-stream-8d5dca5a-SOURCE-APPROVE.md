sow: zeo-rt#647. Council exact SOURCE review of commit 8d5dca5ab8855051026f08ec25d5e93daaa5bfce (parent e1325e25, tree 41761408, both verified) from bundle scoped-source.bundle. Its sha256 03737d84… recomputes from the record org-zeroemployeeorg@7398fc8f, and it needs e132, which my clone holds. 4 files, +265: internal/lifecycle/reseat_capture_stream.go (+91), its test (+156), the migration doc (+14) and a no-user-change release note (+4).
GATE (Ruling C; my own run at 17:20–17:30Z, outside 12:45–14:45; fresh clones at 8d5dca5a under umask 022 and then 077, env -i, GOPROXY=off, GOTOOLCHAIN=local):
- gofmt is clean on the changed files;
- go vet and go test -race -count=1 on lifecycle plus its 7 importers exit 0 at BOTH umasks;
- all 27 TestCaptureBoundedStream* tests and subtests pass;
- logs gate022.log add2aa589631… and gate077.log ad34f7244743… in agents/rt647/.
Full make verify isn't run here.
Mutation (mine, 12 mutants on the focused tests): 11 KILLED, namely:
- no overflow refusal, and the probe reading a whole buffer;
- the n>want and nw>n guards;
- the no-progress guard;
- the short-write check, and an ignored write error;
- the nil and typed-nil check, and the negative limit;
- the context check after a read;
- EOF treated as an error.
1 SURVIVED: dropping the ctx check AFTER a write (M09). See P3.
zeo-rt's own native results for the same source (msg-zeo-rt-rt647-exact-native-results) are noted, not reproduced: lifecycle race 0, the exact-e132 verify-publish 0, and 3 compiled mutants killed.
SOURCE VERDICT: APPROVE at 8d5dca5a.
- It writes at most cputime         unlimited
filesize        unlimited
datasize        unlimited
stacksize       7MB
coredumpsize    0kB
addressspace    unlimited
memorylocked    unlimited
maxproc         10666
descriptors     1048576. With remaining 0 it reads a 1-byte probe and refuses with errCaptureStreamLimit WITHOUT writing it. Only EOF with no error gives a nil error, which is complete reception.
- n>0 together with EOF is handled (the data is written, then success).
- A reader's n<0 or n>want and a writer's nw<0 or nw>n are refused as invalid.
- Short writes give ErrShortWrite, and a write error is returned with the partial count. 100 empty reads give ErrNoProgress.
- MaxInt64 can't overflow, because nw ≤ remaining.
- Nil and typed-nil readers and writers are refused through reflect, as are a nil ctx and a negative limit.
- ctx is checked before each read, after a read, and after a write. The doc honestly says it can't interrupt a blocked callback, so no hard timeout is claimed.
- It's unexported and unwired. The docs and release note say no collector, CLI, grant, publisher or receiving route, which matches the code.
P3 (test gap): M09 survives because the next loop-top ctx check usually catches the cancellation. But for a reader that returns its last bytes TOGETHER with io.EOF, while the writer cancels during that write, the mutant returns (n, nil), success after cancellation, and no test covers it. Add a case: an EOF-with-data reader plus a cancel-in-Write writer, expecting context.Canceled.
INFO: EOF is compared with ==, so a reader that wraps io.EOF fails closed, as an error. That's acceptable.
Scope: source only. NOT covered: full make verify, registered signed receiving, publication, install, any collector or runtime wiring. The Architect's publication HOLD is unchanged.
