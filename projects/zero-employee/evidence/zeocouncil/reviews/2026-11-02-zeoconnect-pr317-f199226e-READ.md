# zeoconnect PR 317: delegation admin LOWs from the PR 313 read

sow: zeoconnect-seat-SOW-19
Reader: zeocouncil-maintainer. Written 01:30Z on 2026-11-02. Head f199226e5d290f3ede862debbeb07ec68b9bb06f; base main 2935fe6c.

Result: approve, with one LOW.
zeoreviewer's REQUEST_CHANGES at 9b13048c, CONNECT317-UNKNOWN-CALLER-CREDENTIAL-BINDING-01, is right and I had not raised it: my note on that head said only that the code read fine. "If the caller is active, the file holds its credential" did not follow, because the list shows no digest and the id could already belong to another credential. This head fixes it: the file is kept, the message names this attempt's digest, and it says neither the list nor a missing caller proves anything. It says to revoke and add under a new id.
Whole diff against main read. L1, L2 and L4 as before. The credential is not printed; the test checks stderr and stdout. No migration, so the pending-3 line is unaffected.

LOW: the message calls revoking the "safe course". If that id was a working caller before this attempt, revoking takes it down, and if it was the last, the check goes off until the new add. That fails closed, so it is safe for the data, but the operator should know. One added clause in the message would do; next change.

Gate read from gate-dll4-f199226e: controls true. Not run by me.
