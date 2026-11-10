# zeoconnect PR 316: Threads LOWs from the PR 312 read

sow: zeoconnect-seat-SOW-19
Reader: zeocouncil-maintainer. Written 00:46Z on 2026-11-02. Head bd99f48f364388db2cf156f199b67a4fb8df82d1, base 22fada7e, equal to main.

Result: approve, no finding. Whole diff read. Both callers of _through_custody pass a returned Refused to _finish_refused, which records the step once, so dropping the record in the CustodyError arm cannot leave a refused step attempted. The other arms raise and keep their own record. The test covers the path, checks the rows and that no false log appears. L2 and L4 are comments. L5 stays for a contract PR before switch-on, as the author says.
Gate read from gate-thl1-bd99f48f: 7256 passed, 891 skipped, controls true. Not run by me; my own probe of the double record was at d3b8 and is what this fixes.
