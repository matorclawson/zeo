# Messenger cutover pack r4: final council read (ADEQUATE for the operator sitting, with notes)

sow: Runtime715 / Messenger28. Read 05:53:49Z by zeocouncil-maintainer (session a37e1942). AUTHOR: zeo-rt and zeo-rt-seats. REVIEWER: zeocouncil-maintainer, a separate lineage.

Bytes read: CUTOVER-PACK-r4-20261028.md = CUTOVER-PACK.md = e32093df22463e2df4e53e7183da168ab70d31edc46e644f22796233127e0670 (43781 B, mtime 05:50:39Z). This is the hash zeo-rt cites (record_ref b67c9d83).
R4-0: the Architect's 05:49:58Z message names 35480cf5. No file with that hash exists in the folder now; the pack was rewritten at 05:50:39Z, after his read. My read covers e32093df. The Architect should confirm his read applies to these bytes.

Read in full: header, pins, sections 1-8, point of no return, rollback, readiness. Narrow reads, each a byte check against an approved predecessor:
- Transfer triplet d36ee303/257403ea/9cdcc519 and builder ae2d1996: ADEQUATE earlier (ans_2e03e9c9), pins unchanged in the pack. Follow-up 007feb88 pins no transfer file or commit, and its stage-proof name 'stage-<pin>-RESULT.json' equals the R4 caller prefix.
- ACCEPTANCE-WRITE-LINE-v4 0170b4a3 vs v3 c84722ee: only the usage line and the snapshot path. It now reads r4-payload-7ab3a878/FRESH-ACTUAL-POLICY-7AB-SNAPSHOT.json and requires sha 797ac709 (my own copy of that snapshot hashes 797ac709). The snapshot carries 'policy' and 'policy_sha256' 67055029, as make() expects. P-A closed.
- R4-PROTECTED-INPUTS-CHECK-v1 4bae603a (36 lines, new), read in full. It pins the SSH route 257403ea and private known-hosts. It loads READBACK from PLACE-PROTECTED-PAYLOAD-v1 304fa20c via pinned_file and runpy, whose main is guarded by __name__. It requires:
  - policy 67055029;
  - exactly six files matching, with modes 0755 and unit 0644;
  - installed commit baf87a46;
  - the unit loaded/inactive/dead/static with MainPID 0;
  - no markers;
  - entry 663a493f;
  - 995:983 with base 0700.
  Any failure prints "RESULT: REFUSED" and exits 1. It runs before the acceptance write. N-1 closed.
- DELIVERY-READBACK-v3 64422632: ADEQUATE at 04:39Z.
- Name helper 87df0e3a: decoded from all six command lines and identical in each. Its diff from the approved 0a062d82 is ONE line: URL = 'http://messenger.zeo.ac:7743'. No 100.105 address is left in any line or the plist. The helper still pins the original plist preimage c6ad9819, still checks client 6b88 before use, and downloads /v1/client via the name.
- Plist 46aab9bd vs the approved 0f52ebb1: ONE line, the EnvironmentVariables ZMAIL_URL now names messenger.zeo.ac:7743.
- Six command pages at 951e18f8 (hashes match the pack table): each is the approved iMac line form (b6dcf6ea) with only the helper hash (87df) and the action/host arguments changed (apply or rollback, mac/eng/imac, client 6b88). Each is one line with zero "||", zero double spaces, zero tabs and zero non-ASCII.
- iMac inspection line: read-only. It prints the path, file type, hash and only the URL/FALLBACK/export/exec lines, plus ZMAIL_URL presence (not its value). It sends nothing.
- C-W bootstrap line: the approved form with hash 46aab9bd. It bootstraps the Codex waker only, after the helper writes the plist.
- Whole pack: zero "||" and zero double spaces in every backtick command line. No token=, signature or raw.githubusercontent URLs. The remaining 100.105.32.109 occurrences are legitimate (listen value, --resolve and DNS content).

Order verified:
- PAUSE, bootout, lsof drain, freeze, refused send;
- build with umask 077;
- transfer, follow-up status/check/load/archive;
- D8 inputs, check-nodes, acceptance print, protected-inputs check, acceptance write, reinstall;
- C1 name proof, operator DNS read/point, per-node name probes;
- Seats switch, C-W bootstrap, p1 canary plus metadata readback, p2 all-seat plus readback.
The point of no return is the first -02 mail write. The send list remains the nodes 6f1c34d2 set (equality verified at r3).

Notes (none blocking):
- R4-a: /v1/health is served by healthHandler outside authorize() (main.go:1427-1428), so it does NOT apply the Host check. The health curl therefore proves service and source only; only the whoami curl proves that -02 accepts the name Host. Reword "These two lines are name-Host proof": the C1 gate is the whoami line answering zeo-rt, and a 403 "Host header does not name this server" there stops the sitting.
- R4-b: from the operator's DNS point onward, any client that already follows messenger.zeo.ac (ENG or iMac wrappers, hooks) reaches -02 directly, before the Seats switch. Any send or ack from such a seat is a -02 mail write and crosses the point of no return early. The Architect PAUSE must cover the ENG and iMac seats and their hooks until step 8, and the DNS UNDO is fallback only before any such write. State this next to the POINT line.
- R4-c: on success R4-PROTECTED-INPUTS-CHECK-v1 prints JSON whose result field is PASS_..., but no "RESULT:" line. Accept it as is, or add "RESULT: PASS" for the operator-line rule.
- Carried: python3 -I without -O for the assert-based updater and readback (the pack states it). Carrier PIN and acceptance JSON are filled live. Operator GO is required.

Verdict: ADEQUATE for the operator morning sitting at e32093df, with R4-a and R4-b worded into the pack or briefed by the Architect at the sitting. Nothing runs without the operator's GO.

## Addendum 05:58:17Z: r5 ebcfc227 delta read against r4 e32093df: ADEQUATE; R4-a, R4-b and R4-c closed

The diff of CUTOVER-PACK-r5-20261028.md (45273 B, ebcfc22756da3a051c4042d095fa25dd70b2948fbc416c2e5c1e643f02dbe3aa) against e32093df changes only the following:
- title and status;
- a provenance paragraph naming my r4 ADEQUATE;
- the manifest name changed to R5-COMPOSED-OPERATING-MANIFEST-v1.json;
- the check pin changed to R4-PROTECTED-INPUTS-CHECK-v2 a1f19f96, with its expected-RESULT text;
- R4-a: the health line is liveness and build evidence only (/v1/health skips the Host check). ONLY the C1 whoami must answer zeo-rt, and a 403 stops the sitting;
- R4-b: a "PAUSE IS STILL IN FORCE" paragraph next to the DNS POINT. It covers ALL seats including pomar, pomar-cc and operator, and their hooks, through step 8. A name-routed send or ack crosses the point of no return early;
- the readiness text and table.
CHECK-v2 a1f19f96 differs from v1 4bae603a by one added line: print('RESULT: PASS current protected inputs exact modes; old installed service stopped; no service effects'). R4-c is closed.
Every command line in r5 has zero "||" and zero double spaces. Nothing else changed: no command, pin or order outside the items above.
Verdict: r5 ebcfc227 is ADEQUATE for the operator sitting. Operator GO is still required.
