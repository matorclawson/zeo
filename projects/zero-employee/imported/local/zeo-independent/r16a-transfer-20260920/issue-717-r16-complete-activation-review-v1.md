# Issue717 — R16 completed, C1/C2 verified; concrete standing-authority/activation review

Ruling: https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5750725022 .

R16/R16a complete: read-only Docker metadata identified a pipeline container; provider read showed DuckTyper pipeline38 running. The bounded idle observation found an empty inventory after30.548seconds. Export then rechecked idleness, ran nice19/ioniceidle where available, and recorded empty donor inventories before and after. No concurrent-export exception was needed. Pipeline38 is independently SUCCESS. No donor service/claim/policy/credential mutation.

Archive SHA256ac6bbdeba591542d7569f0de1b81ca47838a07f4c5754c1baf7424fbda5e2658 matches host and newguest before/afterload. Exactimage sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562 inspected before/after and is present in new wp-linux-org. No re-pin or workflow change. Retained build log calls195bad14 a manifest-list digest, whereas current Docker inspect exposes it as Id; the actual transfer equality is decisive. Registry publication was not established; local tag/build evidence only.

C1: qualified6f26535b binary help confirms --resting-exit. Source shows returned Serve error becomes BLOCKED JSON and successful exit, preventing KeepAlive.SuccessfulExit=false from looping on missing prerequisites. Introduced e7439f7c, not F14's retained-HELD exit; existing ownership cleanup is unchanged. No live Serve invoked for this check.

C2: all five installed bootstrap policies are in go-only-migration-20260911, with their exact hashes and no revocations; none is in server-runtime. Corrected the contrary root description. Future standing publisher belongs to server-runtime; new worker configuration remains org-runtime-worker-20260920. Prepared revocation block verifies exact policy files in their real root before acting, then checks revocation records and refusal, preventing wrong-root no-op success. No revocation performed.

Concrete next-step packet: standing-activation-review-v1/PROCEDURE.md and scripts. Authority block defaults to offline validation, which PASSED with the qualified binary. It derives publisher/lifecycle digests from runtime-written canonical bytes, with exactly30days between timestamps. Example offline dates are not a live grant; --install would bind fresh invocation timestamps in the intended controller root, then stop. Worker and controller activation blocks are separate and require actual preceding readbacks. Checksums, source scripts and validation results are embedded below. No live authority, launchd bootstrap, worker/controller activation or revocation has occurred.

R16 no longer blocks activation preparation. Remaining R11 authority/activation rows are now concrete for review; source/venue/configuration need no repeat review. PR132 exacthead58d06c7a still needs independent GitHub approval and first unattended Appattestation. Readback included. Five bootstraps deadline2026-10-03T00:00:00Z; standingrenewal atSOW02opening.718 retains separatevenue/static/native/Newsroom acceptance;719 afterSOW01shipment andSOW02underway.

## C1-C2.md

SHA256 `d08071cac81fb960fc4503f04f06336650793bba3972043e63c0507fd85f806e`; 2131 bytes.

````text
C1-C2.md:1: # C1 and C2 independent verification
C1-C2.md:2: 
C1-C2.md:3: C1: qualified binary SHA54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1 `ci worker serve --help` prints --resting-exit with “serve: report BLOCKED and exit normally so a service manager does not retry a missing prerequisite”. Help itself returns flag:help requested without calling Serve (qualified-worker-help.txt). Source6f26535b cmd/zeo/ci_worker.go:25,61-64 binds this flag. Introduced in e7439f7c (full hash in resting-exit-history.txt), already ancestral to qualifiedmain; not a new source change. It converts a returned Serve error into a BLOCKED JSON report/successful exit; it does not implement F14's retained HELD ownership. Existing admission cleanup still applies. KeepAlive.SuccessfulExit=false therefore does not restart a successful resting exit. Unknown options still fail as normal. No live Serve invoked by this check.
C1-C2.md:4: 
C1-C2.md:5: C2: bootstrap-root-inventory.json enumerates each of the five actual immutable policy files under /Users/rodbot/.local/share/zeo/go-only-migration-20260911, hashes them, verifies id, and observes no revocation. None exists under /Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime. The previous description locating earlier bootstraps at controller root was incorrect. Future standing publisher belongs in server-runtime; worker config is separately in org-runtime-worker-20260920. Revocation must target go-only-migration-20260911 and first require exact installed files/hashes, so a wrong-root no-op cannot masquerade as success. Governing deadline remains2026-10-03T00:00:00Z despite three later document timestamps. No revocation performed.
C1-C2.md:6: 
C1-C2.md:7: Registry reconnaissance: checked runtime workflow/docs plus retained governance-image-build-v2.log. Found local build/tag docker.io/library/zeo-corpus-governance:20260914-v1, not evidence of registry publication. Registry availability remains UNKNOWN. Retained build log explicitly calls195bad14 a manifest-list digest and b7e79123 the config digest; final docker inspect/load readback, not the terminology assumption, governs portable identity. No pin changed.
````

## bootstrap-root-inventory.json

SHA256 `434154d45ad9127c60bdaf81a866ea4a4fc7f5aaaa0468248534ac071de37a9e`; 2666 bytes.

````text
bootstrap-root-inventory.json:1: [
bootstrap-root-inventory.json:2:   {
bootstrap-root-inventory.json:3:     "root": "/Users/rodbot/.local/share/zeo/go-only-migration-20260911",
bootstrap-root-inventory.json:4:     "id": "ci-woodpecker-gate-bootstrap-20260919-v1",
bootstrap-root-inventory.json:5:     "policy_exists": true,
bootstrap-root-inventory.json:6:     "revocation_exists": false,
bootstrap-root-inventory.json:7:     "policy_sha256": "c017a2daab94562d793651796c56bb92311cda001e7377dc54334bd3d633a3f9",
bootstrap-root-inventory.json:8:     "expires_at": "2026-10-03T16:44:31Z"
bootstrap-root-inventory.json:9:   },
bootstrap-root-inventory.json:10:   {
bootstrap-root-inventory.json:11:     "root": "/Users/rodbot/.local/share/zeo/go-only-migration-20260911",
bootstrap-root-inventory.json:12:     "id": "ci-pr133-bootstrap-20260919-v1",
bootstrap-root-inventory.json:13:     "policy_exists": true,
bootstrap-root-inventory.json:14:     "revocation_exists": false,
bootstrap-root-inventory.json:15:     "policy_sha256": "77db0e4c4473b9f8bf71cd6653632f6445500419a76187eb4f01d37f1a53a111",
bootstrap-root-inventory.json:16:     "expires_at": "2026-10-03T20:04:02Z"
bootstrap-root-inventory.json:17:   },
bootstrap-root-inventory.json:18:   {
bootstrap-root-inventory.json:19:     "root": "/Users/rodbot/.local/share/zeo/go-only-migration-20260911",
bootstrap-root-inventory.json:20:     "id": "ci-worker-v2-bootstrap-20260919-v1",
bootstrap-root-inventory.json:21:     "policy_exists": true,
bootstrap-root-inventory.json:22:     "revocation_exists": false,
bootstrap-root-inventory.json:23:     "policy_sha256": "74325d9ba569cefeb6650efd68b5253bcd2e5f27d20cf7af0ec0b089f38287f0",
bootstrap-root-inventory.json:24:     "expires_at": "2026-10-03T20:26:35Z"
bootstrap-root-inventory.json:25:   },
bootstrap-root-inventory.json:26:   {
bootstrap-root-inventory.json:27:     "root": "/Users/rodbot/.local/share/zeo/go-only-migration-20260911",
bootstrap-root-inventory.json:28:     "id": "ci-worker-v2-migration-bootstrap-20260920-v1",
bootstrap-root-inventory.json:29:     "policy_exists": true,
bootstrap-root-inventory.json:30:     "revocation_exists": false,
bootstrap-root-inventory.json:31:     "policy_sha256": "19689585330e73a565b839061e6df77a6b7e765698aab35bdbc86bd4c6fc664c",
bootstrap-root-inventory.json:32:     "expires_at": "2026-10-03T00:00:00Z"
bootstrap-root-inventory.json:33:   },
bootstrap-root-inventory.json:34:   {
bootstrap-root-inventory.json:35:     "root": "/Users/rodbot/.local/share/zeo/go-only-migration-20260911",
bootstrap-root-inventory.json:36:     "id": "ci-fresh-venue-bootstrap-20260920-v1",
bootstrap-root-inventory.json:37:     "policy_exists": true,
bootstrap-root-inventory.json:38:     "revocation_exists": false,
bootstrap-root-inventory.json:39:     "policy_sha256": "971e047d0daf47dc730c15b70b10ab613d2237f02711ca357cf9ae7f6bcf4398",
bootstrap-root-inventory.json:40:     "expires_at": "2026-10-03T00:00:00Z"
bootstrap-root-inventory.json:41:   },
bootstrap-root-inventory.json:42:   {
bootstrap-root-inventory.json:43:     "root": "/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime",
bootstrap-root-inventory.json:44:     "id": "ci-woodpecker-gate-bootstrap-20260919-v1",
bootstrap-root-inventory.json:45:     "policy_exists": false,
bootstrap-root-inventory.json:46:     "revocation_exists": false
bootstrap-root-inventory.json:47:   },
bootstrap-root-inventory.json:48:   {
bootstrap-root-inventory.json:49:     "root": "/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime",
bootstrap-root-inventory.json:50:     "id": "ci-pr133-bootstrap-20260919-v1",
bootstrap-root-inventory.json:51:     "policy_exists": false,
bootstrap-root-inventory.json:52:     "revocation_exists": false
bootstrap-root-inventory.json:53:   },
bootstrap-root-inventory.json:54:   {
bootstrap-root-inventory.json:55:     "root": "/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime",
bootstrap-root-inventory.json:56:     "id": "ci-worker-v2-bootstrap-20260919-v1",
bootstrap-root-inventory.json:57:     "policy_exists": false,
bootstrap-root-inventory.json:58:     "revocation_exists": false
bootstrap-root-inventory.json:59:   },
bootstrap-root-inventory.json:60:   {
bootstrap-root-inventory.json:61:     "root": "/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime",
bootstrap-root-inventory.json:62:     "id": "ci-worker-v2-migration-bootstrap-20260920-v1",
bootstrap-root-inventory.json:63:     "policy_exists": false,
bootstrap-root-inventory.json:64:     "revocation_exists": false
bootstrap-root-inventory.json:65:   },
bootstrap-root-inventory.json:66:   {
bootstrap-root-inventory.json:67:     "root": "/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime",
bootstrap-root-inventory.json:68:     "id": "ci-fresh-venue-bootstrap-20260920-v1",
bootstrap-root-inventory.json:69:     "policy_exists": false,
bootstrap-root-inventory.json:70:     "revocation_exists": false
bootstrap-root-inventory.json:71:   }
bootstrap-root-inventory.json:72: ]
````

## donor-after.txt

SHA256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`; 0 bytes.

````text
````

## donor-before.txt

SHA256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`; 0 bytes.

````text
````

## ducktyper-pipelines-after.json

SHA256 `8e95b751ef2678f392187a475f1ca47220689724b992991296de9c3beba87605`; 8534 bytes.

````text
ducktyper-pipelines-after.json:1: [
ducktyper-pipelines-after.json:2:   {
ducktyper-pipelines-after.json:3:     "id": 393,
ducktyper-pipelines-after.json:4:     "number": 38,
ducktyper-pipelines-after.json:5:     "status": "success",
ducktyper-pipelines-after.json:6:     "event": "push",
ducktyper-pipelines-after.json:7:     "commit": "674dcc867ea58e07372f88d95ec86db40e6c7084",
ducktyper-pipelines-after.json:8:     "created": 1789917283,
ducktyper-pipelines-after.json:9:     "started": 1789917285,
ducktyper-pipelines-after.json:10:     "finished": 1789918090
ducktyper-pipelines-after.json:11:   },
ducktyper-pipelines-after.json:12:   {
ducktyper-pipelines-after.json:13:     "id": 387,
ducktyper-pipelines-after.json:14:     "number": 37,
ducktyper-pipelines-after.json:15:     "status": "success",
ducktyper-pipelines-after.json:16:     "event": "pull_request",
ducktyper-pipelines-after.json:17:     "commit": "eff4fa37ad5f8a225e513584f093b5931f28b0de",
ducktyper-pipelines-after.json:18:     "created": 1789916150,
ducktyper-pipelines-after.json:19:     "started": 1789916152,
ducktyper-pipelines-after.json:20:     "finished": 1789916980
ducktyper-pipelines-after.json:21:   },
ducktyper-pipelines-after.json:22:   {
ducktyper-pipelines-after.json:23:     "id": 379,
ducktyper-pipelines-after.json:24:     "number": 36,
ducktyper-pipelines-after.json:25:     "status": "success",
ducktyper-pipelines-after.json:26:     "event": "push",
ducktyper-pipelines-after.json:27:     "commit": "bb1900cb7242b66a6db17e0a3820efff3a112e32",
ducktyper-pipelines-after.json:28:     "created": 1789911874,
ducktyper-pipelines-after.json:29:     "started": 1789911876,
ducktyper-pipelines-after.json:30:     "finished": 1789912659
ducktyper-pipelines-after.json:31:   },
ducktyper-pipelines-after.json:32:   {
ducktyper-pipelines-after.json:33:     "id": 375,
ducktyper-pipelines-after.json:34:     "number": 35,
ducktyper-pipelines-after.json:35:     "status": "success",
ducktyper-pipelines-after.json:36:     "event": "pull_request",
ducktyper-pipelines-after.json:37:     "commit": "3a11375dec881935e54e162b78d07fa66cbbdb32",
ducktyper-pipelines-after.json:38:     "created": 1789909160,
ducktyper-pipelines-after.json:39:     "started": 1789909162,
ducktyper-pipelines-after.json:40:     "finished": 1789909990
ducktyper-pipelines-after.json:41:   },
ducktyper-pipelines-after.json:42:   {
ducktyper-pipelines-after.json:43:     "id": 362,
ducktyper-pipelines-after.json:44:     "number": 34,
ducktyper-pipelines-after.json:45:     "status": "success",
ducktyper-pipelines-after.json:46:     "event": "pull_request",
ducktyper-pipelines-after.json:47:     "commit": "a0184f524f18b4138e38c975f8ec6f0d960faec0",
ducktyper-pipelines-after.json:48:     "created": 1789906008,
ducktyper-pipelines-after.json:49:     "started": 1789906010,
ducktyper-pipelines-after.json:50:     "finished": 1789906791
ducktyper-pipelines-after.json:51:   },
ducktyper-pipelines-after.json:52:   {
ducktyper-pipelines-after.json:53:     "id": 352,
ducktyper-pipelines-after.json:54:     "number": 33,
ducktyper-pipelines-after.json:55:     "status": "success",
ducktyper-pipelines-after.json:56:     "event": "push",
ducktyper-pipelines-after.json:57:     "commit": "50c63403809d8fc6ad65ebd62d0788390cdbf6a8",
ducktyper-pipelines-after.json:58:     "created": 1789872465,
ducktyper-pipelines-after.json:59:     "started": 1789872467,
ducktyper-pipelines-after.json:60:     "finished": 1789873259
ducktyper-pipelines-after.json:61:   },
ducktyper-pipelines-after.json:62:   {
ducktyper-pipelines-after.json:63:     "id": 349,
ducktyper-pipelines-after.json:64:     "number": 32,
ducktyper-pipelines-after.json:65:     "status": "success",
ducktyper-pipelines-after.json:66:     "event": "manual",
ducktyper-pipelines-after.json:67:     "commit": "1bfb7a72f8f003e5daa728c1a939b6821ade6669",
ducktyper-pipelines-after.json:68:     "created": 1789871420,
ducktyper-pipelines-after.json:69:     "started": 1789871422,
ducktyper-pipelines-after.json:70:     "finished": 1789872256
ducktyper-pipelines-after.json:71:   },
ducktyper-pipelines-after.json:72:   {
ducktyper-pipelines-after.json:73:     "id": 346,
ducktyper-pipelines-after.json:74:     "number": 31,
ducktyper-pipelines-after.json:75:     "status": "success",
ducktyper-pipelines-after.json:76:     "event": "push",
ducktyper-pipelines-after.json:77:     "commit": "e08308c4a6f6096f1fc7d7ecd8c95d7edaa3dc9c",
ducktyper-pipelines-after.json:78:     "created": 1789868948,
ducktyper-pipelines-after.json:79:     "started": 1789868949,
ducktyper-pipelines-after.json:80:     "finished": 1789869750
ducktyper-pipelines-after.json:81:   },
ducktyper-pipelines-after.json:82:   {
ducktyper-pipelines-after.json:83:     "id": 339,
ducktyper-pipelines-after.json:84:     "number": 30,
ducktyper-pipelines-after.json:85:     "status": "success",
ducktyper-pipelines-after.json:86:     "event": "pull_request",
ducktyper-pipelines-after.json:87:     "commit": "b33dde2edf43d43fcb9ed5fd530006329803b68c",
ducktyper-pipelines-after.json:88:     "created": 1789867410,
ducktyper-pipelines-after.json:89:     "started": 1789867412,
ducktyper-pipelines-after.json:90:     "finished": 1789868205
ducktyper-pipelines-after.json:91:   },
ducktyper-pipelines-after.json:92:   {
ducktyper-pipelines-after.json:93:     "id": 332,
ducktyper-pipelines-after.json:94:     "number": 29,
ducktyper-pipelines-after.json:95:     "status": "success",
ducktyper-pipelines-after.json:96:     "event": "pull_request",
ducktyper-pipelines-after.json:97:     "commit": "3af8a3699c691f9e98d04c55557de841bd880867",
ducktyper-pipelines-after.json:98:     "created": 1789862471,
ducktyper-pipelines-after.json:99:     "started": 1789862473,
ducktyper-pipelines-after.json:100:     "finished": 1789863226
ducktyper-pipelines-after.json:101:   },
ducktyper-pipelines-after.json:102:   {
ducktyper-pipelines-after.json:103:     "id": 330,
ducktyper-pipelines-after.json:104:     "number": 28,
ducktyper-pipelines-after.json:105:     "status": "success",
ducktyper-pipelines-after.json:106:     "event": "pull_request",
ducktyper-pipelines-after.json:107:     "commit": "1bd2fb118f787feac79c200b4ab8e3c0a77aafae",
ducktyper-pipelines-after.json:108:     "created": 1789861545,
ducktyper-pipelines-after.json:109:     "started": 1789861568,
ducktyper-pipelines-after.json:110:     "finished": 1789862367
ducktyper-pipelines-after.json:111:   },
ducktyper-pipelines-after.json:112:   {
ducktyper-pipelines-after.json:113:     "id": 327,
ducktyper-pipelines-after.json:114:     "number": 27,
ducktyper-pipelines-after.json:115:     "status": "killed",
ducktyper-pipelines-after.json:116:     "event": "pull_request",
ducktyper-pipelines-after.json:117:     "commit": "d13a89b39888facaeeb60e433a55f7661ab35ecd",
ducktyper-pipelines-after.json:118:     "created": 1789860535,
ducktyper-pipelines-after.json:119:     "started": 1789860537,
ducktyper-pipelines-after.json:120:     "finished": 1789861567
ducktyper-pipelines-after.json:121:   },
ducktyper-pipelines-after.json:122:   {
ducktyper-pipelines-after.json:123:     "id": 318,
ducktyper-pipelines-after.json:124:     "number": 26,
ducktyper-pipelines-after.json:125:     "status": "success",
ducktyper-pipelines-after.json:126:     "event": "push",
ducktyper-pipelines-after.json:127:     "commit": "5156a01264d68ce45db8ed22bda99a070a1d228a",
ducktyper-pipelines-after.json:128:     "created": 1789856505,
ducktyper-pipelines-after.json:129:     "started": 1789856507,
ducktyper-pipelines-after.json:130:     "finished": 1789857305
ducktyper-pipelines-after.json:131:   },
ducktyper-pipelines-after.json:132:   {
ducktyper-pipelines-after.json:133:     "id": 314,
ducktyper-pipelines-after.json:134:     "number": 25,
ducktyper-pipelines-after.json:135:     "status": "success",
ducktyper-pipelines-after.json:136:     "event": "pull_request",
ducktyper-pipelines-after.json:137:     "commit": "69e659065076d8510464c9742e6587447472209b",
ducktyper-pipelines-after.json:138:     "created": 1789855488,
ducktyper-pipelines-after.json:139:     "started": 1789855490,
ducktyper-pipelines-after.json:140:     "finished": 1789856261
ducktyper-pipelines-after.json:141:   },
ducktyper-pipelines-after.json:142:   {
ducktyper-pipelines-after.json:143:     "id": 311,
ducktyper-pipelines-after.json:144:     "number": 24,
ducktyper-pipelines-after.json:145:     "status": "success",
ducktyper-pipelines-after.json:146:     "event": "pull_request",
ducktyper-pipelines-after.json:147:     "commit": "b69330f1497044dfa7683b6db3f6193cc69ad422",
ducktyper-pipelines-after.json:148:     "created": 1789851251,
ducktyper-pipelines-after.json:149:     "started": 1789851253,
ducktyper-pipelines-after.json:150:     "finished": 1789851999
ducktyper-pipelines-after.json:151:   },
ducktyper-pipelines-after.json:152:   {
ducktyper-pipelines-after.json:153:     "id": 307,
ducktyper-pipelines-after.json:154:     "number": 23,
ducktyper-pipelines-after.json:155:     "status": "success",
ducktyper-pipelines-after.json:156:     "event": "pull_request",
ducktyper-pipelines-after.json:157:     "commit": "9ced298e934598e90721dcc898571e0288bc867e",
ducktyper-pipelines-after.json:158:     "created": 1789849114,
ducktyper-pipelines-after.json:159:     "started": 1789849116,
ducktyper-pipelines-after.json:160:     "finished": 1789849877
ducktyper-pipelines-after.json:161:   },
ducktyper-pipelines-after.json:162:   {
ducktyper-pipelines-after.json:163:     "id": 302,
ducktyper-pipelines-after.json:164:     "number": 22,
ducktyper-pipelines-after.json:165:     "status": "success",
ducktyper-pipelines-after.json:166:     "event": "push",
ducktyper-pipelines-after.json:167:     "commit": "b73d6990e98fc74d74deb75dbc21847561887ecb",
ducktyper-pipelines-after.json:168:     "created": 1789843407,
ducktyper-pipelines-after.json:169:     "started": 1789843408,
ducktyper-pipelines-after.json:170:     "finished": 1789844216
ducktyper-pipelines-after.json:171:   },
ducktyper-pipelines-after.json:172:   {
ducktyper-pipelines-after.json:173:     "id": 300,
ducktyper-pipelines-after.json:174:     "number": 20,
ducktyper-pipelines-after.json:175:     "status": "success",
ducktyper-pipelines-after.json:176:     "event": "pull_request",
ducktyper-pipelines-after.json:177:     "commit": "45f2c9c78824d9a3d866c8deb1215836fe3a78da",
ducktyper-pipelines-after.json:178:     "created": 1789842485,
ducktyper-pipelines-after.json:179:     "started": 1789842486,
ducktyper-pipelines-after.json:180:     "finished": 1789843279
ducktyper-pipelines-after.json:181:   },
ducktyper-pipelines-after.json:182:   {
ducktyper-pipelines-after.json:183:     "id": 294,
ducktyper-pipelines-after.json:184:     "number": 19,
ducktyper-pipelines-after.json:185:     "status": "success",
ducktyper-pipelines-after.json:186:     "event": "push",
ducktyper-pipelines-after.json:187:     "commit": "d9a7fe5138ecd26430985ea2cb5deb81e4633866",
ducktyper-pipelines-after.json:188:     "created": 1789837156,
ducktyper-pipelines-after.json:189:     "started": 1789837158,
ducktyper-pipelines-after.json:190:     "finished": 1789837952
ducktyper-pipelines-after.json:191:   },
ducktyper-pipelines-after.json:192:   {
ducktyper-pipelines-after.json:193:     "id": 291,
ducktyper-pipelines-after.json:194:     "number": 18,
ducktyper-pipelines-after.json:195:     "status": "success",
ducktyper-pipelines-after.json:196:     "event": "pull_request",
ducktyper-pipelines-after.json:197:     "commit": "5753a390c54c9196f915d0fd464df5ceaaa0d017",
ducktyper-pipelines-after.json:198:     "created": 1789836304,
ducktyper-pipelines-after.json:199:     "started": 1789836306,
ducktyper-pipelines-after.json:200:     "finished": 1789837066
ducktyper-pipelines-after.json:201:   },
ducktyper-pipelines-after.json:202:   {
ducktyper-pipelines-after.json:203:     "id": 289,
ducktyper-pipelines-after.json:204:     "number": 17,
ducktyper-pipelines-after.json:205:     "status": "success",
ducktyper-pipelines-after.json:206:     "event": "push",
ducktyper-pipelines-after.json:207:     "commit": "b6799352bfd556911dce73e1de80e5de46dc64ec",
ducktyper-pipelines-after.json:208:     "created": 1789834728,
ducktyper-pipelines-after.json:209:     "started": 1789834730,
ducktyper-pipelines-after.json:210:     "finished": 1789835586
ducktyper-pipelines-after.json:211:   },
ducktyper-pipelines-after.json:212:   {
ducktyper-pipelines-after.json:213:     "id": 286,
ducktyper-pipelines-after.json:214:     "number": 16,
ducktyper-pipelines-after.json:215:     "status": "success",
ducktyper-pipelines-after.json:216:     "event": "pull_request",
ducktyper-pipelines-after.json:217:     "commit": "a3aa71b3b0959a9dca2d25c6b879f1b46cf81027",
ducktyper-pipelines-after.json:218:     "created": 1789833813,
ducktyper-pipelines-after.json:219:     "started": 1789833815,
ducktyper-pipelines-after.json:220:     "finished": 1789834613
ducktyper-pipelines-after.json:221:   },
ducktyper-pipelines-after.json:222:   {
ducktyper-pipelines-after.json:223:     "id": 284,
ducktyper-pipelines-after.json:224:     "number": 15,
ducktyper-pipelines-after.json:225:     "status": "success",
ducktyper-pipelines-after.json:226:     "event": "push",
ducktyper-pipelines-after.json:227:     "commit": "1ce867014938b875e00d1d22e9dea0e4400d5487",
ducktyper-pipelines-after.json:228:     "created": 1789830571,
ducktyper-pipelines-after.json:229:     "started": 1789830573,
ducktyper-pipelines-after.json:230:     "finished": 1789831362
ducktyper-pipelines-after.json:231:   },
ducktyper-pipelines-after.json:232:   {
ducktyper-pipelines-after.json:233:     "id": 281,
ducktyper-pipelines-after.json:234:     "number": 14,
ducktyper-pipelines-after.json:235:     "status": "success",
ducktyper-pipelines-after.json:236:     "event": "pull_request",
ducktyper-pipelines-after.json:237:     "commit": "a284355f34d9944c69e6bee33fe588a36672041e",
ducktyper-pipelines-after.json:238:     "created": 1789829509,
ducktyper-pipelines-after.json:239:     "started": 1789829511,
ducktyper-pipelines-after.json:240:     "finished": 1789830313
ducktyper-pipelines-after.json:241:   },
ducktyper-pipelines-after.json:242:   {
ducktyper-pipelines-after.json:243:     "id": 280,
ducktyper-pipelines-after.json:244:     "number": 13,
ducktyper-pipelines-after.json:245:     "status": "success",
ducktyper-pipelines-after.json:246:     "event": "push",
ducktyper-pipelines-after.json:247:     "commit": "448fff2595f045c87544dc7bbd584ae3db500d90",
ducktyper-pipelines-after.json:248:     "created": 1789825512,
ducktyper-pipelines-after.json:249:     "started": 1789825513,
ducktyper-pipelines-after.json:250:     "finished": 1789826341
ducktyper-pipelines-after.json:251:   },
ducktyper-pipelines-after.json:252:   {
ducktyper-pipelines-after.json:253:     "id": 278,
ducktyper-pipelines-after.json:254:     "number": 12,
ducktyper-pipelines-after.json:255:     "status": "success",
ducktyper-pipelines-after.json:256:     "event": "manual",
ducktyper-pipelines-after.json:257:     "commit": "15f18107343a6a4680ad74bc20304fde47a3099e",
ducktyper-pipelines-after.json:258:     "created": 1789824538,
ducktyper-pipelines-after.json:259:     "started": 1789824566,
ducktyper-pipelines-after.json:260:     "finished": 1789825363
ducktyper-pipelines-after.json:261:   },
ducktyper-pipelines-after.json:262:   {
ducktyper-pipelines-after.json:263:     "id": 274,
ducktyper-pipelines-after.json:264:     "number": 11,
ducktyper-pipelines-after.json:265:     "status": "success",
ducktyper-pipelines-after.json:266:     "event": "push",
ducktyper-pipelines-after.json:267:     "commit": "16c4e6aced9dfb14eb9af8baacf437a65c018e02",
ducktyper-pipelines-after.json:268:     "created": 1789823682,
ducktyper-pipelines-after.json:269:     "started": 1789823684,
ducktyper-pipelines-after.json:270:     "finished": 1789824565
ducktyper-pipelines-after.json:271:   },
ducktyper-pipelines-after.json:272:   {
ducktyper-pipelines-after.json:273:     "id": 270,
ducktyper-pipelines-after.json:274:     "number": 10,
ducktyper-pipelines-after.json:275:     "status": "success",
ducktyper-pipelines-after.json:276:     "event": "pull_request",
ducktyper-pipelines-after.json:277:     "commit": "d07e86f9629c9265309c70f0c317b21f4c42c7c9",
ducktyper-pipelines-after.json:278:     "created": 1789785776,
ducktyper-pipelines-after.json:279:     "started": 1789786604,
ducktyper-pipelines-after.json:280:     "finished": 1789787334
ducktyper-pipelines-after.json:281:   },
ducktyper-pipelines-after.json:282:   {
ducktyper-pipelines-after.json:283:     "id": 267,
ducktyper-pipelines-after.json:284:     "number": 9,
ducktyper-pipelines-after.json:285:     "status": "canceled",
ducktyper-pipelines-after.json:286:     "event": "manual",
ducktyper-pipelines-after.json:287:     "commit": "d07e86f9629c9265309c70f0c317b21f4c42c7c9",
ducktyper-pipelines-after.json:288:     "created": 1789785453,
ducktyper-pipelines-after.json:289:     "started": 0,
ducktyper-pipelines-after.json:290:     "finished": 1789785771
ducktyper-pipelines-after.json:291:   },
ducktyper-pipelines-after.json:292:   {
ducktyper-pipelines-after.json:293:     "id": 266,
ducktyper-pipelines-after.json:294:     "number": 8,
ducktyper-pipelines-after.json:295:     "status": "success",
ducktyper-pipelines-after.json:296:     "event": "manual",
ducktyper-pipelines-after.json:297:     "commit": "d07e86f9629c9265309c70f0c317b21f4c42c7c9",
ducktyper-pipelines-after.json:298:     "created": 1789784585,
ducktyper-pipelines-after.json:299:     "started": 1789785410,
ducktyper-pipelines-after.json:300:     "finished": 1789786603
ducktyper-pipelines-after.json:301:   },
ducktyper-pipelines-after.json:302:   {
ducktyper-pipelines-after.json:303:     "id": 265,
ducktyper-pipelines-after.json:304:     "number": 7,
ducktyper-pipelines-after.json:305:     "status": "success",
ducktyper-pipelines-after.json:306:     "event": "manual",
ducktyper-pipelines-after.json:307:     "commit": "d07e86f9629c9265309c70f0c317b21f4c42c7c9",
ducktyper-pipelines-after.json:308:     "created": 1789784558,
ducktyper-pipelines-after.json:309:     "started": 1789784609,
ducktyper-pipelines-after.json:310:     "finished": 1789785409
ducktyper-pipelines-after.json:311:   },
ducktyper-pipelines-after.json:312:   {
ducktyper-pipelines-after.json:313:     "id": 263,
ducktyper-pipelines-after.json:314:     "number": 6,
ducktyper-pipelines-after.json:315:     "status": "canceled",
ducktyper-pipelines-after.json:316:     "event": "manual",
ducktyper-pipelines-after.json:317:     "commit": "d07e86f9629c9265309c70f0c317b21f4c42c7c9",
ducktyper-pipelines-after.json:318:     "created": 1789783913,
ducktyper-pipelines-after.json:319:     "started": 0,
ducktyper-pipelines-after.json:320:     "finished": 1789784542
ducktyper-pipelines-after.json:321:   },
ducktyper-pipelines-after.json:322:   {
ducktyper-pipelines-after.json:323:     "id": 260,
ducktyper-pipelines-after.json:324:     "number": 5,
ducktyper-pipelines-after.json:325:     "status": "killed",
ducktyper-pipelines-after.json:326:     "event": "pull_request",
ducktyper-pipelines-after.json:327:     "commit": "d07e86f9629c9265309c70f0c317b21f4c42c7c9",
ducktyper-pipelines-after.json:328:     "created": 1789783827,
ducktyper-pipelines-after.json:329:     "started": 1789783829,
ducktyper-pipelines-after.json:330:     "finished": 1789784471
ducktyper-pipelines-after.json:331:   },
ducktyper-pipelines-after.json:332:   {
ducktyper-pipelines-after.json:333:     "id": 259,
ducktyper-pipelines-after.json:334:     "number": 4,
ducktyper-pipelines-after.json:335:     "status": "failure",
ducktyper-pipelines-after.json:336:     "event": "manual",
ducktyper-pipelines-after.json:337:     "commit": "c02f372a9182ba67f7edc64c0494429b94affe0a",
ducktyper-pipelines-after.json:338:     "created": 1789783235,
ducktyper-pipelines-after.json:339:     "started": 1789783484,
ducktyper-pipelines-after.json:340:     "finished": 1789783632
ducktyper-pipelines-after.json:341:   },
ducktyper-pipelines-after.json:342:   {
ducktyper-pipelines-after.json:343:     "id": 258,
ducktyper-pipelines-after.json:344:     "number": 3,
ducktyper-pipelines-after.json:345:     "status": "failure",
ducktyper-pipelines-after.json:346:     "event": "pull_request",
ducktyper-pipelines-after.json:347:     "commit": "c02f372a9182ba67f7edc64c0494429b94affe0a",
ducktyper-pipelines-after.json:348:     "created": 1789783233,
ducktyper-pipelines-after.json:349:     "started": 1789783234,
ducktyper-pipelines-after.json:350:     "finished": 1789783483
ducktyper-pipelines-after.json:351:   },
ducktyper-pipelines-after.json:352:   {
ducktyper-pipelines-after.json:353:     "id": 250,
ducktyper-pipelines-after.json:354:     "number": 2,
ducktyper-pipelines-after.json:355:     "status": "failure",
ducktyper-pipelines-after.json:356:     "event": "manual",
ducktyper-pipelines-after.json:357:     "commit": "4aa0c80642a9e94736f5d4622375aa9a33ceda72",
ducktyper-pipelines-after.json:358:     "created": 1789781281,
ducktyper-pipelines-after.json:359:     "started": 1789781291,
ducktyper-pipelines-after.json:360:     "finished": 1789782107
ducktyper-pipelines-after.json:361:   },
ducktyper-pipelines-after.json:362:   {
ducktyper-pipelines-after.json:363:     "id": 245,
ducktyper-pipelines-after.json:364:     "number": 1,
ducktyper-pipelines-after.json:365:     "status": "killed",
ducktyper-pipelines-after.json:366:     "event": "pull_request",
ducktyper-pipelines-after.json:367:     "commit": "4aa0c80642a9e94736f5d4622375aa9a33ceda72",
ducktyper-pipelines-after.json:368:     "created": 1789779741,
ducktyper-pipelines-after.json:369:     "started": 1789780584,
ducktyper-pipelines-after.json:370:     "finished": 1789780965
ducktyper-pipelines-after.json:371:   }
ducktyper-pipelines-after.json:372: ]
````

## ducktyper-pipelines-before.json

SHA256 `7aaddd7bbbec441bff196bc27beeb500d1230c5eea1e7e979f2606268c4d63bb`; 8525 bytes.

````text
ducktyper-pipelines-before.json:1: [
ducktyper-pipelines-before.json:2:   {
ducktyper-pipelines-before.json:3:     "id": 393,
ducktyper-pipelines-before.json:4:     "number": 38,
ducktyper-pipelines-before.json:5:     "status": "running",
ducktyper-pipelines-before.json:6:     "event": "push",
ducktyper-pipelines-before.json:7:     "commit": "674dcc867ea58e07372f88d95ec86db40e6c7084",
ducktyper-pipelines-before.json:8:     "created": 1789917283,
ducktyper-pipelines-before.json:9:     "started": 1789917285,
ducktyper-pipelines-before.json:10:     "finished": 0
ducktyper-pipelines-before.json:11:   },
ducktyper-pipelines-before.json:12:   {
ducktyper-pipelines-before.json:13:     "id": 387,
ducktyper-pipelines-before.json:14:     "number": 37,
ducktyper-pipelines-before.json:15:     "status": "success",
ducktyper-pipelines-before.json:16:     "event": "pull_request",
ducktyper-pipelines-before.json:17:     "commit": "eff4fa37ad5f8a225e513584f093b5931f28b0de",
ducktyper-pipelines-before.json:18:     "created": 1789916150,
ducktyper-pipelines-before.json:19:     "started": 1789916152,
ducktyper-pipelines-before.json:20:     "finished": 1789916980
ducktyper-pipelines-before.json:21:   },
ducktyper-pipelines-before.json:22:   {
ducktyper-pipelines-before.json:23:     "id": 379,
ducktyper-pipelines-before.json:24:     "number": 36,
ducktyper-pipelines-before.json:25:     "status": "success",
ducktyper-pipelines-before.json:26:     "event": "push",
ducktyper-pipelines-before.json:27:     "commit": "bb1900cb7242b66a6db17e0a3820efff3a112e32",
ducktyper-pipelines-before.json:28:     "created": 1789911874,
ducktyper-pipelines-before.json:29:     "started": 1789911876,
ducktyper-pipelines-before.json:30:     "finished": 1789912659
ducktyper-pipelines-before.json:31:   },
ducktyper-pipelines-before.json:32:   {
ducktyper-pipelines-before.json:33:     "id": 375,
ducktyper-pipelines-before.json:34:     "number": 35,
ducktyper-pipelines-before.json:35:     "status": "success",
ducktyper-pipelines-before.json:36:     "event": "pull_request",
ducktyper-pipelines-before.json:37:     "commit": "3a11375dec881935e54e162b78d07fa66cbbdb32",
ducktyper-pipelines-before.json:38:     "created": 1789909160,
ducktyper-pipelines-before.json:39:     "started": 1789909162,
ducktyper-pipelines-before.json:40:     "finished": 1789909990
ducktyper-pipelines-before.json:41:   },
ducktyper-pipelines-before.json:42:   {
ducktyper-pipelines-before.json:43:     "id": 362,
ducktyper-pipelines-before.json:44:     "number": 34,
ducktyper-pipelines-before.json:45:     "status": "success",
ducktyper-pipelines-before.json:46:     "event": "pull_request",
ducktyper-pipelines-before.json:47:     "commit": "a0184f524f18b4138e38c975f8ec6f0d960faec0",
ducktyper-pipelines-before.json:48:     "created": 1789906008,
ducktyper-pipelines-before.json:49:     "started": 1789906010,
ducktyper-pipelines-before.json:50:     "finished": 1789906791
ducktyper-pipelines-before.json:51:   },
ducktyper-pipelines-before.json:52:   {
ducktyper-pipelines-before.json:53:     "id": 352,
ducktyper-pipelines-before.json:54:     "number": 33,
ducktyper-pipelines-before.json:55:     "status": "success",
ducktyper-pipelines-before.json:56:     "event": "push",
ducktyper-pipelines-before.json:57:     "commit": "50c63403809d8fc6ad65ebd62d0788390cdbf6a8",
ducktyper-pipelines-before.json:58:     "created": 1789872465,
ducktyper-pipelines-before.json:59:     "started": 1789872467,
ducktyper-pipelines-before.json:60:     "finished": 1789873259
ducktyper-pipelines-before.json:61:   },
ducktyper-pipelines-before.json:62:   {
ducktyper-pipelines-before.json:63:     "id": 349,
ducktyper-pipelines-before.json:64:     "number": 32,
ducktyper-pipelines-before.json:65:     "status": "success",
ducktyper-pipelines-before.json:66:     "event": "manual",
ducktyper-pipelines-before.json:67:     "commit": "1bfb7a72f8f003e5daa728c1a939b6821ade6669",
ducktyper-pipelines-before.json:68:     "created": 1789871420,
ducktyper-pipelines-before.json:69:     "started": 1789871422,
ducktyper-pipelines-before.json:70:     "finished": 1789872256
ducktyper-pipelines-before.json:71:   },
ducktyper-pipelines-before.json:72:   {
ducktyper-pipelines-before.json:73:     "id": 346,
ducktyper-pipelines-before.json:74:     "number": 31,
ducktyper-pipelines-before.json:75:     "status": "success",
ducktyper-pipelines-before.json:76:     "event": "push",
ducktyper-pipelines-before.json:77:     "commit": "e08308c4a6f6096f1fc7d7ecd8c95d7edaa3dc9c",
ducktyper-pipelines-before.json:78:     "created": 1789868948,
ducktyper-pipelines-before.json:79:     "started": 1789868949,
ducktyper-pipelines-before.json:80:     "finished": 1789869750
ducktyper-pipelines-before.json:81:   },
ducktyper-pipelines-before.json:82:   {
ducktyper-pipelines-before.json:83:     "id": 339,
ducktyper-pipelines-before.json:84:     "number": 30,
ducktyper-pipelines-before.json:85:     "status": "success",
ducktyper-pipelines-before.json:86:     "event": "pull_request",
ducktyper-pipelines-before.json:87:     "commit": "b33dde2edf43d43fcb9ed5fd530006329803b68c",
ducktyper-pipelines-before.json:88:     "created": 1789867410,
ducktyper-pipelines-before.json:89:     "started": 1789867412,
ducktyper-pipelines-before.json:90:     "finished": 1789868205
ducktyper-pipelines-before.json:91:   },
ducktyper-pipelines-before.json:92:   {
ducktyper-pipelines-before.json:93:     "id": 332,
ducktyper-pipelines-before.json:94:     "number": 29,
ducktyper-pipelines-before.json:95:     "status": "success",
ducktyper-pipelines-before.json:96:     "event": "pull_request",
ducktyper-pipelines-before.json:97:     "commit": "3af8a3699c691f9e98d04c55557de841bd880867",
ducktyper-pipelines-before.json:98:     "created": 1789862471,
ducktyper-pipelines-before.json:99:     "started": 1789862473,
ducktyper-pipelines-before.json:100:     "finished": 1789863226
ducktyper-pipelines-before.json:101:   },
ducktyper-pipelines-before.json:102:   {
ducktyper-pipelines-before.json:103:     "id": 330,
ducktyper-pipelines-before.json:104:     "number": 28,
ducktyper-pipelines-before.json:105:     "status": "success",
ducktyper-pipelines-before.json:106:     "event": "pull_request",
ducktyper-pipelines-before.json:107:     "commit": "1bd2fb118f787feac79c200b4ab8e3c0a77aafae",
ducktyper-pipelines-before.json:108:     "created": 1789861545,
ducktyper-pipelines-before.json:109:     "started": 1789861568,
ducktyper-pipelines-before.json:110:     "finished": 1789862367
ducktyper-pipelines-before.json:111:   },
ducktyper-pipelines-before.json:112:   {
ducktyper-pipelines-before.json:113:     "id": 327,
ducktyper-pipelines-before.json:114:     "number": 27,
ducktyper-pipelines-before.json:115:     "status": "killed",
ducktyper-pipelines-before.json:116:     "event": "pull_request",
ducktyper-pipelines-before.json:117:     "commit": "d13a89b39888facaeeb60e433a55f7661ab35ecd",
ducktyper-pipelines-before.json:118:     "created": 1789860535,
ducktyper-pipelines-before.json:119:     "started": 1789860537,
ducktyper-pipelines-before.json:120:     "finished": 1789861567
ducktyper-pipelines-before.json:121:   },
ducktyper-pipelines-before.json:122:   {
ducktyper-pipelines-before.json:123:     "id": 318,
ducktyper-pipelines-before.json:124:     "number": 26,
ducktyper-pipelines-before.json:125:     "status": "success",
ducktyper-pipelines-before.json:126:     "event": "push",
ducktyper-pipelines-before.json:127:     "commit": "5156a01264d68ce45db8ed22bda99a070a1d228a",
ducktyper-pipelines-before.json:128:     "created": 1789856505,
ducktyper-pipelines-before.json:129:     "started": 1789856507,
ducktyper-pipelines-before.json:130:     "finished": 1789857305
ducktyper-pipelines-before.json:131:   },
ducktyper-pipelines-before.json:132:   {
ducktyper-pipelines-before.json:133:     "id": 314,
ducktyper-pipelines-before.json:134:     "number": 25,
ducktyper-pipelines-before.json:135:     "status": "success",
ducktyper-pipelines-before.json:136:     "event": "pull_request",
ducktyper-pipelines-before.json:137:     "commit": "69e659065076d8510464c9742e6587447472209b",
ducktyper-pipelines-before.json:138:     "created": 1789855488,
ducktyper-pipelines-before.json:139:     "started": 1789855490,
ducktyper-pipelines-before.json:140:     "finished": 1789856261
ducktyper-pipelines-before.json:141:   },
ducktyper-pipelines-before.json:142:   {
ducktyper-pipelines-before.json:143:     "id": 311,
ducktyper-pipelines-before.json:144:     "number": 24,
ducktyper-pipelines-before.json:145:     "status": "success",
ducktyper-pipelines-before.json:146:     "event": "pull_request",
ducktyper-pipelines-before.json:147:     "commit": "b69330f1497044dfa7683b6db3f6193cc69ad422",
ducktyper-pipelines-before.json:148:     "created": 1789851251,
ducktyper-pipelines-before.json:149:     "started": 1789851253,
ducktyper-pipelines-before.json:150:     "finished": 1789851999
ducktyper-pipelines-before.json:151:   },
ducktyper-pipelines-before.json:152:   {
ducktyper-pipelines-before.json:153:     "id": 307,
ducktyper-pipelines-before.json:154:     "number": 23,
ducktyper-pipelines-before.json:155:     "status": "success",
ducktyper-pipelines-before.json:156:     "event": "pull_request",
ducktyper-pipelines-before.json:157:     "commit": "9ced298e934598e90721dcc898571e0288bc867e",
ducktyper-pipelines-before.json:158:     "created": 1789849114,
ducktyper-pipelines-before.json:159:     "started": 1789849116,
ducktyper-pipelines-before.json:160:     "finished": 1789849877
ducktyper-pipelines-before.json:161:   },
ducktyper-pipelines-before.json:162:   {
ducktyper-pipelines-before.json:163:     "id": 302,
ducktyper-pipelines-before.json:164:     "number": 22,
ducktyper-pipelines-before.json:165:     "status": "success",
ducktyper-pipelines-before.json:166:     "event": "push",
ducktyper-pipelines-before.json:167:     "commit": "b73d6990e98fc74d74deb75dbc21847561887ecb",
ducktyper-pipelines-before.json:168:     "created": 1789843407,
ducktyper-pipelines-before.json:169:     "started": 1789843408,
ducktyper-pipelines-before.json:170:     "finished": 1789844216
ducktyper-pipelines-before.json:171:   },
ducktyper-pipelines-before.json:172:   {
ducktyper-pipelines-before.json:173:     "id": 300,
ducktyper-pipelines-before.json:174:     "number": 20,
ducktyper-pipelines-before.json:175:     "status": "success",
ducktyper-pipelines-before.json:176:     "event": "pull_request",
ducktyper-pipelines-before.json:177:     "commit": "45f2c9c78824d9a3d866c8deb1215836fe3a78da",
ducktyper-pipelines-before.json:178:     "created": 1789842485,
ducktyper-pipelines-before.json:179:     "started": 1789842486,
ducktyper-pipelines-before.json:180:     "finished": 1789843279
ducktyper-pipelines-before.json:181:   },
ducktyper-pipelines-before.json:182:   {
ducktyper-pipelines-before.json:183:     "id": 294,
ducktyper-pipelines-before.json:184:     "number": 19,
ducktyper-pipelines-before.json:185:     "status": "success",
ducktyper-pipelines-before.json:186:     "event": "push",
ducktyper-pipelines-before.json:187:     "commit": "d9a7fe5138ecd26430985ea2cb5deb81e4633866",
ducktyper-pipelines-before.json:188:     "created": 1789837156,
ducktyper-pipelines-before.json:189:     "started": 1789837158,
ducktyper-pipelines-before.json:190:     "finished": 1789837952
ducktyper-pipelines-before.json:191:   },
ducktyper-pipelines-before.json:192:   {
ducktyper-pipelines-before.json:193:     "id": 291,
ducktyper-pipelines-before.json:194:     "number": 18,
ducktyper-pipelines-before.json:195:     "status": "success",
ducktyper-pipelines-before.json:196:     "event": "pull_request",
ducktyper-pipelines-before.json:197:     "commit": "5753a390c54c9196f915d0fd464df5ceaaa0d017",
ducktyper-pipelines-before.json:198:     "created": 1789836304,
ducktyper-pipelines-before.json:199:     "started": 1789836306,
ducktyper-pipelines-before.json:200:     "finished": 1789837066
ducktyper-pipelines-before.json:201:   },
ducktyper-pipelines-before.json:202:   {
ducktyper-pipelines-before.json:203:     "id": 289,
ducktyper-pipelines-before.json:204:     "number": 17,
ducktyper-pipelines-before.json:205:     "status": "success",
ducktyper-pipelines-before.json:206:     "event": "push",
ducktyper-pipelines-before.json:207:     "commit": "b6799352bfd556911dce73e1de80e5de46dc64ec",
ducktyper-pipelines-before.json:208:     "created": 1789834728,
ducktyper-pipelines-before.json:209:     "started": 1789834730,
ducktyper-pipelines-before.json:210:     "finished": 1789835586
ducktyper-pipelines-before.json:211:   },
ducktyper-pipelines-before.json:212:   {
ducktyper-pipelines-before.json:213:     "id": 286,
ducktyper-pipelines-before.json:214:     "number": 16,
ducktyper-pipelines-before.json:215:     "status": "success",
ducktyper-pipelines-before.json:216:     "event": "pull_request",
ducktyper-pipelines-before.json:217:     "commit": "a3aa71b3b0959a9dca2d25c6b879f1b46cf81027",
ducktyper-pipelines-before.json:218:     "created": 1789833813,
ducktyper-pipelines-before.json:219:     "started": 1789833815,
ducktyper-pipelines-before.json:220:     "finished": 1789834613
ducktyper-pipelines-before.json:221:   },
ducktyper-pipelines-before.json:222:   {
ducktyper-pipelines-before.json:223:     "id": 284,
ducktyper-pipelines-before.json:224:     "number": 15,
ducktyper-pipelines-before.json:225:     "status": "success",
ducktyper-pipelines-before.json:226:     "event": "push",
ducktyper-pipelines-before.json:227:     "commit": "1ce867014938b875e00d1d22e9dea0e4400d5487",
ducktyper-pipelines-before.json:228:     "created": 1789830571,
ducktyper-pipelines-before.json:229:     "started": 1789830573,
ducktyper-pipelines-before.json:230:     "finished": 1789831362
ducktyper-pipelines-before.json:231:   },
ducktyper-pipelines-before.json:232:   {
ducktyper-pipelines-before.json:233:     "id": 281,
ducktyper-pipelines-before.json:234:     "number": 14,
ducktyper-pipelines-before.json:235:     "status": "success",
ducktyper-pipelines-before.json:236:     "event": "pull_request",
ducktyper-pipelines-before.json:237:     "commit": "a284355f34d9944c69e6bee33fe588a36672041e",
ducktyper-pipelines-before.json:238:     "created": 1789829509,
ducktyper-pipelines-before.json:239:     "started": 1789829511,
ducktyper-pipelines-before.json:240:     "finished": 1789830313
ducktyper-pipelines-before.json:241:   },
ducktyper-pipelines-before.json:242:   {
ducktyper-pipelines-before.json:243:     "id": 280,
ducktyper-pipelines-before.json:244:     "number": 13,
ducktyper-pipelines-before.json:245:     "status": "success",
ducktyper-pipelines-before.json:246:     "event": "push",
ducktyper-pipelines-before.json:247:     "commit": "448fff2595f045c87544dc7bbd584ae3db500d90",
ducktyper-pipelines-before.json:248:     "created": 1789825512,
ducktyper-pipelines-before.json:249:     "started": 1789825513,
ducktyper-pipelines-before.json:250:     "finished": 1789826341
ducktyper-pipelines-before.json:251:   },
ducktyper-pipelines-before.json:252:   {
ducktyper-pipelines-before.json:253:     "id": 278,
ducktyper-pipelines-before.json:254:     "number": 12,
ducktyper-pipelines-before.json:255:     "status": "success",
ducktyper-pipelines-before.json:256:     "event": "manual",
ducktyper-pipelines-before.json:257:     "commit": "15f18107343a6a4680ad74bc20304fde47a3099e",
ducktyper-pipelines-before.json:258:     "created": 1789824538,
ducktyper-pipelines-before.json:259:     "started": 1789824566,
ducktyper-pipelines-before.json:260:     "finished": 1789825363
ducktyper-pipelines-before.json:261:   },
ducktyper-pipelines-before.json:262:   {
ducktyper-pipelines-before.json:263:     "id": 274,
ducktyper-pipelines-before.json:264:     "number": 11,
ducktyper-pipelines-before.json:265:     "status": "success",
ducktyper-pipelines-before.json:266:     "event": "push",
ducktyper-pipelines-before.json:267:     "commit": "16c4e6aced9dfb14eb9af8baacf437a65c018e02",
ducktyper-pipelines-before.json:268:     "created": 1789823682,
ducktyper-pipelines-before.json:269:     "started": 1789823684,
ducktyper-pipelines-before.json:270:     "finished": 1789824565
ducktyper-pipelines-before.json:271:   },
ducktyper-pipelines-before.json:272:   {
ducktyper-pipelines-before.json:273:     "id": 270,
ducktyper-pipelines-before.json:274:     "number": 10,
ducktyper-pipelines-before.json:275:     "status": "success",
ducktyper-pipelines-before.json:276:     "event": "pull_request",
ducktyper-pipelines-before.json:277:     "commit": "d07e86f9629c9265309c70f0c317b21f4c42c7c9",
ducktyper-pipelines-before.json:278:     "created": 1789785776,
ducktyper-pipelines-before.json:279:     "started": 1789786604,
ducktyper-pipelines-before.json:280:     "finished": 1789787334
ducktyper-pipelines-before.json:281:   },
ducktyper-pipelines-before.json:282:   {
ducktyper-pipelines-before.json:283:     "id": 267,
ducktyper-pipelines-before.json:284:     "number": 9,
ducktyper-pipelines-before.json:285:     "status": "canceled",
ducktyper-pipelines-before.json:286:     "event": "manual",
ducktyper-pipelines-before.json:287:     "commit": "d07e86f9629c9265309c70f0c317b21f4c42c7c9",
ducktyper-pipelines-before.json:288:     "created": 1789785453,
ducktyper-pipelines-before.json:289:     "started": 0,
ducktyper-pipelines-before.json:290:     "finished": 1789785771
ducktyper-pipelines-before.json:291:   },
ducktyper-pipelines-before.json:292:   {
ducktyper-pipelines-before.json:293:     "id": 266,
ducktyper-pipelines-before.json:294:     "number": 8,
ducktyper-pipelines-before.json:295:     "status": "success",
ducktyper-pipelines-before.json:296:     "event": "manual",
ducktyper-pipelines-before.json:297:     "commit": "d07e86f9629c9265309c70f0c317b21f4c42c7c9",
ducktyper-pipelines-before.json:298:     "created": 1789784585,
ducktyper-pipelines-before.json:299:     "started": 1789785410,
ducktyper-pipelines-before.json:300:     "finished": 1789786603
ducktyper-pipelines-before.json:301:   },
ducktyper-pipelines-before.json:302:   {
ducktyper-pipelines-before.json:303:     "id": 265,
ducktyper-pipelines-before.json:304:     "number": 7,
ducktyper-pipelines-before.json:305:     "status": "success",
ducktyper-pipelines-before.json:306:     "event": "manual",
ducktyper-pipelines-before.json:307:     "commit": "d07e86f9629c9265309c70f0c317b21f4c42c7c9",
ducktyper-pipelines-before.json:308:     "created": 1789784558,
ducktyper-pipelines-before.json:309:     "started": 1789784609,
ducktyper-pipelines-before.json:310:     "finished": 1789785409
ducktyper-pipelines-before.json:311:   },
ducktyper-pipelines-before.json:312:   {
ducktyper-pipelines-before.json:313:     "id": 263,
ducktyper-pipelines-before.json:314:     "number": 6,
ducktyper-pipelines-before.json:315:     "status": "canceled",
ducktyper-pipelines-before.json:316:     "event": "manual",
ducktyper-pipelines-before.json:317:     "commit": "d07e86f9629c9265309c70f0c317b21f4c42c7c9",
ducktyper-pipelines-before.json:318:     "created": 1789783913,
ducktyper-pipelines-before.json:319:     "started": 0,
ducktyper-pipelines-before.json:320:     "finished": 1789784542
ducktyper-pipelines-before.json:321:   },
ducktyper-pipelines-before.json:322:   {
ducktyper-pipelines-before.json:323:     "id": 260,
ducktyper-pipelines-before.json:324:     "number": 5,
ducktyper-pipelines-before.json:325:     "status": "killed",
ducktyper-pipelines-before.json:326:     "event": "pull_request",
ducktyper-pipelines-before.json:327:     "commit": "d07e86f9629c9265309c70f0c317b21f4c42c7c9",
ducktyper-pipelines-before.json:328:     "created": 1789783827,
ducktyper-pipelines-before.json:329:     "started": 1789783829,
ducktyper-pipelines-before.json:330:     "finished": 1789784471
ducktyper-pipelines-before.json:331:   },
ducktyper-pipelines-before.json:332:   {
ducktyper-pipelines-before.json:333:     "id": 259,
ducktyper-pipelines-before.json:334:     "number": 4,
ducktyper-pipelines-before.json:335:     "status": "failure",
ducktyper-pipelines-before.json:336:     "event": "manual",
ducktyper-pipelines-before.json:337:     "commit": "c02f372a9182ba67f7edc64c0494429b94affe0a",
ducktyper-pipelines-before.json:338:     "created": 1789783235,
ducktyper-pipelines-before.json:339:     "started": 1789783484,
ducktyper-pipelines-before.json:340:     "finished": 1789783632
ducktyper-pipelines-before.json:341:   },
ducktyper-pipelines-before.json:342:   {
ducktyper-pipelines-before.json:343:     "id": 258,
ducktyper-pipelines-before.json:344:     "number": 3,
ducktyper-pipelines-before.json:345:     "status": "failure",
ducktyper-pipelines-before.json:346:     "event": "pull_request",
ducktyper-pipelines-before.json:347:     "commit": "c02f372a9182ba67f7edc64c0494429b94affe0a",
ducktyper-pipelines-before.json:348:     "created": 1789783233,
ducktyper-pipelines-before.json:349:     "started": 1789783234,
ducktyper-pipelines-before.json:350:     "finished": 1789783483
ducktyper-pipelines-before.json:351:   },
ducktyper-pipelines-before.json:352:   {
ducktyper-pipelines-before.json:353:     "id": 250,
ducktyper-pipelines-before.json:354:     "number": 2,
ducktyper-pipelines-before.json:355:     "status": "failure",
ducktyper-pipelines-before.json:356:     "event": "manual",
ducktyper-pipelines-before.json:357:     "commit": "4aa0c80642a9e94736f5d4622375aa9a33ceda72",
ducktyper-pipelines-before.json:358:     "created": 1789781281,
ducktyper-pipelines-before.json:359:     "started": 1789781291,
ducktyper-pipelines-before.json:360:     "finished": 1789782107
ducktyper-pipelines-before.json:361:   },
ducktyper-pipelines-before.json:362:   {
ducktyper-pipelines-before.json:363:     "id": 245,
ducktyper-pipelines-before.json:364:     "number": 1,
ducktyper-pipelines-before.json:365:     "status": "killed",
ducktyper-pipelines-before.json:366:     "event": "pull_request",
ducktyper-pipelines-before.json:367:     "commit": "4aa0c80642a9e94736f5d4622375aa9a33ceda72",
ducktyper-pipelines-before.json:368:     "created": 1789779741,
ducktyper-pipelines-before.json:369:     "started": 1789780584,
ducktyper-pipelines-before.json:370:     "finished": 1789780965
ducktyper-pipelines-before.json:371:   }
ducktyper-pipelines-before.json:372: ]
````

## idle-observation.jsonl

SHA256 `d337b2a6e00173eaba92b9b2d8c413ac3872326ce51739a2aa86fdb640e64cdf`; 292 bytes.

````text
idle-observation.jsonl:1: {"at": "2026-09-20T15:27:54.994252+00:00", "elapsed_seconds": 0.2816986250691116, "exit": 0, "containers": ["070275dfea95 ee5e17c893b6 wp_01M2ZP4HVFAZAHB9T95F1QSP94 Up 7 minutes"]}
idle-observation.jsonl:2: {"at": "2026-09-20T15:28:25.261053+00:00", "elapsed_seconds": 30.548446333035827, "exit": 0, "containers": []}
````

## image-after.json

SHA256 `5854aa4c1e805deddd8bcb2228cadbaa03a6969bbc7cce115fc75a863e2076be`; 3949 bytes.

````text
image-after.json:1: [
image-after.json:2:     {
image-after.json:3:         "Id": "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562",
image-after.json:4:         "RepoTags": [],
image-after.json:5:         "RepoDigests": [],
image-after.json:6:         "Comment": "buildkit.dockerfile.v0",
image-after.json:7:         "Created": "2026-09-14T15:12:13.143088081+01:00",
image-after.json:8:         "Config": {
image-after.json:9:             "User": "0:0",
image-after.json:10:             "Env": [
image-after.json:11:                 "PATH=/go/bin:/usr/local/go/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
image-after.json:12:                 "GOLANG_VERSION=1.27.0",
image-after.json:13:                 "GOTOOLCHAIN=local",
image-after.json:14:                 "GOPATH=/go",
image-after.json:15:                 "HOME=/opt/zeo-home",
image-after.json:16:                 "GOCACHE=/opt/zeo-home/cache",
image-after.json:17:                 "GOMODCACHE=/opt/zeo-home/mod",
image-after.json:18:                 "ZEO=/opt/zeo-tools/zeo",
image-after.json:19:                 "ZEO_RUNTIME_SOURCE=/opt/zeo-runtime"
image-after.json:20:             ],
image-after.json:21:             "Cmd": [
image-after.json:22:                 "bash"
image-after.json:23:             ],
image-after.json:24:             "WorkingDir": "/woodpecker/src"
image-after.json:25:         },
image-after.json:26:         "Architecture": "arm64",
image-after.json:27:         "Os": "linux",
image-after.json:28:         "Size": 770484828,
image-after.json:29:         "RootFS": {
image-after.json:30:             "Type": "layers",
image-after.json:31:             "Layers": [
image-after.json:32:                 "sha256:ded5352e1593266510db9635d858232746801f4579439d3b7f9ae8da2b2bcd25",
image-after.json:33:                 "sha256:9d897f560191c6878a8f8478cf0712796beaa6960f1d5fd63765c64d877496f7",
image-after.json:34:                 "sha256:8b3ebe83732d60708c6694818d8456597ccb651bb94af1a7a5201b27e1b8d6a0",
image-after.json:35:                 "sha256:57f82a12028428c3d52b7fb556433ddba62d809c24b18e3b8dfb322ea2d23d2d",
image-after.json:36:                 "sha256:0ae06d04d543a33390ec8f5f261bf3c84d22472593e3e31097f97479a1ac9549",
image-after.json:37:                 "sha256:1c71a8800a8d4b8a6d9b052ba08800e138ea7193a0a510fa3e22b8be0e9d0679",
image-after.json:38:                 "sha256:5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef",
image-after.json:39:                 "sha256:d814ee1a967f8b93c78f967a8914df99a01ecfc817b533dcecd42c0f9e40e149",
image-after.json:40:                 "sha256:9ba264661f7b533bb8e0245eb01d9ed9ff59dfe4c9194027963c1ec9525e246f",
image-after.json:41:                 "sha256:4e07d95255143a462da2babb4d76dca11f4718ae630ef71198fb24111eb454bb",
image-after.json:42:                 "sha256:2210f8ef650b84bef67169251caedc5fab9aaa252c3b988faac39f00719b4597",
image-after.json:43:                 "sha256:ed46a4b35349e51d9a4ada3b1a089094af397672773e6f9cc0cf4b16d0008107",
image-after.json:44:                 "sha256:dd4933518d4c165a3b7f602f0019edeeff2ba7f3e09ba9f46810cfd04b5e3b0e",
image-after.json:45:                 "sha256:bbaa325cb5a979ad10460b07ee32500ea19e72b1c1884ed70ed3389bdba10178",
image-after.json:46:                 "sha256:8242d7339ea9f8acfcb7675d03166ca82bd328bbddb1dbae85a431f7a39dea3a",
image-after.json:47:                 "sha256:8da890b67eeb2ccaa628a0c8cb05ca6608cda12aa56306593367698516143a5b",
image-after.json:48:                 "sha256:200b194b675f18eaf20370ac56c3dc7ff4d493941b516df64d5bdc159d2a9639",
image-after.json:49:                 "sha256:5c60b88654788468a0526b6b08f90c34f3924c07b98d518a4846c5cbb7f09f9f",
image-after.json:50:                 "sha256:c7d1ab822b61ac1eb8235ea7898687016e15b63a9f1de3619aea261e45b47f17",
image-after.json:51:                 "sha256:300dd7069ae6072cc33d10b0c49e2ffb2cb569c487975e934ff5eb0897b5907d",
image-after.json:52:                 "sha256:5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef",
image-after.json:53:                 "sha256:1d23c90f2893f2b95b76c5522437ed23a7d6c8aa5f00b75678e653866089f6c6",
image-after.json:54:                 "sha256:e846b52e4ed2226f65687713b8d1fdfdd489bd291c000fcb03f4785ca9ec5147",
image-after.json:55:                 "sha256:14c8b88a1cb4d96a35324fa4dd3d6b84135ea96dbfba92006015e3225ee2d437",
image-after.json:56:                 "sha256:293dc2b115514e243582d5726dec1e52f933404094a9e19c8b2638ef996692d3",
image-after.json:57:                 "sha256:5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef",
image-after.json:58:                 "sha256:f70b263e08781fba9f91b0c7ec8bfe3a6d6b5715a14547c7d6b76c1dda34a723",
image-after.json:59:                 "sha256:5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef"
image-after.json:60:             ]
image-after.json:61:         },
image-after.json:62:         "Metadata": {
image-after.json:63:             "LastTagTime": "2026-09-20T15:29:21.516129092Z"
image-after.json:64:         },
image-after.json:65:         "Descriptor": {
image-after.json:66:             "mediaType": "application/vnd.oci.image.index.v1+json",
image-after.json:67:             "digest": "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562",
image-after.json:68:             "size": 856
image-after.json:69:         }
image-after.json:70:     }
image-after.json:71: ]
````

## image-archive.sha256

SHA256 `4a0b9e701b68c69a3368808782bf49af2d1230400de1476c6510e8c72a6ce30f`; 150 bytes.

````text
image-archive.sha256:1: ac6bbdeba591542d7569f0de1b81ca47838a07f4c5754c1baf7424fbda5e2658  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/runtime-image.tar
````

## image-before.json

SHA256 `91021afef3c614eeae22494087ab477e1f4377a84dbd465a12b25dd4ea8f8b63`; 4356 bytes.

````text
image-before.json:1: [
image-before.json:2:     {
image-before.json:3:         "Id": "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562",
image-before.json:4:         "RepoTags": [
image-before.json:5:             "zeo-corpus-governance:20260914-v1"
image-before.json:6:         ],
image-before.json:7:         "RepoDigests": [
image-before.json:8:             "zeo-corpus-governance@sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562"
image-before.json:9:         ],
image-before.json:10:         "Comment": "buildkit.dockerfile.v0",
image-before.json:11:         "Created": "2026-09-14T15:12:13.143088081+01:00",
image-before.json:12:         "Config": {
image-before.json:13:             "User": "0:0",
image-before.json:14:             "Env": [
image-before.json:15:                 "PATH=/go/bin:/usr/local/go/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
image-before.json:16:                 "GOLANG_VERSION=1.27.0",
image-before.json:17:                 "GOTOOLCHAIN=local",
image-before.json:18:                 "GOPATH=/go",
image-before.json:19:                 "HOME=/opt/zeo-home",
image-before.json:20:                 "GOCACHE=/opt/zeo-home/cache",
image-before.json:21:                 "GOMODCACHE=/opt/zeo-home/mod",
image-before.json:22:                 "ZEO=/opt/zeo-tools/zeo",
image-before.json:23:                 "ZEO_RUNTIME_SOURCE=/opt/zeo-runtime"
image-before.json:24:             ],
image-before.json:25:             "Cmd": [
image-before.json:26:                 "bash"
image-before.json:27:             ],
image-before.json:28:             "WorkingDir": "/woodpecker/src"
image-before.json:29:         },
image-before.json:30:         "Architecture": "arm64",
image-before.json:31:         "Os": "linux",
image-before.json:32:         "Size": 770484828,
image-before.json:33:         "RootFS": {
image-before.json:34:             "Type": "layers",
image-before.json:35:             "Layers": [
image-before.json:36:                 "sha256:ded5352e1593266510db9635d858232746801f4579439d3b7f9ae8da2b2bcd25",
image-before.json:37:                 "sha256:9d897f560191c6878a8f8478cf0712796beaa6960f1d5fd63765c64d877496f7",
image-before.json:38:                 "sha256:8b3ebe83732d60708c6694818d8456597ccb651bb94af1a7a5201b27e1b8d6a0",
image-before.json:39:                 "sha256:57f82a12028428c3d52b7fb556433ddba62d809c24b18e3b8dfb322ea2d23d2d",
image-before.json:40:                 "sha256:0ae06d04d543a33390ec8f5f261bf3c84d22472593e3e31097f97479a1ac9549",
image-before.json:41:                 "sha256:1c71a8800a8d4b8a6d9b052ba08800e138ea7193a0a510fa3e22b8be0e9d0679",
image-before.json:42:                 "sha256:5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef",
image-before.json:43:                 "sha256:d814ee1a967f8b93c78f967a8914df99a01ecfc817b533dcecd42c0f9e40e149",
image-before.json:44:                 "sha256:9ba264661f7b533bb8e0245eb01d9ed9ff59dfe4c9194027963c1ec9525e246f",
image-before.json:45:                 "sha256:4e07d95255143a462da2babb4d76dca11f4718ae630ef71198fb24111eb454bb",
image-before.json:46:                 "sha256:2210f8ef650b84bef67169251caedc5fab9aaa252c3b988faac39f00719b4597",
image-before.json:47:                 "sha256:ed46a4b35349e51d9a4ada3b1a089094af397672773e6f9cc0cf4b16d0008107",
image-before.json:48:                 "sha256:dd4933518d4c165a3b7f602f0019edeeff2ba7f3e09ba9f46810cfd04b5e3b0e",
image-before.json:49:                 "sha256:bbaa325cb5a979ad10460b07ee32500ea19e72b1c1884ed70ed3389bdba10178",
image-before.json:50:                 "sha256:8242d7339ea9f8acfcb7675d03166ca82bd328bbddb1dbae85a431f7a39dea3a",
image-before.json:51:                 "sha256:8da890b67eeb2ccaa628a0c8cb05ca6608cda12aa56306593367698516143a5b",
image-before.json:52:                 "sha256:200b194b675f18eaf20370ac56c3dc7ff4d493941b516df64d5bdc159d2a9639",
image-before.json:53:                 "sha256:5c60b88654788468a0526b6b08f90c34f3924c07b98d518a4846c5cbb7f09f9f",
image-before.json:54:                 "sha256:c7d1ab822b61ac1eb8235ea7898687016e15b63a9f1de3619aea261e45b47f17",
image-before.json:55:                 "sha256:300dd7069ae6072cc33d10b0c49e2ffb2cb569c487975e934ff5eb0897b5907d",
image-before.json:56:                 "sha256:5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef",
image-before.json:57:                 "sha256:1d23c90f2893f2b95b76c5522437ed23a7d6c8aa5f00b75678e653866089f6c6",
image-before.json:58:                 "sha256:e846b52e4ed2226f65687713b8d1fdfdd489bd291c000fcb03f4785ca9ec5147",
image-before.json:59:                 "sha256:14c8b88a1cb4d96a35324fa4dd3d6b84135ea96dbfba92006015e3225ee2d437",
image-before.json:60:                 "sha256:293dc2b115514e243582d5726dec1e52f933404094a9e19c8b2638ef996692d3",
image-before.json:61:                 "sha256:5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef",
image-before.json:62:                 "sha256:f70b263e08781fba9f91b0c7ec8bfe3a6d6b5715a14547c7d6b76c1dda34a723",
image-before.json:63:                 "sha256:5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef"
image-before.json:64:             ]
image-before.json:65:         },
image-before.json:66:         "Metadata": {
image-before.json:67:             "LastTagTime": "2026-09-14T14:12:17.409263067Z"
image-before.json:68:         },
image-before.json:69:         "Descriptor": {
image-before.json:70:             "mediaType": "application/vnd.oci.image.index.v1+json",
image-before.json:71:             "digest": "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562",
image-before.json:72:             "size": 856
image-before.json:73:         },
image-before.json:74:         "Identity": {
image-before.json:75:             "Build": [
image-before.json:76:                 {
image-before.json:77:                     "Ref": "13n5cekvhgss432xrwjkrddk2",
image-before.json:78:                     "CreatedAt": "2026-09-14T15:12:18.421499928+01:00"
image-before.json:79:                 }
image-before.json:80:             ]
image-before.json:81:         }
image-before.json:82:     }
image-before.json:83: ]
````

## image-guest-after.sha256

SHA256 `46134564ade22c5ad9691643eb69f90da51ecf21d3d9b9b06c7ee1f79e89490c`; 123 bytes.

````text
image-guest-after.sha256:1: ac6bbdeba591542d7569f0de1b81ca47838a07f4c5754c1baf7424fbda5e2658  /home/rodbot.guest/org-worker-20260920/runtime-image.tar
````

## image-guest-before.sha256

SHA256 `46134564ade22c5ad9691643eb69f90da51ecf21d3d9b9b06c7ee1f79e89490c`; 123 bytes.

````text
image-guest-before.sha256:1: ac6bbdeba591542d7569f0de1b81ca47838a07f4c5754c1baf7424fbda5e2658  /home/rodbot.guest/org-worker-20260920/runtime-image.tar
````

## image-load.txt

SHA256 `ef5263d4a02e0a4116d867031fcc46ed7b80bb6a0ca5806968859a6ae0dfcebc`; 89 bytes.

````text
image-load.txt:1: Loaded image ID: sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562
````

## observe-idle.py

SHA256 `45f7f0917d126d2a85f33b8c8733a89233a8bf74458a1faea346e4314b6ba699`; 984 bytes.

````text
observe-idle.py:1: import os,subprocess,time,json,datetime
observe-idle.py:2: from pathlib import Path
observe-idle.py:3: p=Path(__file__).resolve().parent
observe-idle.py:4: env=os.environ.copy();env['COLIMA_HOME']='/Volumes/ZeoCI20260914/runtime-ci/colima'
observe-idle.py:5: cmd=['/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima','ssh','--profile','wp-linux-canary','--','docker','ps','--format','{{.ID}} {{.Image}} {{.Names}} {{.Status}}']
observe-idle.py:6: start=time.monotonic()
observe-idle.py:7: with (p/'idle-observation.jsonl').open('x') as f:
observe-idle.py:8:  while True:
observe-idle.py:9:   r=subprocess.run(cmd,env=env,capture_output=True,text=True,timeout=20)
observe-idle.py:10:   row={'at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'elapsed_seconds':time.monotonic()-start,'exit':r.returncode,'containers':r.stdout.splitlines()}
observe-idle.py:11:   f.write(json.dumps(row)+'\n');f.flush()
observe-idle.py:12:   if r.returncode:raise SystemExit('Read failed; no retry')
observe-idle.py:13:   if not row['containers']:
observe-idle.py:14:    print('IDLE_OBSERVED',json.dumps(row),flush=True);break
observe-idle.py:15:   if time.monotonic()-start>=1800:
observe-idle.py:16:    print('BOUNDED_WAIT_EXPIRED',flush=True);break
observe-idle.py:17:   time.sleep(30)
````

## pipeline-after.py

SHA256 `b7042e378a6917fbb0a238165c420a52158c829de27ec044d3ff30bd3e33719b`; 1785 bytes.

````text
pipeline-after.py:1: #!/usr/bin/env python3
pipeline-after.py:2: """Operator-run, read-only provider observation. Never prints credentials."""
pipeline-after.py:3: import json, os, stat, sys, urllib.request, urllib.error
pipeline-after.py:4: from pathlib import Path
pipeline-after.py:5: from datetime import datetime, timezone
pipeline-after.py:6: base='https://mac-mini.tail29b7b0.ts.net:8443'
pipeline-after.py:7: credential=Path('/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token')
pipeline-after.py:8: 
pipeline-after.py:9: fd=os.open(credential,os.O_RDONLY|os.O_NOFOLLOW)
pipeline-after.py:10: try:
pipeline-after.py:11:  s=os.fstat(fd)
pipeline-after.py:12:  if not stat.S_ISREG(s.st_mode) or s.st_uid!=os.geteuid() or s.st_mode&0o077 or s.st_size>16384: raise SystemExit('REFUSED: token-file custody/size mismatch')
pipeline-after.py:13:  token=os.read(fd,16385).decode().strip()
pipeline-after.py:14: finally: os.close(fd)
pipeline-after.py:15: if not token or '\n' in token or '\r' in token: raise SystemExit('REFUSED: token encoding')
pipeline-after.py:16: class NoRedirect(urllib.request.HTTPRedirectHandler):
pipeline-after.py:17:  def redirect_request(self,*a,**k): return None
pipeline-after.py:18: opener=urllib.request.build_opener(NoRedirect)
pipeline-after.py:19: def get(path):
pipeline-after.py:20:  req=urllib.request.Request(base+path,headers={'Authorization':'Bearer '+token},method='GET')
pipeline-after.py:21:  try:
pipeline-after.py:22:   with opener.open(req,timeout=15) as res:
pipeline-after.py:23:    data=res.read(1048577)
pipeline-after.py:24:  except urllib.error.HTTPError as e: raise SystemExit('REFUSED: provider HTTP '+str(e.code))
pipeline-after.py:25:  except Exception: raise SystemExit('REFUSED: provider request failed; no retry')
pipeline-after.py:26:  if len(data)>1048576: raise SystemExit('REFUSED: response exceeds bound')
pipeline-after.py:27:  return json.loads(data)
pipeline-after.py:28: 
pipeline-after.py:29: p=Path('/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920')
pipeline-after.py:30: 
pipeline-after.py:31: rows=get('/api/repos/21/pipelines?per_page=10&page=1')
pipeline-after.py:32: assert isinstance(rows,list)
pipeline-after.py:33: public=[{k:r.get(k) for k in ('id','number','status','event','commit','created','started','finished')} for r in rows]
pipeline-after.py:34: (p/'ducktyper-pipelines-after.json').write_text(json.dumps(public,indent=2)+'\n')
pipeline-after.py:35: print(json.dumps(public[:2]))
````

## pipeline-before.py

SHA256 `864699b37bfee7fa91980071d7c444a06aeff82dea3346f28aedf6ba750c9098`; 1782 bytes.

````text
pipeline-before.py:1: #!/usr/bin/env python3
pipeline-before.py:2: """Operator-run, read-only provider observation. Never prints credentials."""
pipeline-before.py:3: import json, os, stat, sys, urllib.request, urllib.error
pipeline-before.py:4: from pathlib import Path
pipeline-before.py:5: from datetime import datetime, timezone
pipeline-before.py:6: base='https://mac-mini.tail29b7b0.ts.net:8443'
pipeline-before.py:7: credential=Path('/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token')
pipeline-before.py:8: 
pipeline-before.py:9: fd=os.open(credential,os.O_RDONLY|os.O_NOFOLLOW)
pipeline-before.py:10: try:
pipeline-before.py:11:  s=os.fstat(fd)
pipeline-before.py:12:  if not stat.S_ISREG(s.st_mode) or s.st_uid!=os.geteuid() or s.st_mode&0o077 or s.st_size>16384: raise SystemExit('REFUSED: token-file custody/size mismatch')
pipeline-before.py:13:  token=os.read(fd,16385).decode().strip()
pipeline-before.py:14: finally: os.close(fd)
pipeline-before.py:15: if not token or '\n' in token or '\r' in token: raise SystemExit('REFUSED: token encoding')
pipeline-before.py:16: class NoRedirect(urllib.request.HTTPRedirectHandler):
pipeline-before.py:17:  def redirect_request(self,*a,**k): return None
pipeline-before.py:18: opener=urllib.request.build_opener(NoRedirect)
pipeline-before.py:19: def get(path):
pipeline-before.py:20:  req=urllib.request.Request(base+path,headers={'Authorization':'Bearer '+token},method='GET')
pipeline-before.py:21:  try:
pipeline-before.py:22:   with opener.open(req,timeout=15) as res:
pipeline-before.py:23:    data=res.read(1048577)
pipeline-before.py:24:  except urllib.error.HTTPError as e: raise SystemExit('REFUSED: provider HTTP '+str(e.code))
pipeline-before.py:25:  except Exception: raise SystemExit('REFUSED: provider request failed; no retry')
pipeline-before.py:26:  if len(data)>1048576: raise SystemExit('REFUSED: response exceeds bound')
pipeline-before.py:27:  return json.loads(data)
pipeline-before.py:28: 
pipeline-before.py:29: p=Path('/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920')
pipeline-before.py:30: 
pipeline-before.py:31: rows=get('/api/repos/21/pipelines?per_page=10&page=1')
pipeline-before.py:32: assert isinstance(rows,list)
pipeline-before.py:33: public=[{k:r.get(k) for k in ('id','number','status','event','commit','created','started','finished')} for r in rows]
pipeline-before.py:34: (p/'ducktyper-pipelines-before.json').write_text(json.dumps(public,indent=2)+'\n')
pipeline-before.py:35: print(json.dumps(public))
````

## pr132-readback.json

SHA256 `de834845e40edecdec2671187fc0b1b1d19603e760cc1a6b9599fc41d706ff67`; 131 bytes.

````text
pr132-readback.json:1: {"headRefOid":"58d06c7aed009c90b3fdf3458827a10d5e42e2a1","reviewDecision":"REVIEW_REQUIRED","state":"OPEN","statusCheckRollup":[]}
````

## provider-read.py

SHA256 `4dce3f9a0a5600e3c713dcc7b5b2df89f39bb545ed463445fcfb350eff199020`; 1726 bytes.

````text
provider-read.py:1: #!/usr/bin/env python3
provider-read.py:2: """Operator-run, read-only provider observation. Never prints credentials."""
provider-read.py:3: import json, os, stat, sys, urllib.request, urllib.error
provider-read.py:4: from pathlib import Path
provider-read.py:5: from datetime import datetime, timezone
provider-read.py:6: base='https://mac-mini.tail29b7b0.ts.net:8443'
provider-read.py:7: credential=Path('/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token')
provider-read.py:8: 
provider-read.py:9: fd=os.open(credential,os.O_RDONLY|os.O_NOFOLLOW)
provider-read.py:10: try:
provider-read.py:11:  s=os.fstat(fd)
provider-read.py:12:  if not stat.S_ISREG(s.st_mode) or s.st_uid!=os.geteuid() or s.st_mode&0o077 or s.st_size>16384: raise SystemExit('REFUSED: token-file custody/size mismatch')
provider-read.py:13:  token=os.read(fd,16385).decode().strip()
provider-read.py:14: finally: os.close(fd)
provider-read.py:15: if not token or '\n' in token or '\r' in token: raise SystemExit('REFUSED: token encoding')
provider-read.py:16: class NoRedirect(urllib.request.HTTPRedirectHandler):
provider-read.py:17:  def redirect_request(self,*a,**k): return None
provider-read.py:18: opener=urllib.request.build_opener(NoRedirect)
provider-read.py:19: def get(path):
provider-read.py:20:  req=urllib.request.Request(base+path,headers={'Authorization':'Bearer '+token},method='GET')
provider-read.py:21:  try:
provider-read.py:22:   with opener.open(req,timeout=15) as res:
provider-read.py:23:    data=res.read(1048577)
provider-read.py:24:  except urllib.error.HTTPError as e: raise SystemExit('REFUSED: provider HTTP '+str(e.code))
provider-read.py:25:  except Exception: raise SystemExit('REFUSED: provider request failed; no retry')
provider-read.py:26:  if len(data)>1048576: raise SystemExit('REFUSED: response exceeds bound')
provider-read.py:27:  return json.loads(data)
provider-read.py:28: 
provider-read.py:29: p=Path('/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920')
provider-read.py:30: repos=get('/api/repos?per_page=100&page=1')
provider-read.py:31: assert isinstance(repos,list) and len(repos)<100
provider-read.py:32: rows=[{k:r.get(k) for k in ('id','full_name')} for r in repos]
provider-read.py:33: (p/'provider-repositories.json').write_text(json.dumps(rows,indent=2)+'\n')
provider-read.py:34: print(json.dumps(rows))
````

## provider-repositories.json

SHA256 `4a0d62de892eae80a56c5ebf60bee3e5c5943fc7c0fae430a7d2fb6a41ed9756`; 1478 bytes.

````text
provider-repositories.json:1: [
provider-repositories.json:2:   {
provider-repositories.json:3:     "id": 15,
provider-repositories.json:4:     "full_name": "ducktyper-ai/quackresearch"
provider-repositories.json:5:   },
provider-repositories.json:6:   {
provider-repositories.json:7:     "id": 16,
provider-repositories.json:8:     "full_name": "profrodai/sovereign-agent"
provider-repositories.json:9:   },
provider-repositories.json:10:   {
provider-repositories.json:11:     "id": 18,
provider-repositories.json:12:     "full_name": "profrodai/sovereign-agent-live-demo"
provider-repositories.json:13:   },
provider-repositories.json:14:   {
provider-repositories.json:15:     "id": 17,
provider-repositories.json:16:     "full_name": "profrodai/sovereign-agent-resources"
provider-repositories.json:17:   },
provider-repositories.json:18:   {
provider-repositories.json:19:     "id": 11,
provider-repositories.json:20:     "full_name": "profrodai/zeo"
provider-repositories.json:21:   },
provider-repositories.json:22:   {
provider-repositories.json:23:     "id": 8,
provider-repositories.json:24:     "full_name": "profrodai/zeocore"
provider-repositories.json:25:   },
provider-repositories.json:26:   {
provider-repositories.json:27:     "id": 9,
provider-repositories.json:28:     "full_name": "profrodai/zeocore-examples"
provider-repositories.json:29:   },
provider-repositories.json:30:   {
provider-repositories.json:31:     "id": 10,
provider-repositories.json:32:     "full_name": "profrodai/zeocreator"
provider-repositories.json:33:   },
provider-repositories.json:34:   {
provider-repositories.json:35:     "id": 1,
provider-repositories.json:36:     "full_name": "profrodai/zeotool"
provider-repositories.json:37:   },
provider-repositories.json:38:   {
provider-repositories.json:39:     "id": 21,
provider-repositories.json:40:     "full_name": "rodriveracom/ducktyper"
provider-repositories.json:41:   },
provider-repositories.json:42:   {
provider-repositories.json:43:     "id": 22,
provider-repositories.json:44:     "full_name": "rodriveracom/ducktyper-assets"
provider-repositories.json:45:   },
provider-repositories.json:46:   {
provider-repositories.json:47:     "id": 6,
provider-repositories.json:48:     "full_name": "rodriveracom/org-ducktyper-ai"
provider-repositories.json:49:   },
provider-repositories.json:50:   {
provider-repositories.json:51:     "id": 4,
provider-repositories.json:52:     "full_name": "rodriveracom/org-profrodai"
provider-repositories.json:53:   },
provider-repositories.json:54:   {
provider-repositories.json:55:     "id": 5,
provider-repositories.json:56:     "full_name": "rodriveracom/org-rasahq"
provider-repositories.json:57:   },
provider-repositories.json:58:   {
provider-repositories.json:59:     "id": 3,
provider-repositories.json:60:     "full_name": "rodriveracom/org-zeroemployeeorg"
provider-repositories.json:61:   },
provider-repositories.json:62:   {
provider-repositories.json:63:     "id": 7,
provider-repositories.json:64:     "full_name": "rodriveracom/profrod-site"
provider-repositories.json:65:   },
provider-repositories.json:66:   {
provider-repositories.json:67:     "id": 19,
provider-repositories.json:68:     "full_name": "rodriveracom/zeo-app"
provider-repositories.json:69:   },
provider-repositories.json:70:   {
provider-repositories.json:71:     "id": 20,
provider-repositories.json:72:     "full_name": "rodriveracom/zeoapp"
provider-repositories.json:73:   },
provider-repositories.json:74:   {
provider-repositories.json:75:     "id": 12,
provider-repositories.json:76:     "full_name": "rodriveracom/zeoconnect"
provider-repositories.json:77:   },
provider-repositories.json:78:   {
provider-repositories.json:79:     "id": 13,
provider-repositories.json:80:     "full_name": "rodriveracom/zeonewsroom"
provider-repositories.json:81:   },
provider-repositories.json:82:   {
provider-repositories.json:83:     "id": 2,
provider-repositories.json:84:     "full_name": "rodriveracom/zero-employee"
provider-repositories.json:85:   },
provider-repositories.json:86:   {
provider-repositories.json:87:     "id": 14,
provider-repositories.json:88:     "full_name": "zeroemployeeorg/ffmpeg-zeo"
provider-repositories.json:89:   }
provider-repositories.json:90: ]
````

## qualified-worker-help.txt

SHA256 `b32bf898e186be86a7b529f1d7852383ee062d2ead1814652dd803cc1f43f97b`; 518 bytes.

````text
qualified-worker-help.txt:1: Usage of ci worker:
qualified-worker-help.txt:2:   -file string
qualified-worker-help.txt:3:     	private worker policy for installation
qualified-worker-help.txt:4:   -migrate-labels
qualified-worker-help.txt:5:     	transition: atomically migrate the pinned guest labels and authenticate while paused
qualified-worker-help.txt:6:   -next string
qualified-worker-help.txt:7:     	transition: already-installed incoming worker policy ID
qualified-worker-help.txt:8:   -plan string
qualified-worker-help.txt:9:     	installed worker policy ID
qualified-worker-help.txt:10:   -resting-exit
qualified-worker-help.txt:11:     	serve: report BLOCKED and exit normally so a service manager does not retry a missing prerequisite
qualified-worker-help.txt:12:   -runtime-root string
qualified-worker-help.txt:13:     	private host runtime root
qualified-worker-help.txt:14: zeo: flag: help requested
qualified-worker-help.txt:15: 
qualified-worker-help.txt:16: exit=1
````

## resting-exit-history.txt

SHA256 `08a69c5e2cdaaaf245f8e6dc51bf19fa31a22e3e958c57f59a71441de75fd72b`; 115 bytes.

````text
resting-exit-history.txt:1: e7439f7c0905d89a8f2ed1d7df66df5ce0ba599a Gate worker restart admission on durable ownership and live prerequisites
````

## retained-image-build.log

SHA256 `d08426df6ccd0887e38165e27068176226f84a89fd1296154f8e92defb75ee8e`; 4138 bytes.

````text
retained-image-build.log:1: #0 building with "default" instance using docker driver
retained-image-build.log:2: 
retained-image-build.log:3: #1 [internal] load remote build context
retained-image-build.log:4: #1 DONE 0.1s
retained-image-build.log:5: 
retained-image-build.log:6: #2 copy /context /
retained-image-build.log:7: #2 DONE 0.0s
retained-image-build.log:8: 
retained-image-build.log:9: #3 [internal] load metadata for docker.io/library/zeo-corpus-base:43960c68cf2d
retained-image-build.log:10: #3 DONE 0.0s
retained-image-build.log:11: 
retained-image-build.log:12: #4 [1/6] FROM docker.io/library/zeo-corpus-base:43960c68cf2d@sha256:43960c68cf2debed5216951b435e0cace53d02b9a6bb6b57d70ce0f68bfac535
retained-image-build.log:13: #4 resolve docker.io/library/zeo-corpus-base:43960c68cf2d@sha256:43960c68cf2debed5216951b435e0cace53d02b9a6bb6b57d70ce0f68bfac535 done
retained-image-build.log:14: #4 DONE 0.1s
retained-image-build.log:15: 
retained-image-build.log:16: #5 [2/6] COPY source.bundle /tmp/governance-source.bundle
retained-image-build.log:17: #5 DONE 0.2s
retained-image-build.log:18: 
retained-image-build.log:19: #6 [3/6] RUN echo '062f365d1d0ec0bfba7e970df071610e6c019a1a43a65acebb6065212e485435  /tmp/governance-source.bundle' | sha256sum -c - && git clone --quiet /tmp/governance-source.bundle /opt/governance-source && test "$(git -C /opt/governance-source rev-parse HEAD)" = 52acd7e8a1c6b7d5bf8e39e039c57b3c796fe9df && chown -R 65534:65534 /opt/governance-source && rm /tmp/governance-source.bundle
retained-image-build.log:20: #6 0.045 /tmp/governance-source.bundle: OK
retained-image-build.log:21: #6 0.275 Note: switching to '52acd7e8a1c6b7d5bf8e39e039c57b3c796fe9df'.
retained-image-build.log:22: #6 0.275 
retained-image-build.log:23: #6 0.275 You are in 'detached HEAD' state. You can look around, make experimental
retained-image-build.log:24: #6 0.275 changes and commit them, and you can discard any commits you make in this
retained-image-build.log:25: #6 0.275 state without impacting any branches by switching back to a branch.
retained-image-build.log:26: #6 0.275 
retained-image-build.log:27: #6 0.275 If you want to create a new branch to retain commits you create, you may
retained-image-build.log:28: #6 0.275 do so (now or later) by using -c with the switch command. Example:
retained-image-build.log:29: #6 0.275 
retained-image-build.log:30: #6 0.275   git switch -c <new-branch-name>
retained-image-build.log:31: #6 0.275 
retained-image-build.log:32: #6 0.275 Or undo this operation with:
retained-image-build.log:33: #6 0.275 
retained-image-build.log:34: #6 0.275   git switch -
retained-image-build.log:35: #6 0.275 
retained-image-build.log:36: #6 0.275 Turn off this advice by setting config variable advice.detachedHead to false
retained-image-build.log:37: #6 0.275 
retained-image-build.log:38: #6 DONE 0.5s
retained-image-build.log:39: 
retained-image-build.log:40: #7 [4/6] WORKDIR /opt/governance-source
retained-image-build.log:41: #7 DONE 0.0s
retained-image-build.log:42: 
retained-image-build.log:43: #8 [5/6] RUN go test -race ./internal/orggovernance && go build -trimpath -buildvcs=true -o /opt/zeo-tools/zeo-org-governance ./cmd/zeo-org-governance && go version -m /opt/zeo-tools/zeo-org-governance && sha256sum /opt/zeo-tools/zeo-org-governance > /opt/zeo-tools/governance.sha256 && cat /opt/zeo-tools/governance.sha256 && test -z "$(git status --porcelain)"
retained-image-build.log:44: #8 3.721 ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.368s
retained-image-build.log:45: #8 11.80 /opt/zeo-tools/zeo-org-governance: go1.27.0
retained-image-build.log:46: #8 11.80 	path	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance
retained-image-build.log:47: #8 11.80 	mod	github.com/zeroemployeeorg/zero-employee	v0.0.0-20260914125703-52acd7e8a1c6	
retained-image-build.log:48: #8 11.80 	dep	github.com/google/uuid	v1.6.0	h1:NIvaJDMOsjHA8n1jAhLSgzrAzy1Hgr+hNrb57e+94F0=
retained-image-build.log:49: #8 11.80 	dep	github.com/pelletier/go-toml/v2	v2.2.3	h1:YmeHyLY8mFWbdkNWwpr+qIL2bEqT0o95WSdkNHvL12M=
retained-image-build.log:50: #8 11.80 	dep	golang.org/x/sys	v0.47.0	h1:o7XGOvZQCADBQQ4Y7VNq2dRWQR7JmOUW8Kxx4ZsNgWs=
retained-image-build.log:51: #8 11.80 	dep	gopkg.in/yaml.v3	v3.0.1	h1:fxVm/GzAzEWqLHuvctI91KS9hhNmmWOoWu0XTYJS7CA=
retained-image-build.log:52: #8 11.80 	build	-buildmode=exe
retained-image-build.log:53: #8 11.80 	build	-compiler=gc
retained-image-build.log:54: #8 11.80 	build	-trimpath=true
retained-image-build.log:55: #8 11.80 	build	CGO_ENABLED=1
retained-image-build.log:56: #8 11.80 	build	GOARCH=arm64
retained-image-build.log:57: #8 11.80 	build	GOOS=linux
retained-image-build.log:58: #8 11.80 	build	GOARM64=v8.0
retained-image-build.log:59: #8 11.80 	build	vcs=git
retained-image-build.log:60: #8 11.80 	build	vcs.revision=52acd7e8a1c6b7d5bf8e39e039c57b3c796fe9df
retained-image-build.log:61: #8 11.80 	build	vcs.time=2026-09-14T12:57:03Z
retained-image-build.log:62: #8 11.80 	build	vcs.modified=false
retained-image-build.log:63: #8 11.83 d7545ce63b0f2d83cfd4b623e92f9eba5d57a17d4744462b24ceaaf0f81da61e  /opt/zeo-tools/zeo-org-governance
retained-image-build.log:64: #8 DONE 12.5s
retained-image-build.log:65: 
retained-image-build.log:66: #9 [6/6] WORKDIR /woodpecker/src
retained-image-build.log:67: #9 DONE 0.0s
retained-image-build.log:68: 
retained-image-build.log:69: #10 exporting to image
retained-image-build.log:70: #10 exporting layers
retained-image-build.log:71: #10 exporting layers 4.2s done
retained-image-build.log:72: #10 exporting manifest sha256:6fa8aa6b3e95af3351bb84b97b912a03e45d33f587fd18ed04f895f4cc52c025 done
retained-image-build.log:73: #10 exporting config sha256:b7e7912359e6218359b6c073286c93c8e47746fd627997bc49e88255bac8e2a3 done
retained-image-build.log:74: #10 exporting attestation manifest sha256:e38a1de7d9f8cf1b5576b3b796c77baaaa4d3da4d9f75092e190279a05dbbcfe done
retained-image-build.log:75: #10 exporting manifest list sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562 done
retained-image-build.log:76: #10 naming to docker.io/library/zeo-corpus-governance:20260914-v1 done
retained-image-build.log:77: #10 unpacking to docker.io/library/zeo-corpus-governance:20260914-v1
retained-image-build.log:78: #10 unpacking to docker.io/library/zeo-corpus-governance:20260914-v1 1.0s done
retained-image-build.log:79: #10 DONE 5.3s
````

## revoke-five-reviewed.py

SHA256 `e1cc7b2b6a9fe281a4ea6edaa8975e756f42c6bf95db06fc20ae83ab6176cb5e`; 2067 bytes.

````text
revoke-five-reviewed.py:1: #!/usr/bin/env python3
revoke-five-reviewed.py:2: # Prepared review block only. Execute only after verified standing attestation.
revoke-five-reviewed.py:3: from pathlib import Path
revoke-five-reviewed.py:4: import json,hashlib,subprocess,datetime,os
revoke-five-reviewed.py:5: p=Path(__file__).resolve().parent
revoke-five-reviewed.py:6: b=Path('/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64')
revoke-five-reviewed.py:7: assert hashlib.sha256(b.read_bytes()).hexdigest()=='54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1'
revoke-five-reviewed.py:8: # This evidence must be produced by the independent live readback, not this script.
revoke-five-reviewed.py:9: a=json.loads((p/'standing-attestation-verified.json').read_text())
revoke-five-reviewed.py:10: assert a['standing_controller_live'] is True and a['worker_agent_id']==4 and a['publisher_app_id']==4796237 and a['conclusion']=='success'
revoke-five-reviewed.py:11: assert a['head_sha']=='58d06c7aed009c90b3fdf3458827a10d5e42e2a1'
revoke-five-reviewed.py:12: root=Path('/Users/rodbot/.local/share/zeo/go-only-migration-20260911')
revoke-five-reviewed.py:13: rows=[r for r in json.loads((p/'bootstrap-root-inventory.json').read_text()) if r['root']==str(root)]
revoke-five-reviewed.py:14: assert len(rows)==5
revoke-five-reviewed.py:15: for r in rows:
revoke-five-reviewed.py:16:  f=root/'delivery-authority/policies'/(r['id']+'.json')
revoke-five-reviewed.py:17:  assert f.is_file() and hashlib.sha256(f.read_bytes()).hexdigest()==r['policy_sha256']
revoke-five-reviewed.py:18:  assert json.loads(f.read_text())['id']==r['id']
revoke-five-reviewed.py:19:  assert not (root/'delivery-authority/revocations'/(r['id']+'.json')).exists()
revoke-five-reviewed.py:20: os.umask(0o077);out=p/'revocation-dispatched';out.mkdir(mode=0o700)
revoke-five-reviewed.py:21: for r in rows:
revoke-five-reviewed.py:22:  subprocess.run([str(b),'delivery','policy','revoke','--runtime-root',str(root),'--id',r['id']],check=True)
revoke-five-reviewed.py:23:  doc=json.loads((root/'delivery-authority/revocations'/(r['id']+'.json')).read_text())
revoke-five-reviewed.py:24:  assert doc=={'id':r['id'],'state':'REVOKED'}
revoke-five-reviewed.py:25:  # Policy lookup refuses before any credential/client operation.
revoke-five-reviewed.py:26:  check=subprocess.run([str(b),'delivery','policy','probe','--runtime-root',str(root),'--id',r['id']],capture_output=True,text=True)
revoke-five-reviewed.py:27:  assert check.returncode!=0 and 'delivery.policy_revoked' in check.stderr
revoke-five-reviewed.py:28:  (out/(r['id']+'.json')).write_text(json.dumps({'id':r['id'],'root':str(root),'revocation':doc,'refusal':check.stderr.strip()})+'\n')
revoke-five-reviewed.py:29: print('All five exact-root revocations and refusal checks verified')
````

## standing-activation-review-v1/PROCEDURE.md

SHA256 `741ec30aed5e8853eb19493050382caa654d66a7c27264d87ce4d43e72bd07a0`; 3534 bytes.

````text
standing-activation-review-v1/PROCEDURE.md:1: # Standing authority/activation — concrete review packet, not executed
standing-activation-review-v1/PROCEDURE.md:2: 
standing-activation-review-v1/PROCEDURE.md:3: Ruling5750725022 accepts existing venue/configuration; C1/C2 evidence is in the parent packet. Image transfer now passed exact195bad14 identifier, archive hashes match, donor pipeline38 success. These scripts preserve R11's separate authority/activation/revocation actor rows. Provisioning approval was used for provisioning; no additional grant is inferred from these prepared files.
standing-activation-review-v1/PROCEDURE.md:4: 
standing-activation-review-v1/PROCEDURE.md:5: 1. AUTHORITY-05: `python3 authority-block.py --install` after review. This binds UTC invocation time and exactly30days expiry, refuses an existing/revoked standing policy, verifies immutable prepared hashes and qualified binary, installs only the standing publisher under server-runtime, derives its digest from runtime-written canonical bytes, and configures lifecycle with matching plan/publisher digests. Stops before activation. Offline invocation already validated all typed documents; its timestamps/digest are examples, not the future live grant. First failure retains a create-once directory; reconcile before any retry.
standing-activation-review-v1/PROCEDURE.md:6: 2. WORKER-06: `python3 activate-reviewed.py worker` after authority readback. Requires live binding, policy hash, no revocation, exact binary/Colima hashes, clock custody, actual volume UUID, exactimage, absent newvenueowner, stopped worker and empty newguest Docker inventory. Refuses an existing loaded label, creates one dispatch marker, bootstraps only the new worker plist, and stops for readback. Runtime controls its own admission, labels and scheduling; no manual unpause.
standing-activation-review-v1/PROCEDURE.md:7: 3. READINESS-07: Codex reads agent4/current worker observations/claim and actual provider pipeline evidence. Pipeline45 is a candidate, not assumed. Retain actual agent ID, repos2/3, pool, binary/process/config hashes and fresh heartbeat, observe real Runtime job. Only verified evidence creates readiness-07.json; never handwrite a passing marker without those reads. A launchd PID is insufficient.
standing-activation-review-v1/PROCEDURE.md:8: 4. CONTROLLER-08: `python3 activate-reviewed.py controller` only after07. Same exact authority/binary/clock/volume/image checks plus verified readiness marker; bootstrap only standing controller label. N7 reboot runbook retained. Stop for independent lifecycle readback.
standing-activation-review-v1/PROCEDURE.md:9: 5. ATTEST-09: observe standing qualification/App4796237 result on exactPR132head58d06c7a. If a trigger is needed, use supported `zeo ci server request --runtime-root /Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime --policy org-runtime-production-20260920-v1 --pull 132 --generation <unique retained generation>` once, then reconcile. No handcrafted Appcheck. Preserve source/receipt/log/check chain. PRapproval and merge remain separate.
standing-activation-review-v1/PROCEDURE.md:10: 6. REVOKE-10: parent revoke-five-reviewed.py only after independent live-attestation evidence. It requires installed policy bytes match the five inventory hashes in go-only-migration-20260911 before writing any revocation, reads exact revocation records and verifies policy lookup refuses before API use. Never target server-runtime for these five. No revocation executed. All five deadline2026-10-03T00:00:00Z; schedule standing-policy renewal atSOW02 opening before its actual30day expiry.
standing-activation-review-v1/PROCEDURE.md:11: 
standing-activation-review-v1/PROCEDURE.md:12: On partial failure preserve markers, owner state and records. No blind bootstrap replay, policy replacement, owner removal or automatic rollback. Use supported reconciliation only after reading actual state. No DuckTyper claim/service/secret mutation.718 separate acceptance remains open;719 opens after SOW01shipment/SOW02underway.
````

## standing-activation-review-v1/activate-reviewed.py

SHA256 `4a77e497333ffdcaebae9d401934b1b63a3bb3136e06d843f19e2ae7650962d0`; 3474 bytes.

````text
standing-activation-review-v1/activate-reviewed.py:1: #!/usr/bin/env python3
standing-activation-review-v1/activate-reviewed.py:2: # Prepared activation rows. Not executed by packet preparation.
standing-activation-review-v1/activate-reviewed.py:3: from pathlib import Path
standing-activation-review-v1/activate-reviewed.py:4: import hashlib,json,os,plistlib,subprocess,sys
standing-activation-review-v1/activate-reviewed.py:5: p=Path(__file__).resolve().parent
standing-activation-review-v1/activate-reviewed.py:6: assert len(sys.argv)==2 and sys.argv[1] in ('worker','controller')
standing-activation-review-v1/activate-reviewed.py:7: kind=sys.argv[1];os.umask(0o077)
standing-activation-review-v1/activate-reviewed.py:8: subprocess.run(['shasum','-a','256','-c',str(p/'activation-prepared.sha256')],check=True,stdout=subprocess.DEVNULL)
standing-activation-review-v1/activate-reviewed.py:9: binding=json.loads((p/'authority-install-dispatched/binding.json').read_text())
standing-activation-review-v1/activate-reviewed.py:10: assert binding['live_install'] is True
standing-activation-review-v1/activate-reviewed.py:11: cr=Path('/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime')
standing-activation-review-v1/activate-reviewed.py:12: assert binding['root']==str(cr)
standing-activation-review-v1/activate-reviewed.py:13: raw=(cr/'delivery-authority/policies/org-runtime-publisher-20260920-v1.json').read_bytes()
standing-activation-review-v1/activate-reviewed.py:14: assert hashlib.sha256(raw).hexdigest()==binding['publisher_digest']
standing-activation-review-v1/activate-reviewed.py:15: assert not (cr/'delivery-authority/revocations/org-runtime-publisher-20260920-v1.json').exists()
standing-activation-review-v1/activate-reviewed.py:16: plist=p/(kind+'.plist');doc=plistlib.loads(plist.read_bytes());b=Path(doc['ProgramArguments'][0])
standing-activation-review-v1/activate-reviewed.py:17: assert hashlib.sha256(b.read_bytes()).hexdigest()=='54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1'
standing-activation-review-v1/activate-reviewed.py:18: colima='/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima'
standing-activation-review-v1/activate-reviewed.py:19: assert hashlib.sha256(Path(colima).read_bytes()).hexdigest()=='55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf'
standing-activation-review-v1/activate-reviewed.py:20: env=os.environ.copy();env['COLIMA_HOME']='/Volumes/ZeoOrg20260920/runtime-ci/colima'
standing-activation-review-v1/activate-reviewed.py:21: clock=Path('/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-approved-blocks-v3/check-clock-v1.sh')
standing-activation-review-v1/activate-reviewed.py:22: subprocess.run([colima,'ssh','--profile','wp-linux-org','--','sh','-s'],input=clock.read_bytes(),env=env,check=True)
standing-activation-review-v1/activate-reviewed.py:23: vol=plistlib.loads(subprocess.check_output(['/usr/sbin/diskutil','info','-plist','/Volumes/ZeoOrg20260920']))
standing-activation-review-v1/activate-reviewed.py:24: assert vol['VolumeUUID']=='283DC34E-1271-47EF-A696-21AB1555BE35'
standing-activation-review-v1/activate-reviewed.py:25: image=json.loads(subprocess.check_output([colima,'ssh','--profile','wp-linux-org','--','docker','image','inspect','sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562'],env=env))
standing-activation-review-v1/activate-reviewed.py:26: assert image[0]['Id']=='sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562'
standing-activation-review-v1/activate-reviewed.py:27: if kind=='worker':
standing-activation-review-v1/activate-reviewed.py:28:  assert not Path(env['COLIMA_HOME']+'/.zeo-worker-admission-owner.json').exists()
standing-activation-review-v1/activate-reviewed.py:29:  subprocess.run([colima,'ssh','--profile','wp-linux-org','--','sh','-c','set -eu; test "$(systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0; test -z "$(docker ps -q)"'],env=env,check=True)
standing-activation-review-v1/activate-reviewed.py:30: else:
standing-activation-review-v1/activate-reviewed.py:31:  # Written only from actual independent READINESS-07 provider/worker evidence.
standing-activation-review-v1/activate-reviewed.py:32:  r=json.loads((p/'readiness-07.json').read_text())
standing-activation-review-v1/activate-reviewed.py:33:  assert r['agent_id']==4 and r['repository_id']==2 and r['real_pipeline_observed'] is True and r['worker_state']=='ENABLED'
standing-activation-review-v1/activate-reviewed.py:34:  assert r['pool']=='zeo-org-20260920'
standing-activation-review-v1/activate-reviewed.py:35: domain='gui/'+str(os.getuid());label=doc['Label']
standing-activation-review-v1/activate-reviewed.py:36: prior=subprocess.run(['/bin/launchctl','print',domain+'/'+label],capture_output=True)
standing-activation-review-v1/activate-reviewed.py:37: assert prior.returncode!=0
standing-activation-review-v1/activate-reviewed.py:38: (p/(kind+'-activation-dispatched')).mkdir(mode=0o700)
standing-activation-review-v1/activate-reviewed.py:39: r=subprocess.run(['/bin/launchctl','bootstrap',domain,str(plist)],capture_output=True,text=True)
standing-activation-review-v1/activate-reviewed.py:40: (p/(kind+'-bootstrap.txt')).write_text(r.stdout+r.stderr)
standing-activation-review-v1/activate-reviewed.py:41: if r.returncode:raise SystemExit('STOP: bootstrap failed; reconcile before retry')
standing-activation-review-v1/activate-reviewed.py:42: r=subprocess.run(['/bin/launchctl','print',domain+'/'+label],capture_output=True,text=True)
standing-activation-review-v1/activate-reviewed.py:43: (p/(kind+'-launchd-readback.txt')).write_text(r.stdout+r.stderr)
standing-activation-review-v1/activate-reviewed.py:44: assert r.returncode==0
standing-activation-review-v1/activate-reviewed.py:45: print('BOOTSTRAPPED '+kind+'; STOP for independent runtime/provider readback; PID is not acceptance')
````

## standing-activation-review-v1/activation-prepared.sha256

SHA256 `648bef618d70570855aca1a086bce0dce0726bff59534b5cd2f9c48d8d7f24bc`; 537 bytes.

````text
standing-activation-review-v1/activation-prepared.sha256:1: 4a77e497333ffdcaebae9d401934b1b63a3bb3136e06d843f19e2ae7650962d0  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v1/activate-reviewed.py
standing-activation-review-v1/activation-prepared.sha256:2: a12d37e4d13325a222068bededc9f722b3fdbc1cdd54324833a9ea9bc9256722  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v1/worker.plist
standing-activation-review-v1/activation-prepared.sha256:3: 123bac255a088806f8abdfd6306622bb7ce1a510f778868b86639a933882e9ae  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v1/controller.plist
````

## standing-activation-review-v1/authority-block.py

SHA256 `89cfd92d27dfe2efddb92d40e8f7cd1f1cb791cccd2afdbac1aac612fa83f14c`; 3096 bytes.

````text
standing-activation-review-v1/authority-block.py:1: #!/usr/bin/env python3
standing-activation-review-v1/authority-block.py:2: # Default: offline typed validation only. --install is a separate authority act requiring review.
standing-activation-review-v1/authority-block.py:3: from pathlib import Path
standing-activation-review-v1/authority-block.py:4: import datetime,hashlib,json,os,subprocess,sys
standing-activation-review-v1/authority-block.py:5: p=Path(__file__).resolve().parent
standing-activation-review-v1/authority-block.py:6: live=len(sys.argv)==2 and sys.argv[1]=='--install'
standing-activation-review-v1/authority-block.py:7: assert sys.argv[1:]==[] or live
standing-activation-review-v1/authority-block.py:8: os.umask(0o077)
standing-activation-review-v1/authority-block.py:9: b=Path('/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64')
standing-activation-review-v1/authority-block.py:10: assert hashlib.sha256(b.read_bytes()).hexdigest()=='54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1'
standing-activation-review-v1/authority-block.py:11: subprocess.run(['shasum','-a','256','-c',str(p/'prepared.sha256')],check=True,stdout=subprocess.DEVNULL)
standing-activation-review-v1/authority-block.py:12: root=Path('/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime') if live else p/'offline-authority-validation'
standing-activation-review-v1/authority-block.py:13: if not live:root.mkdir(mode=0o700)
standing-activation-review-v1/authority-block.py:14: assert root.is_dir() and root.stat().st_mode&0o077==0
standing-activation-review-v1/authority-block.py:15: out=p/('authority-install-dispatched' if live else 'offline-results');out.mkdir(mode=0o700)
standing-activation-review-v1/authority-block.py:16: policy=json.loads((p/'publisher-policy.input.json').read_text())
standing-activation-review-v1/authority-block.py:17: assert not (root/'delivery-authority/policies'/(policy['id']+'.json')).exists()
standing-activation-review-v1/authority-block.py:18: assert not (root/'delivery-authority/revocations'/(policy['id']+'.json')).exists()
standing-activation-review-v1/authority-block.py:19: # The exact lifetime is fixed; timestamps are bound to this invocation.
standing-activation-review-v1/authority-block.py:20: now=datetime.datetime.now(datetime.timezone.utc).replace(microsecond=0)
standing-activation-review-v1/authority-block.py:21: policy['issued_at']=now.isoformat().replace('+00:00','Z')
standing-activation-review-v1/authority-block.py:22: policy['expires_at']=(now+datetime.timedelta(days=30)).isoformat().replace('+00:00','Z')
standing-activation-review-v1/authority-block.py:23: (out/'publisher-policy.json').write_text(json.dumps(policy,indent=2)+'\n')
standing-activation-review-v1/authority-block.py:24: def run(args,name):
standing-activation-review-v1/authority-block.py:25:  r=subprocess.run([str(b)]+args+['--runtime-root',str(root)],capture_output=True,text=True)
standing-activation-review-v1/authority-block.py:26:  (out/name).write_text(r.stdout+r.stderr)
standing-activation-review-v1/authority-block.py:27:  if r.returncode:raise SystemExit('STOP: '+name+' failed; retain records; no automatic replay')
standing-activation-review-v1/authority-block.py:28:  return json.loads(r.stdout)
standing-activation-review-v1/authority-block.py:29: plan=run(['ci','local','install','--file',str(p/'server-plan.json')],'plan-install.json')
standing-activation-review-v1/authority-block.py:30: assert plan['plan_digest']=='c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa'
standing-activation-review-v1/authority-block.py:31: run(['delivery','policy','install','--file',str(out/'publisher-policy.json')],'publisher-install.json')
standing-activation-review-v1/authority-block.py:32: raw=(root/'delivery-authority/policies'/(policy['id']+'.json')).read_bytes();assert json.loads(raw)==policy
standing-activation-review-v1/authority-block.py:33: # Runtime writes json.Marshal(struct), exactly the representation hashed by localci.Digest.
standing-activation-review-v1/authority-block.py:34: digest=hashlib.sha256(raw).hexdigest()
standing-activation-review-v1/authority-block.py:35: lifecycle=json.loads((p/'lifecycle-policy.input.json').read_text())
standing-activation-review-v1/authority-block.py:36: lifecycle['template_digest']=plan['plan_digest'];lifecycle['publisher_digest']=digest
standing-activation-review-v1/authority-block.py:37: (out/'lifecycle-policy.json').write_text(json.dumps(lifecycle,indent=2)+'\n')
standing-activation-review-v1/authority-block.py:38: run(['ci','server','install','--file',str(out/'lifecycle-policy.json')],'lifecycle-install.json')
standing-activation-review-v1/authority-block.py:39: (out/'binding.json').write_text(json.dumps({'live_install':live,'root':str(root),'issued_at':policy['issued_at'],'expires_at':policy['expires_at'],'publisher_digest':digest,'template_digest':plan['plan_digest'],'lifecycle_id':lifecycle['id']},indent=2)+'\n')
standing-activation-review-v1/authority-block.py:40: print('LIVE AUTHORITY INSTALLED; STOP before activation' if live else 'OFFLINE VALIDATION PASSED; no live authority installed')
````

## standing-activation-review-v1/controller.plist

SHA256 `123bac255a088806f8abdfd6306622bb7ce1a510f778868b86639a933882e9ae`; 1537 bytes.

````text
standing-activation-review-v1/controller.plist:1: <?xml version="1.0" encoding="UTF-8"?>
standing-activation-review-v1/controller.plist:2: <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
standing-activation-review-v1/controller.plist:3: <plist version="1.0">
standing-activation-review-v1/controller.plist:4: <dict>
standing-activation-review-v1/controller.plist:5: 	<key>EnvironmentVariables</key>
standing-activation-review-v1/controller.plist:6: 	<dict>
standing-activation-review-v1/controller.plist:7: 		<key>HOME</key>
standing-activation-review-v1/controller.plist:8: 		<string>/Users/rodbot</string>
standing-activation-review-v1/controller.plist:9: 		<key>LC_ALL</key>
standing-activation-review-v1/controller.plist:10: 		<string>C</string>
standing-activation-review-v1/controller.plist:11: 		<key>PATH</key>
standing-activation-review-v1/controller.plist:12: 		<string>/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin</string>
standing-activation-review-v1/controller.plist:13: 	</dict>
standing-activation-review-v1/controller.plist:14: 	<key>ExitTimeOut</key>
standing-activation-review-v1/controller.plist:15: 	<integer>40</integer>
standing-activation-review-v1/controller.plist:16: 	<key>KeepAlive</key>
standing-activation-review-v1/controller.plist:17: 	<dict>
standing-activation-review-v1/controller.plist:18: 		<key>SuccessfulExit</key>
standing-activation-review-v1/controller.plist:19: 		<false/>
standing-activation-review-v1/controller.plist:20: 	</dict>
standing-activation-review-v1/controller.plist:21: 	<key>Label</key>
standing-activation-review-v1/controller.plist:22: 	<string>org.zeroemployee.zeo.ci.controller.org.20260920</string>
standing-activation-review-v1/controller.plist:23: 	<key>ProgramArguments</key>
standing-activation-review-v1/controller.plist:24: 	<array>
standing-activation-review-v1/controller.plist:25: 		<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64</string>
standing-activation-review-v1/controller.plist:26: 		<string>ci</string>
standing-activation-review-v1/controller.plist:27: 		<string>server</string>
standing-activation-review-v1/controller.plist:28: 		<string>serve</string>
standing-activation-review-v1/controller.plist:29: 		<string>--runtime-root</string>
standing-activation-review-v1/controller.plist:30: 		<string>/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime</string>
standing-activation-review-v1/controller.plist:31: 		<string>--policy</string>
standing-activation-review-v1/controller.plist:32: 		<string>org-runtime-production-20260920-v1</string>
standing-activation-review-v1/controller.plist:33: 		<string>--interval</string>
standing-activation-review-v1/controller.plist:34: 		<string>60</string>
standing-activation-review-v1/controller.plist:35: 	</array>
standing-activation-review-v1/controller.plist:36: 	<key>RunAtLoad</key>
standing-activation-review-v1/controller.plist:37: 	<true/>
standing-activation-review-v1/controller.plist:38: 	<key>StandardErrorPath</key>
standing-activation-review-v1/controller.plist:39: 	<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/controller.stderr</string>
standing-activation-review-v1/controller.plist:40: 	<key>StandardOutPath</key>
standing-activation-review-v1/controller.plist:41: 	<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/controller.stdout</string>
standing-activation-review-v1/controller.plist:42: 	<key>ThrottleInterval</key>
standing-activation-review-v1/controller.plist:43: 	<integer>15</integer>
standing-activation-review-v1/controller.plist:44: </dict>
standing-activation-review-v1/controller.plist:45: </plist>
````

## standing-activation-review-v1/lifecycle-policy.input.json

SHA256 `9dd48ca5134d0e68330646c5d8ccb6af590bfde732c3946696a3d14a02c85d7d`; 442 bytes.

````text
standing-activation-review-v1/lifecycle-policy.input.json:1: {
standing-activation-review-v1/lifecycle-policy.input.json:2:   "schema": "zeo.server-lifecycle-policy/v1",
standing-activation-review-v1/lifecycle-policy.input.json:3:   "id": "org-runtime-production-20260920-v1",
standing-activation-review-v1/lifecycle-policy.input.json:4:   "template_plan_id": "org-runtime-server-20260920-v1",
standing-activation-review-v1/lifecycle-policy.input.json:5:   "template_digest": null,
standing-activation-review-v1/lifecycle-policy.input.json:6:   "publisher_policy_id": "org-runtime-publisher-20260920-v1",
standing-activation-review-v1/lifecycle-policy.input.json:7:   "publisher_digest": null,
standing-activation-review-v1/lifecycle-policy.input.json:8:   "first_pipeline": 1,
standing-activation-review-v1/lifecycle-policy.input.json:9:   "max_candidates": 8,
standing-activation-review-v1/lifecycle-policy.input.json:10:   "max_source_bytes": 268435456,
standing-activation-review-v1/lifecycle-policy.input.json:11:   "max_requests": 64,
standing-activation-review-v1/lifecycle-policy.input.json:12:   "max_stored_source_bytes": 4294967296,
standing-activation-review-v1/lifecycle-policy.input.json:13:   "fetch_timeout_seconds": 300
standing-activation-review-v1/lifecycle-policy.input.json:14: }
````

## standing-activation-review-v1/offline-authority-validation/delivery-authority/policies/org-runtime-publisher-20260920-v1.json

SHA256 `42708221dcb668f43c23d2507a2356b3b71227c2072a445f1cdb935ad8565a03`; 906 bytes.

````text
standing-activation-review-v1/offline-authority-validation/delivery-authority/policies/org-runtime-publisher-20260920-v1.json:1: {"id":"org-runtime-publisher-20260920-v1","repository":"rodriveracom/zero-employee","repository_path":"/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller","base_branch":"main","author_logins":["profrod-principal","matorclawson"],"reviewer_logins":["rodriveracom"],"branch_prefixes":["principal/","codex/"],"paths":["**"],"identity":{"app_id":"4796237","installation_id":158299297,"slug":"zeo-delivery","api_base_url":"https://api.github.com","expected_integration_id":4796237},"keychain_service":"zeo-delivery","keychain_account":"app-4796237","ruleset_id":21196807,"required_checks":["ci/zeo/runtime"],"check_publisher_id":4796237,"check_publishers":{"ci/zeo/runtime":4796237},"bypass_evidence_scope":"delivery_actor","evidence_url":"https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5750398078","issued_at":"2026-09-20T15:31:09Z","expires_at":"2026-10-20T15:31:09Z"}
````

## standing-activation-review-v1/offline-authority-validation/local-ci/plans/org-runtime-server-20260920-v1.json

SHA256 `c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa`; 1094 bytes.

````text
standing-activation-review-v1/offline-authority-validation/local-ci/plans/org-runtime-server-20260920-v1.json:1: {"schema":"zeo.ci-plan/v1","id":"org-runtime-server-20260920-v1","repository":"rodriveracom/zero-employee","repository_path":"/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller","check_name":"ci/zeo/runtime","colima":{"path":"","sha256":""},"profile":"","worker_binary":"","worker_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","image":"sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562","commands":null,"timeout_seconds":7200,"server":{"source":{"pipeline_number":0,"target_branch":"main","pull_request":0,"range_leaf":"runtime-full-go-gate"},"credential_file":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token","url":"https://mac-mini.tail29b7b0.ts.net:8443","repository_id":2,"agent_id":4,"version":"3.18.1","workflow":"runtime-go-v1","configuration_sha256":"c8a8f459a31f0e0eef52f07bdbe8ec4e2fb2e4a974659b7633bd1d739c016746","base_sha":"6f26535b63460b25665f5b4ea17f1dcd72e05b35","event":"push","ref":"refs/heads/main","required_leaves":["git","runtime-full-go-gate"]}}
````

## standing-activation-review-v1/offline-authority-validation/server-ci/policies/org-runtime-production-20260920-v1.json

SHA256 `3d31f455d749d255a41379c0f8239eb2ae611b1151e8323e4f8d64acb14b3b4d`; 516 bytes.

````text
standing-activation-review-v1/offline-authority-validation/server-ci/policies/org-runtime-production-20260920-v1.json:1: {"schema":"zeo.server-lifecycle-policy/v1","id":"org-runtime-production-20260920-v1","template_plan_id":"org-runtime-server-20260920-v1","template_digest":"c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa","publisher_policy_id":"org-runtime-publisher-20260920-v1","publisher_digest":"42708221dcb668f43c23d2507a2356b3b71227c2072a445f1cdb935ad8565a03","first_pipeline":1,"max_candidates":8,"max_source_bytes":268435456,"max_requests":64,"max_stored_source_bytes":4294967296,"fetch_timeout_seconds":300}
````

## standing-activation-review-v1/offline-results/binding.json

SHA256 `3d03839f15147f35e36d23093a493ddb1d45b8eab2fb3fb1b38d113586209db2`; 480 bytes.

````text
standing-activation-review-v1/offline-results/binding.json:1: {
standing-activation-review-v1/offline-results/binding.json:2:   "live_install": false,
standing-activation-review-v1/offline-results/binding.json:3:   "root": "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v1/offline-authority-validation",
standing-activation-review-v1/offline-results/binding.json:4:   "issued_at": "2026-09-20T15:31:09Z",
standing-activation-review-v1/offline-results/binding.json:5:   "expires_at": "2026-10-20T15:31:09Z",
standing-activation-review-v1/offline-results/binding.json:6:   "publisher_digest": "42708221dcb668f43c23d2507a2356b3b71227c2072a445f1cdb935ad8565a03",
standing-activation-review-v1/offline-results/binding.json:7:   "template_digest": "c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa",
standing-activation-review-v1/offline-results/binding.json:8:   "lifecycle_id": "org-runtime-production-20260920-v1"
standing-activation-review-v1/offline-results/binding.json:9: }
````

## standing-activation-review-v1/offline-results/lifecycle-install.json

SHA256 `3ee401fe011aa50659542a23da55811a700eca5050bc7d6b3394a9bd7642ece3`; 65 bytes.

````text
standing-activation-review-v1/offline-results/lifecycle-install.json:1: {"id":"org-runtime-production-20260920-v1","state":"CONFIGURED"}
````

## standing-activation-review-v1/offline-results/lifecycle-policy.json

SHA256 `86821b4a596ca0f5137e01372585568ee1d910d3a763af0372fdaa564f76329b`; 566 bytes.

````text
standing-activation-review-v1/offline-results/lifecycle-policy.json:1: {
standing-activation-review-v1/offline-results/lifecycle-policy.json:2:   "schema": "zeo.server-lifecycle-policy/v1",
standing-activation-review-v1/offline-results/lifecycle-policy.json:3:   "id": "org-runtime-production-20260920-v1",
standing-activation-review-v1/offline-results/lifecycle-policy.json:4:   "template_plan_id": "org-runtime-server-20260920-v1",
standing-activation-review-v1/offline-results/lifecycle-policy.json:5:   "template_digest": "c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa",
standing-activation-review-v1/offline-results/lifecycle-policy.json:6:   "publisher_policy_id": "org-runtime-publisher-20260920-v1",
standing-activation-review-v1/offline-results/lifecycle-policy.json:7:   "publisher_digest": "42708221dcb668f43c23d2507a2356b3b71227c2072a445f1cdb935ad8565a03",
standing-activation-review-v1/offline-results/lifecycle-policy.json:8:   "first_pipeline": 1,
standing-activation-review-v1/offline-results/lifecycle-policy.json:9:   "max_candidates": 8,
standing-activation-review-v1/offline-results/lifecycle-policy.json:10:   "max_source_bytes": 268435456,
standing-activation-review-v1/offline-results/lifecycle-policy.json:11:   "max_requests": 64,
standing-activation-review-v1/offline-results/lifecycle-policy.json:12:   "max_stored_source_bytes": 4294967296,
standing-activation-review-v1/offline-results/lifecycle-policy.json:13:   "fetch_timeout_seconds": 300
standing-activation-review-v1/offline-results/lifecycle-policy.json:14: }
````

## standing-activation-review-v1/offline-results/plan-install.json

SHA256 `c093721e7e8993ff824b28106686f6d97a9ad127c36e5f179401d2a6b5e915ec`; 142 bytes.

````text
standing-activation-review-v1/offline-results/plan-install.json:1: {"id":"org-runtime-server-20260920-v1","plan_digest":"c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa","state":"CONFIGURED"}
````

## standing-activation-review-v1/offline-results/publisher-install.json

SHA256 `08cdbb8523f727797d134190ba054aa2beceb38321ac34ff998dbd5ac4053dc7`; 70 bytes.

````text
standing-activation-review-v1/offline-results/publisher-install.json:1: {"policy_id":"org-runtime-publisher-20260920-v1","state":"INSTALLED"}
````

## standing-activation-review-v1/offline-results/publisher-policy.json

SHA256 `b885b0b973481b886542f52fd0b76f4cad5877e2826aa2f8fc9bcd75b407352b`; 1076 bytes.

````text
standing-activation-review-v1/offline-results/publisher-policy.json:1: {
standing-activation-review-v1/offline-results/publisher-policy.json:2:   "id": "org-runtime-publisher-20260920-v1",
standing-activation-review-v1/offline-results/publisher-policy.json:3:   "repository": "rodriveracom/zero-employee",
standing-activation-review-v1/offline-results/publisher-policy.json:4:   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller",
standing-activation-review-v1/offline-results/publisher-policy.json:5:   "base_branch": "main",
standing-activation-review-v1/offline-results/publisher-policy.json:6:   "author_logins": [
standing-activation-review-v1/offline-results/publisher-policy.json:7:     "profrod-principal",
standing-activation-review-v1/offline-results/publisher-policy.json:8:     "matorclawson"
standing-activation-review-v1/offline-results/publisher-policy.json:9:   ],
standing-activation-review-v1/offline-results/publisher-policy.json:10:   "reviewer_logins": [
standing-activation-review-v1/offline-results/publisher-policy.json:11:     "rodriveracom"
standing-activation-review-v1/offline-results/publisher-policy.json:12:   ],
standing-activation-review-v1/offline-results/publisher-policy.json:13:   "branch_prefixes": [
standing-activation-review-v1/offline-results/publisher-policy.json:14:     "principal/",
standing-activation-review-v1/offline-results/publisher-policy.json:15:     "codex/"
standing-activation-review-v1/offline-results/publisher-policy.json:16:   ],
standing-activation-review-v1/offline-results/publisher-policy.json:17:   "paths": [
standing-activation-review-v1/offline-results/publisher-policy.json:18:     "**"
standing-activation-review-v1/offline-results/publisher-policy.json:19:   ],
standing-activation-review-v1/offline-results/publisher-policy.json:20:   "identity": {
standing-activation-review-v1/offline-results/publisher-policy.json:21:     "app_id": "4796237",
standing-activation-review-v1/offline-results/publisher-policy.json:22:     "installation_id": 158299297,
standing-activation-review-v1/offline-results/publisher-policy.json:23:     "slug": "zeo-delivery",
standing-activation-review-v1/offline-results/publisher-policy.json:24:     "api_base_url": "https://api.github.com",
standing-activation-review-v1/offline-results/publisher-policy.json:25:     "expected_integration_id": 4796237
standing-activation-review-v1/offline-results/publisher-policy.json:26:   },
standing-activation-review-v1/offline-results/publisher-policy.json:27:   "keychain_service": "zeo-delivery",
standing-activation-review-v1/offline-results/publisher-policy.json:28:   "keychain_account": "app-4796237",
standing-activation-review-v1/offline-results/publisher-policy.json:29:   "ruleset_id": 21196807,
standing-activation-review-v1/offline-results/publisher-policy.json:30:   "required_checks": [
standing-activation-review-v1/offline-results/publisher-policy.json:31:     "ci/zeo/runtime"
standing-activation-review-v1/offline-results/publisher-policy.json:32:   ],
standing-activation-review-v1/offline-results/publisher-policy.json:33:   "check_publisher_id": 4796237,
standing-activation-review-v1/offline-results/publisher-policy.json:34:   "check_publishers": {
standing-activation-review-v1/offline-results/publisher-policy.json:35:     "ci/zeo/runtime": 4796237
standing-activation-review-v1/offline-results/publisher-policy.json:36:   },
standing-activation-review-v1/offline-results/publisher-policy.json:37:   "bypass_evidence_scope": "delivery_actor",
standing-activation-review-v1/offline-results/publisher-policy.json:38:   "evidence_url": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5750398078",
standing-activation-review-v1/offline-results/publisher-policy.json:39:   "issued_at": "2026-09-20T15:31:09Z",
standing-activation-review-v1/offline-results/publisher-policy.json:40:   "expires_at": "2026-10-20T15:31:09Z"
standing-activation-review-v1/offline-results/publisher-policy.json:41: }
````

## standing-activation-review-v1/prepared.sha256

SHA256 `d8df9eb11efa4c5f64e800921a8a189a51741fce8fb93f1c6752d2175a358a4c`; 1456 bytes.

````text
standing-activation-review-v1/prepared.sha256:1: 89cfd92d27dfe2efddb92d40e8f7cd1f1cb791cccd2afdbac1aac612fa83f14c  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v1/authority-block.py
standing-activation-review-v1/prepared.sha256:2: 123bac255a088806f8abdfd6306622bb7ce1a510f778868b86639a933882e9ae  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v1/controller.plist
standing-activation-review-v1/prepared.sha256:3: 9dd48ca5134d0e68330646c5d8ccb6af590bfde732c3946696a3d14a02c85d7d  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v1/lifecycle-policy.input.json
standing-activation-review-v1/prepared.sha256:4: 739a4b47f87567f2b6d72e015cc50e052bf5157e9f0c4e8ebe9b491cb8891b62  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v1/publisher-policy.input.json
standing-activation-review-v1/prepared.sha256:5: 5080cbef6c55ba94147f049aa0908ae4ddec1e8407de83fbc63582346aea344b  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v1/reboot-recovery.md
standing-activation-review-v1/prepared.sha256:6: a06462188b044024875d7488b82b4d2112ccdcc95c33fa1e6c1a30957a8f5963  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v1/server-plan.json
standing-activation-review-v1/prepared.sha256:7: 170ee15c195b381f231d35430d376685c94cf5004cf6be5ce1650025ed44d06e  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v1/worker-policy.json
standing-activation-review-v1/prepared.sha256:8: a12d37e4d13325a222068bededc9f722b3fdbc1cdd54324833a9ea9bc9256722  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v1/worker.plist
````

## standing-activation-review-v1/publisher-policy.input.json

SHA256 `739a4b47f87567f2b6d72e015cc50e052bf5157e9f0c4e8ebe9b491cb8891b62`; 1040 bytes.

````text
standing-activation-review-v1/publisher-policy.input.json:1: {
standing-activation-review-v1/publisher-policy.input.json:2:   "id": "org-runtime-publisher-20260920-v1",
standing-activation-review-v1/publisher-policy.input.json:3:   "repository": "rodriveracom/zero-employee",
standing-activation-review-v1/publisher-policy.input.json:4:   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller",
standing-activation-review-v1/publisher-policy.input.json:5:   "base_branch": "main",
standing-activation-review-v1/publisher-policy.input.json:6:   "author_logins": [
standing-activation-review-v1/publisher-policy.input.json:7:     "profrod-principal",
standing-activation-review-v1/publisher-policy.input.json:8:     "matorclawson"
standing-activation-review-v1/publisher-policy.input.json:9:   ],
standing-activation-review-v1/publisher-policy.input.json:10:   "reviewer_logins": [
standing-activation-review-v1/publisher-policy.input.json:11:     "rodriveracom"
standing-activation-review-v1/publisher-policy.input.json:12:   ],
standing-activation-review-v1/publisher-policy.input.json:13:   "branch_prefixes": [
standing-activation-review-v1/publisher-policy.input.json:14:     "principal/",
standing-activation-review-v1/publisher-policy.input.json:15:     "codex/"
standing-activation-review-v1/publisher-policy.input.json:16:   ],
standing-activation-review-v1/publisher-policy.input.json:17:   "paths": [
standing-activation-review-v1/publisher-policy.input.json:18:     "**"
standing-activation-review-v1/publisher-policy.input.json:19:   ],
standing-activation-review-v1/publisher-policy.input.json:20:   "identity": {
standing-activation-review-v1/publisher-policy.input.json:21:     "app_id": "4796237",
standing-activation-review-v1/publisher-policy.input.json:22:     "installation_id": 158299297,
standing-activation-review-v1/publisher-policy.input.json:23:     "slug": "zeo-delivery",
standing-activation-review-v1/publisher-policy.input.json:24:     "api_base_url": "https://api.github.com",
standing-activation-review-v1/publisher-policy.input.json:25:     "expected_integration_id": 4796237
standing-activation-review-v1/publisher-policy.input.json:26:   },
standing-activation-review-v1/publisher-policy.input.json:27:   "keychain_service": "zeo-delivery",
standing-activation-review-v1/publisher-policy.input.json:28:   "keychain_account": "app-4796237",
standing-activation-review-v1/publisher-policy.input.json:29:   "ruleset_id": 21196807,
standing-activation-review-v1/publisher-policy.input.json:30:   "required_checks": [
standing-activation-review-v1/publisher-policy.input.json:31:     "ci/zeo/runtime"
standing-activation-review-v1/publisher-policy.input.json:32:   ],
standing-activation-review-v1/publisher-policy.input.json:33:   "check_publisher_id": 4796237,
standing-activation-review-v1/publisher-policy.input.json:34:   "check_publishers": {
standing-activation-review-v1/publisher-policy.input.json:35:     "ci/zeo/runtime": 4796237
standing-activation-review-v1/publisher-policy.input.json:36:   },
standing-activation-review-v1/publisher-policy.input.json:37:   "bypass_evidence_scope": "delivery_actor",
standing-activation-review-v1/publisher-policy.input.json:38:   "evidence_url": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5750398078",
standing-activation-review-v1/publisher-policy.input.json:39:   "issued_at": null,
standing-activation-review-v1/publisher-policy.input.json:40:   "expires_at": null
standing-activation-review-v1/publisher-policy.input.json:41: }
````

## standing-activation-review-v1/reboot-recovery.md

SHA256 `5080cbef6c55ba94147f049aa0908ae4ddec1e8407de83fbc63582346aea344b`; 1566 bytes.

````text
standing-activation-review-v1/reboot-recovery.md:1: # N7 reboot recovery — explicit manual recovery selected
standing-activation-review-v1/reboot-recovery.md:2: 
standing-activation-review-v1/reboot-recovery.md:3: Volume UUID: `283DC34E-1271-47EF-A696-21AB1555BE35`. Parent UUID: `8A5FA18C-96EE-3D0E-85CB-26CEF0389E85`.
standing-activation-review-v1/reboot-recovery.md:4: 
standing-activation-review-v1/reboot-recovery.md:5: The sparsebundle is not automatically attached on host boot. Admission must remain fail-closed until the same volume is mounted. This manual recovery cost is recorded for SOW02; this procedure does not claim unattended reboot recovery.
standing-activation-review-v1/reboot-recovery.md:6: 
standing-activation-review-v1/reboot-recovery.md:7: 1. Read `diskutil info -plist /Volumes/AIPEMedia1` and require the exact parent UUID above. Require the existing `/Volumes/AIPEMedia1/zeo-org-20260920/venue.sparsebundle`; never recreate it.
standing-activation-review-v1/reboot-recovery.md:8: 2. If `/Volumes/ZeoOrg20260920` is already mounted, verify its exact UUID. If absent, attach only the retained image:
standing-activation-review-v1/reboot-recovery.md:9: 
standing-activation-review-v1/reboot-recovery.md:10: ```sh
standing-activation-review-v1/reboot-recovery.md:11: hdiutil attach -nobrowse /Volumes/AIPEMedia1/zeo-org-20260920/venue.sparsebundle
standing-activation-review-v1/reboot-recovery.md:12: ```
standing-activation-review-v1/reboot-recovery.md:13: 
standing-activation-review-v1/reboot-recovery.md:14: 3. Read `diskutil info -plist /Volumes/ZeoOrg20260920`; require UUID `283DC34E-1271-47EF-A696-21AB1555BE35` before using its Colima home. An unexpected existing mount is a stop, not a reason to detach it or overwrite files.
standing-activation-review-v1/reboot-recovery.md:15: 4. Follow the final reviewed worker/controller recovery block with its qualified binary, immutable policy digest and actual ownership state. Do not manually remove the owner file or substitute a new policy. Recheck clock custody, storage reservations and service identity before enabling scheduling.
standing-activation-review-v1/reboot-recovery.md:16: 5. Preserve recovery evidence on717. Controller startup is held until this runbook is included in the reviewed activation packet. Exact launchd labels are in inert `worker.plist` and `controller.plist`; they have not been bootstrapped.
````

## standing-activation-review-v1/server-plan.json

SHA256 `a06462188b044024875d7488b82b4d2112ccdcc95c33fa1e6c1a30957a8f5963`; 1294 bytes.

````text
standing-activation-review-v1/server-plan.json:1: {
standing-activation-review-v1/server-plan.json:2:   "schema": "zeo.ci-plan/v1",
standing-activation-review-v1/server-plan.json:3:   "id": "org-runtime-server-20260920-v1",
standing-activation-review-v1/server-plan.json:4:   "repository": "rodriveracom/zero-employee",
standing-activation-review-v1/server-plan.json:5:   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller",
standing-activation-review-v1/server-plan.json:6:   "check_name": "ci/zeo/runtime",
standing-activation-review-v1/server-plan.json:7:   "colima": {
standing-activation-review-v1/server-plan.json:8:     "path": "",
standing-activation-review-v1/server-plan.json:9:     "sha256": ""
standing-activation-review-v1/server-plan.json:10:   },
standing-activation-review-v1/server-plan.json:11:   "profile": "",
standing-activation-review-v1/server-plan.json:12:   "worker_binary": "",
standing-activation-review-v1/server-plan.json:13:   "worker_sha256": "0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831",
standing-activation-review-v1/server-plan.json:14:   "image": "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562",
standing-activation-review-v1/server-plan.json:15:   "commands": null,
standing-activation-review-v1/server-plan.json:16:   "timeout_seconds": 7200,
standing-activation-review-v1/server-plan.json:17:   "server": {
standing-activation-review-v1/server-plan.json:18:     "source": {
standing-activation-review-v1/server-plan.json:19:       "pipeline_number": 0,
standing-activation-review-v1/server-plan.json:20:       "target_branch": "main",
standing-activation-review-v1/server-plan.json:21:       "pull_request": 0,
standing-activation-review-v1/server-plan.json:22:       "range_leaf": "runtime-full-go-gate"
standing-activation-review-v1/server-plan.json:23:     },
standing-activation-review-v1/server-plan.json:24:     "credential_file": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token",
standing-activation-review-v1/server-plan.json:25:     "url": "https://mac-mini.tail29b7b0.ts.net:8443",
standing-activation-review-v1/server-plan.json:26:     "repository_id": 2,
standing-activation-review-v1/server-plan.json:27:     "agent_id": 4,
standing-activation-review-v1/server-plan.json:28:     "version": "3.18.1",
standing-activation-review-v1/server-plan.json:29:     "workflow": "runtime-go-v1",
standing-activation-review-v1/server-plan.json:30:     "configuration_sha256": "c8a8f459a31f0e0eef52f07bdbe8ec4e2fb2e4a974659b7633bd1d739c016746",
standing-activation-review-v1/server-plan.json:31:     "base_sha": "6f26535b63460b25665f5b4ea17f1dcd72e05b35",
standing-activation-review-v1/server-plan.json:32:     "event": "push",
standing-activation-review-v1/server-plan.json:33:     "ref": "refs/heads/main",
standing-activation-review-v1/server-plan.json:34:     "required_leaves": [
standing-activation-review-v1/server-plan.json:35:       "git",
standing-activation-review-v1/server-plan.json:36:       "runtime-full-go-gate"
standing-activation-review-v1/server-plan.json:37:     ]
standing-activation-review-v1/server-plan.json:38:   }
standing-activation-review-v1/server-plan.json:39: }
````

## standing-activation-review-v1/worker-policy.json

SHA256 `170ee15c195b381f231d35430d376685c94cf5004cf6be5ce1650025ed44d06e`; 7257 bytes.

````text
standing-activation-review-v1/worker-policy.json:1: {
standing-activation-review-v1/worker-policy.json:2:   "schema": "zeo.worker-admission-policy/v2",
standing-activation-review-v1/worker-policy.json:3:   "id": "org-runtime-worker-20260920-v1",
standing-activation-review-v1/worker-policy.json:4:   "repository": "",
standing-activation-review-v1/worker-policy.json:5:   "repository_id": 0,
standing-activation-review-v1/worker-policy.json:6:   "agent_id": 4,
standing-activation-review-v1/worker-policy.json:7:   "url": "https://mac-mini.tail29b7b0.ts.net:8443",
standing-activation-review-v1/worker-policy.json:8:   "token_file": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token",
standing-activation-review-v1/worker-policy.json:9:   "storage": {
standing-activation-review-v1/worker-policy.json:10:     "colima_home": "/Volumes/ZeoOrg20260920/runtime-ci/colima",
standing-activation-review-v1/worker-policy.json:11:     "mount_point": "/Volumes/ZeoOrg20260920",
standing-activation-review-v1/worker-policy.json:12:     "volume_uuid": "283DC34E-1271-47EF-A696-21AB1555BE35",
standing-activation-review-v1/worker-policy.json:13:     "reserved_bytes": 103079215104,
standing-activation-review-v1/worker-policy.json:14:     "parent_mount_point": "/Volumes/AIPEMedia1",
standing-activation-review-v1/worker-policy.json:15:     "parent_volume_uuid": "8A5FA18C-96EE-3D0E-85CB-26CEF0389E85",
standing-activation-review-v1/worker-policy.json:16:     "parent_reserved_bytes": 171798691840
standing-activation-review-v1/worker-policy.json:17:   },
standing-activation-review-v1/worker-policy.json:18:   "ssh": {
standing-activation-review-v1/worker-policy.json:19:     "path": "/usr/bin/ssh",
standing-activation-review-v1/worker-policy.json:20:     "sha256": "17542914a3fb55e7efeb35a90d594a21c84bf6a4cfe1fc8ddff5606dc2658fc3"
standing-activation-review-v1/worker-policy.json:21:   },
standing-activation-review-v1/worker-policy.json:22:   "ssh_config": {
standing-activation-review-v1/worker-policy.json:23:     "path": "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/wp-linux-org.conf",
standing-activation-review-v1/worker-policy.json:24:     "sha256": "2667d8df29073de09538aed0c4f89ca5688e068dacb0cce2044db4e4bce58ef9"
standing-activation-review-v1/worker-policy.json:25:   },
standing-activation-review-v1/worker-policy.json:26:   "known_hosts": {
standing-activation-review-v1/worker-policy.json:27:     "path": "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/known_hosts",
standing-activation-review-v1/worker-policy.json:28:     "sha256": "f0c84d31755e3f352e633d5dd1633cf0a1c4d9131e70083e4fe7735afc692c2c"
standing-activation-review-v1/worker-policy.json:29:   },
standing-activation-review-v1/worker-policy.json:30:   "control_ssh_config": {
standing-activation-review-v1/worker-policy.json:31:     "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/wp-control.conf",
standing-activation-review-v1/worker-policy.json:32:     "sha256": "f7c8b7189dfc1d793d83cea250d8941dbe8983368af9de25b26c95ca2e86c9c6"
standing-activation-review-v1/worker-policy.json:33:   },
standing-activation-review-v1/worker-policy.json:34:   "control_ssh_host": "lima-colima-wp-control",
standing-activation-review-v1/worker-policy.json:35:   "worker_port_file": "/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/colima-wp-linux-org/ssh.config",
standing-activation-review-v1/worker-policy.json:36:   "control_port_file": "/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config",
standing-activation-review-v1/worker-policy.json:37:   "socket_directory": "/Users/rodbot/.local/share/zeo/org-wps",
standing-activation-review-v1/worker-policy.json:38:   "ssh_host": "lima-colima-wp-linux-org",
standing-activation-review-v1/worker-policy.json:39:   "guest_root": "/home/rodbot.guest/org-worker-20260920",
standing-activation-review-v1/worker-policy.json:40:   "agent_sha256": "0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831",
standing-activation-review-v1/worker-policy.json:41:   "environment_sha256": "b1a5f4bcd537002ba38de862bfce11e6d690ddf7379e33da31d76aaaf8186718",
standing-activation-review-v1/worker-policy.json:42:   "service_sha256": "7d6cf4d1c08b4db89ebc131f2c6e0288b9dad1060f4a612de6c70a7bf41b6db4",
standing-activation-review-v1/worker-policy.json:43:   "firewall_sha256": "778e14356e86b58aa97f8d7d9decf8e39e1d0e321217bd4c2a0d5f03d123a7f0",
standing-activation-review-v1/worker-policy.json:44:   "firewall": [
standing-activation-review-v1/worker-policy.json:45:     {
standing-activation-review-v1/worker-policy.json:46:       "family": "iptables",
standing-activation-review-v1/worker-policy.json:47:       "chain": "ZEO_CI_EGRESS",
standing-activation-review-v1/worker-policy.json:48:       "rules": [
standing-activation-review-v1/worker-policy.json:49:         [
standing-activation-review-v1/worker-policy.json:50:           "-m",
standing-activation-review-v1/worker-policy.json:51:           "conntrack",
standing-activation-review-v1/worker-policy.json:52:           "--ctstate",
standing-activation-review-v1/worker-policy.json:53:           "RELATED,ESTABLISHED",
standing-activation-review-v1/worker-policy.json:54:           "-j",
standing-activation-review-v1/worker-policy.json:55:           "RETURN"
standing-activation-review-v1/worker-policy.json:56:         ],
standing-activation-review-v1/worker-policy.json:57:         [
standing-activation-review-v1/worker-policy.json:58:           "-d",
standing-activation-review-v1/worker-policy.json:59:           "192.168.5.3/32",
standing-activation-review-v1/worker-policy.json:60:           "-p",
standing-activation-review-v1/worker-policy.json:61:           "udp",
standing-activation-review-v1/worker-policy.json:62:           "-m",
standing-activation-review-v1/worker-policy.json:63:           "udp",
standing-activation-review-v1/worker-policy.json:64:           "--dport",
standing-activation-review-v1/worker-policy.json:65:           "53",
standing-activation-review-v1/worker-policy.json:66:           "-j",
standing-activation-review-v1/worker-policy.json:67:           "RETURN"
standing-activation-review-v1/worker-policy.json:68:         ],
standing-activation-review-v1/worker-policy.json:69:         [
standing-activation-review-v1/worker-policy.json:70:           "-d",
standing-activation-review-v1/worker-policy.json:71:           "192.168.5.3/32",
standing-activation-review-v1/worker-policy.json:72:           "-p",
standing-activation-review-v1/worker-policy.json:73:           "tcp",
standing-activation-review-v1/worker-policy.json:74:           "-m",
standing-activation-review-v1/worker-policy.json:75:           "tcp",
standing-activation-review-v1/worker-policy.json:76:           "--dport",
standing-activation-review-v1/worker-policy.json:77:           "53",
standing-activation-review-v1/worker-policy.json:78:           "-j",
standing-activation-review-v1/worker-policy.json:79:           "RETURN"
standing-activation-review-v1/worker-policy.json:80:         ],
standing-activation-review-v1/worker-policy.json:81:         [
standing-activation-review-v1/worker-policy.json:82:           "-d",
standing-activation-review-v1/worker-policy.json:83:           "0.0.0.0/8",
standing-activation-review-v1/worker-policy.json:84:           "-j",
standing-activation-review-v1/worker-policy.json:85:           "REJECT",
standing-activation-review-v1/worker-policy.json:86:           "--reject-with",
standing-activation-review-v1/worker-policy.json:87:           "icmp-port-unreachable"
standing-activation-review-v1/worker-policy.json:88:         ],
standing-activation-review-v1/worker-policy.json:89:         [
standing-activation-review-v1/worker-policy.json:90:           "-d",
standing-activation-review-v1/worker-policy.json:91:           "10.0.0.0/8",
standing-activation-review-v1/worker-policy.json:92:           "-j",
standing-activation-review-v1/worker-policy.json:93:           "REJECT",
standing-activation-review-v1/worker-policy.json:94:           "--reject-with",
standing-activation-review-v1/worker-policy.json:95:           "icmp-port-unreachable"
standing-activation-review-v1/worker-policy.json:96:         ],
standing-activation-review-v1/worker-policy.json:97:         [
standing-activation-review-v1/worker-policy.json:98:           "-d",
standing-activation-review-v1/worker-policy.json:99:           "100.64.0.0/10",
standing-activation-review-v1/worker-policy.json:100:           "-j",
standing-activation-review-v1/worker-policy.json:101:           "REJECT",
standing-activation-review-v1/worker-policy.json:102:           "--reject-with",
standing-activation-review-v1/worker-policy.json:103:           "icmp-port-unreachable"
standing-activation-review-v1/worker-policy.json:104:         ],
standing-activation-review-v1/worker-policy.json:105:         [
standing-activation-review-v1/worker-policy.json:106:           "-d",
standing-activation-review-v1/worker-policy.json:107:           "127.0.0.0/8",
standing-activation-review-v1/worker-policy.json:108:           "-j",
standing-activation-review-v1/worker-policy.json:109:           "REJECT",
standing-activation-review-v1/worker-policy.json:110:           "--reject-with",
standing-activation-review-v1/worker-policy.json:111:           "icmp-port-unreachable"
standing-activation-review-v1/worker-policy.json:112:         ],
standing-activation-review-v1/worker-policy.json:113:         [
standing-activation-review-v1/worker-policy.json:114:           "-d",
standing-activation-review-v1/worker-policy.json:115:           "169.254.0.0/16",
standing-activation-review-v1/worker-policy.json:116:           "-j",
standing-activation-review-v1/worker-policy.json:117:           "REJECT",
standing-activation-review-v1/worker-policy.json:118:           "--reject-with",
standing-activation-review-v1/worker-policy.json:119:           "icmp-port-unreachable"
standing-activation-review-v1/worker-policy.json:120:         ],
standing-activation-review-v1/worker-policy.json:121:         [
standing-activation-review-v1/worker-policy.json:122:           "-d",
standing-activation-review-v1/worker-policy.json:123:           "172.16.0.0/12",
standing-activation-review-v1/worker-policy.json:124:           "-j",
standing-activation-review-v1/worker-policy.json:125:           "REJECT",
standing-activation-review-v1/worker-policy.json:126:           "--reject-with",
standing-activation-review-v1/worker-policy.json:127:           "icmp-port-unreachable"
standing-activation-review-v1/worker-policy.json:128:         ],
standing-activation-review-v1/worker-policy.json:129:         [
standing-activation-review-v1/worker-policy.json:130:           "-d",
standing-activation-review-v1/worker-policy.json:131:           "192.168.0.0/16",
standing-activation-review-v1/worker-policy.json:132:           "-j",
standing-activation-review-v1/worker-policy.json:133:           "REJECT",
standing-activation-review-v1/worker-policy.json:134:           "--reject-with",
standing-activation-review-v1/worker-policy.json:135:           "icmp-port-unreachable"
standing-activation-review-v1/worker-policy.json:136:         ],
standing-activation-review-v1/worker-policy.json:137:         [
standing-activation-review-v1/worker-policy.json:138:           "-d",
standing-activation-review-v1/worker-policy.json:139:           "224.0.0.0/4",
standing-activation-review-v1/worker-policy.json:140:           "-j",
standing-activation-review-v1/worker-policy.json:141:           "REJECT",
standing-activation-review-v1/worker-policy.json:142:           "--reject-with",
standing-activation-review-v1/worker-policy.json:143:           "icmp-port-unreachable"
standing-activation-review-v1/worker-policy.json:144:         ],
standing-activation-review-v1/worker-policy.json:145:         [
standing-activation-review-v1/worker-policy.json:146:           "-j",
standing-activation-review-v1/worker-policy.json:147:           "RETURN"
standing-activation-review-v1/worker-policy.json:148:         ]
standing-activation-review-v1/worker-policy.json:149:       ]
standing-activation-review-v1/worker-policy.json:150:     },
standing-activation-review-v1/worker-policy.json:151:     {
standing-activation-review-v1/worker-policy.json:152:       "family": "iptables",
standing-activation-review-v1/worker-policy.json:153:       "chain": "DOCKER-USER",
standing-activation-review-v1/worker-policy.json:154:       "rules": [
standing-activation-review-v1/worker-policy.json:155:         [
standing-activation-review-v1/worker-policy.json:156:           "-i",
standing-activation-review-v1/worker-policy.json:157:           "br+",
standing-activation-review-v1/worker-policy.json:158:           "-j",
standing-activation-review-v1/worker-policy.json:159:           "ZEO_CI_EGRESS"
standing-activation-review-v1/worker-policy.json:160:         ],
standing-activation-review-v1/worker-policy.json:161:         [
standing-activation-review-v1/worker-policy.json:162:           "-i",
standing-activation-review-v1/worker-policy.json:163:           "docker0",
standing-activation-review-v1/worker-policy.json:164:           "-j",
standing-activation-review-v1/worker-policy.json:165:           "ZEO_CI_EGRESS"
standing-activation-review-v1/worker-policy.json:166:         ]
standing-activation-review-v1/worker-policy.json:167:       ]
standing-activation-review-v1/worker-policy.json:168:     },
standing-activation-review-v1/worker-policy.json:169:     {
standing-activation-review-v1/worker-policy.json:170:       "family": "iptables",
standing-activation-review-v1/worker-policy.json:171:       "chain": "INPUT",
standing-activation-review-v1/worker-policy.json:172:       "rules": [
standing-activation-review-v1/worker-policy.json:173:         [
standing-activation-review-v1/worker-policy.json:174:           "-d",
standing-activation-review-v1/worker-policy.json:175:           "192.168.5.3/32",
standing-activation-review-v1/worker-policy.json:176:           "-i",
standing-activation-review-v1/worker-policy.json:177:           "br+",
standing-activation-review-v1/worker-policy.json:178:           "-p",
standing-activation-review-v1/worker-policy.json:179:           "tcp",
standing-activation-review-v1/worker-policy.json:180:           "-m",
standing-activation-review-v1/worker-policy.json:181:           "tcp",
standing-activation-review-v1/worker-policy.json:182:           "--dport",
standing-activation-review-v1/worker-policy.json:183:           "53",
standing-activation-review-v1/worker-policy.json:184:           "-j",
standing-activation-review-v1/worker-policy.json:185:           "ACCEPT"
standing-activation-review-v1/worker-policy.json:186:         ],
standing-activation-review-v1/worker-policy.json:187:         [
standing-activation-review-v1/worker-policy.json:188:           "-d",
standing-activation-review-v1/worker-policy.json:189:           "192.168.5.3/32",
standing-activation-review-v1/worker-policy.json:190:           "-i",
standing-activation-review-v1/worker-policy.json:191:           "br+",
standing-activation-review-v1/worker-policy.json:192:           "-p",
standing-activation-review-v1/worker-policy.json:193:           "udp",
standing-activation-review-v1/worker-policy.json:194:           "-m",
standing-activation-review-v1/worker-policy.json:195:           "udp",
standing-activation-review-v1/worker-policy.json:196:           "--dport",
standing-activation-review-v1/worker-policy.json:197:           "53",
standing-activation-review-v1/worker-policy.json:198:           "-j",
standing-activation-review-v1/worker-policy.json:199:           "ACCEPT"
standing-activation-review-v1/worker-policy.json:200:         ],
standing-activation-review-v1/worker-policy.json:201:         [
standing-activation-review-v1/worker-policy.json:202:           "-d",
standing-activation-review-v1/worker-policy.json:203:           "192.168.5.3/32",
standing-activation-review-v1/worker-policy.json:204:           "-i",
standing-activation-review-v1/worker-policy.json:205:           "docker0",
standing-activation-review-v1/worker-policy.json:206:           "-p",
standing-activation-review-v1/worker-policy.json:207:           "tcp",
standing-activation-review-v1/worker-policy.json:208:           "-m",
standing-activation-review-v1/worker-policy.json:209:           "tcp",
standing-activation-review-v1/worker-policy.json:210:           "--dport",
standing-activation-review-v1/worker-policy.json:211:           "53",
standing-activation-review-v1/worker-policy.json:212:           "-j",
standing-activation-review-v1/worker-policy.json:213:           "ACCEPT"
standing-activation-review-v1/worker-policy.json:214:         ],
standing-activation-review-v1/worker-policy.json:215:         [
standing-activation-review-v1/worker-policy.json:216:           "-d",
standing-activation-review-v1/worker-policy.json:217:           "192.168.5.3/32",
standing-activation-review-v1/worker-policy.json:218:           "-i",
standing-activation-review-v1/worker-policy.json:219:           "docker0",
standing-activation-review-v1/worker-policy.json:220:           "-p",
standing-activation-review-v1/worker-policy.json:221:           "udp",
standing-activation-review-v1/worker-policy.json:222:           "-m",
standing-activation-review-v1/worker-policy.json:223:           "udp",
standing-activation-review-v1/worker-policy.json:224:           "--dport",
standing-activation-review-v1/worker-policy.json:225:           "53",
standing-activation-review-v1/worker-policy.json:226:           "-j",
standing-activation-review-v1/worker-policy.json:227:           "ACCEPT"
standing-activation-review-v1/worker-policy.json:228:         ],
standing-activation-review-v1/worker-policy.json:229:         [
standing-activation-review-v1/worker-policy.json:230:           "-i",
standing-activation-review-v1/worker-policy.json:231:           "br+",
standing-activation-review-v1/worker-policy.json:232:           "-j",
standing-activation-review-v1/worker-policy.json:233:           "REJECT",
standing-activation-review-v1/worker-policy.json:234:           "--reject-with",
standing-activation-review-v1/worker-policy.json:235:           "icmp-port-unreachable"
standing-activation-review-v1/worker-policy.json:236:         ],
standing-activation-review-v1/worker-policy.json:237:         [
standing-activation-review-v1/worker-policy.json:238:           "-i",
standing-activation-review-v1/worker-policy.json:239:           "docker0",
standing-activation-review-v1/worker-policy.json:240:           "-j",
standing-activation-review-v1/worker-policy.json:241:           "REJECT",
standing-activation-review-v1/worker-policy.json:242:           "--reject-with",
standing-activation-review-v1/worker-policy.json:243:           "icmp-port-unreachable"
standing-activation-review-v1/worker-policy.json:244:         ]
standing-activation-review-v1/worker-policy.json:245:       ]
standing-activation-review-v1/worker-policy.json:246:     },
standing-activation-review-v1/worker-policy.json:247:     {
standing-activation-review-v1/worker-policy.json:248:       "family": "ip6tables",
standing-activation-review-v1/worker-policy.json:249:       "chain": "INPUT",
standing-activation-review-v1/worker-policy.json:250:       "rules": [
standing-activation-review-v1/worker-policy.json:251:         [
standing-activation-review-v1/worker-policy.json:252:           "-i",
standing-activation-review-v1/worker-policy.json:253:           "br+",
standing-activation-review-v1/worker-policy.json:254:           "-j",
standing-activation-review-v1/worker-policy.json:255:           "REJECT",
standing-activation-review-v1/worker-policy.json:256:           "--reject-with",
standing-activation-review-v1/worker-policy.json:257:           "icmp6-port-unreachable"
standing-activation-review-v1/worker-policy.json:258:         ],
standing-activation-review-v1/worker-policy.json:259:         [
standing-activation-review-v1/worker-policy.json:260:           "-i",
standing-activation-review-v1/worker-policy.json:261:           "docker0",
standing-activation-review-v1/worker-policy.json:262:           "-j",
standing-activation-review-v1/worker-policy.json:263:           "REJECT",
standing-activation-review-v1/worker-policy.json:264:           "--reject-with",
standing-activation-review-v1/worker-policy.json:265:           "icmp6-port-unreachable"
standing-activation-review-v1/worker-policy.json:266:         ]
standing-activation-review-v1/worker-policy.json:267:       ]
standing-activation-review-v1/worker-policy.json:268:     },
standing-activation-review-v1/worker-policy.json:269:     {
standing-activation-review-v1/worker-policy.json:270:       "family": "ip6tables",
standing-activation-review-v1/worker-policy.json:271:       "chain": "FORWARD",
standing-activation-review-v1/worker-policy.json:272:       "rules": [
standing-activation-review-v1/worker-policy.json:273:         [
standing-activation-review-v1/worker-policy.json:274:           "-i",
standing-activation-review-v1/worker-policy.json:275:           "br+",
standing-activation-review-v1/worker-policy.json:276:           "-j",
standing-activation-review-v1/worker-policy.json:277:           "REJECT",
standing-activation-review-v1/worker-policy.json:278:           "--reject-with",
standing-activation-review-v1/worker-policy.json:279:           "icmp6-port-unreachable"
standing-activation-review-v1/worker-policy.json:280:         ],
standing-activation-review-v1/worker-policy.json:281:         [
standing-activation-review-v1/worker-policy.json:282:           "-i",
standing-activation-review-v1/worker-policy.json:283:           "docker0",
standing-activation-review-v1/worker-policy.json:284:           "-j",
standing-activation-review-v1/worker-policy.json:285:           "REJECT",
standing-activation-review-v1/worker-policy.json:286:           "--reject-with",
standing-activation-review-v1/worker-policy.json:287:           "icmp6-port-unreachable"
standing-activation-review-v1/worker-policy.json:288:         ]
standing-activation-review-v1/worker-policy.json:289:       ]
standing-activation-review-v1/worker-policy.json:290:     }
standing-activation-review-v1/worker-policy.json:291:   ],
standing-activation-review-v1/worker-policy.json:292:   "labels": "platform=linux/arm64,!pool=zeo-org-20260920,repo=*",
standing-activation-review-v1/worker-policy.json:293:   "memory_bytes": 1610612736,
standing-activation-review-v1/worker-policy.json:294:   "cpu_quota": 150000,
standing-activation-review-v1/worker-policy.json:295:   "proxy_port": 49102,
standing-activation-review-v1/worker-policy.json:296:   "control_port": 49103,
standing-activation-review-v1/worker-policy.json:297:   "control_remote_port": 49000,
standing-activation-review-v1/worker-policy.json:298:   "worker_port": 49101,
standing-activation-review-v1/worker-policy.json:299:   "repositories": [
standing-activation-review-v1/worker-policy.json:300:     {
standing-activation-review-v1/worker-policy.json:301:       "repository": "rodriveracom/org-zeroemployeeorg",
standing-activation-review-v1/worker-policy.json:302:       "repository_id": 3
standing-activation-review-v1/worker-policy.json:303:     },
standing-activation-review-v1/worker-policy.json:304:     {
standing-activation-review-v1/worker-policy.json:305:       "repository": "rodriveracom/zero-employee",
standing-activation-review-v1/worker-policy.json:306:       "repository_id": 2
standing-activation-review-v1/worker-policy.json:307:     }
standing-activation-review-v1/worker-policy.json:308:   ],
standing-activation-review-v1/worker-policy.json:309:   "control_port_source_root": "/Volumes/ZeoCI20260914/runtime-ci/colima"
standing-activation-review-v1/worker-policy.json:310: }
````

## standing-activation-review-v1/worker.plist

SHA256 `a12d37e4d13325a222068bededc9f722b3fdbc1cdd54324833a9ea9bc9256722`; 1553 bytes.

````text
standing-activation-review-v1/worker.plist:1: <?xml version="1.0" encoding="UTF-8"?>
standing-activation-review-v1/worker.plist:2: <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
standing-activation-review-v1/worker.plist:3: <plist version="1.0">
standing-activation-review-v1/worker.plist:4: <dict>
standing-activation-review-v1/worker.plist:5: 	<key>EnvironmentVariables</key>
standing-activation-review-v1/worker.plist:6: 	<dict>
standing-activation-review-v1/worker.plist:7: 		<key>HOME</key>
standing-activation-review-v1/worker.plist:8: 		<string>/Users/rodbot</string>
standing-activation-review-v1/worker.plist:9: 		<key>LC_ALL</key>
standing-activation-review-v1/worker.plist:10: 		<string>C</string>
standing-activation-review-v1/worker.plist:11: 		<key>PATH</key>
standing-activation-review-v1/worker.plist:12: 		<string>/usr/bin:/bin:/usr/sbin:/sbin</string>
standing-activation-review-v1/worker.plist:13: 	</dict>
standing-activation-review-v1/worker.plist:14: 	<key>ExitTimeOut</key>
standing-activation-review-v1/worker.plist:15: 	<integer>40</integer>
standing-activation-review-v1/worker.plist:16: 	<key>KeepAlive</key>
standing-activation-review-v1/worker.plist:17: 	<dict>
standing-activation-review-v1/worker.plist:18: 		<key>SuccessfulExit</key>
standing-activation-review-v1/worker.plist:19: 		<false/>
standing-activation-review-v1/worker.plist:20: 	</dict>
standing-activation-review-v1/worker.plist:21: 	<key>Label</key>
standing-activation-review-v1/worker.plist:22: 	<string>org.zeroemployee.zeo.ci.worker.org.20260920</string>
standing-activation-review-v1/worker.plist:23: 	<key>LowPriorityIO</key>
standing-activation-review-v1/worker.plist:24: 	<true/>
standing-activation-review-v1/worker.plist:25: 	<key>ProcessType</key>
standing-activation-review-v1/worker.plist:26: 	<string>Background</string>
standing-activation-review-v1/worker.plist:27: 	<key>ProgramArguments</key>
standing-activation-review-v1/worker.plist:28: 	<array>
standing-activation-review-v1/worker.plist:29: 		<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64</string>
standing-activation-review-v1/worker.plist:30: 		<string>ci</string>
standing-activation-review-v1/worker.plist:31: 		<string>worker</string>
standing-activation-review-v1/worker.plist:32: 		<string>serve</string>
standing-activation-review-v1/worker.plist:33: 		<string>--runtime-root</string>
standing-activation-review-v1/worker.plist:34: 		<string>/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920</string>
standing-activation-review-v1/worker.plist:35: 		<string>--plan</string>
standing-activation-review-v1/worker.plist:36: 		<string>org-runtime-worker-20260920-v1</string>
standing-activation-review-v1/worker.plist:37: 		<string>--resting-exit</string>
standing-activation-review-v1/worker.plist:38: 	</array>
standing-activation-review-v1/worker.plist:39: 	<key>RunAtLoad</key>
standing-activation-review-v1/worker.plist:40: 	<true/>
standing-activation-review-v1/worker.plist:41: 	<key>StandardErrorPath</key>
standing-activation-review-v1/worker.plist:42: 	<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stderr</string>
standing-activation-review-v1/worker.plist:43: 	<key>StandardOutPath</key>
standing-activation-review-v1/worker.plist:44: 	<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stdout</string>
standing-activation-review-v1/worker.plist:45: 	<key>ThrottleInterval</key>
standing-activation-review-v1/worker.plist:46: 	<integer>10</integer>
standing-activation-review-v1/worker.plist:47: </dict>
standing-activation-review-v1/worker.plist:48: </plist>
````

## started.json

SHA256 `66940a1e7fc2fb44e9f1d7365646fb676ac006e7877b228d968a0b0d7c579adb`; 151 bytes.

````text
started.json:1: {"started_at": "2026-09-20T15:27:10.675551+00:00", "ruling": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5750725022"}
````

## transfer-execution.log

SHA256 `051a548211fa3f8505e663d1aec1301859c7c32ebb4eab04537d198184e8b96a`; 92 bytes.

````text
transfer-execution.log:1: Image ID preserved: sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562
````

## transfer-idle-v2.sh

SHA256 `be34903384dd3ed802e5ab088c373ae7a180cf2038773231f5d509383d26e30e`; 2745 bytes.

````text
transfer-idle-v2.sh:1: #!/bin/bash
transfer-idle-v2.sh:2: set -Eeuo pipefail
transfer-idle-v2.sh:3: umask 077
transfer-idle-v2.sh:4: P=/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920
transfer-idle-v2.sh:5: C=/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima
transfer-idle-v2.sh:6: IMAGE=sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562
transfer-idle-v2.sh:7: DONOR=/Volumes/ZeoCI20260914/runtime-ci/colima
transfer-idle-v2.sh:8: TARGET=/Volumes/ZeoOrg20260920/runtime-ci/colima
transfer-idle-v2.sh:9: # No donor service, claim, file, container or credential mutation.
transfer-idle-v2.sh:10: env COLIMA_HOME="$DONOR" "$C" ssh --profile wp-linux-canary -- sh -c 'test -z "$(docker ps -q)"'
transfer-idle-v2.sh:11: env COLIMA_HOME="$DONOR" "$C" ssh --profile wp-linux-canary -- docker ps --format '{{.ID}} {{.Image}} {{.Names}} {{.Status}}' > "$P/donor-before.txt"
transfer-idle-v2.sh:12: mkdir "$P/image-transfer-claim"
transfer-idle-v2.sh:13: env COLIMA_HOME="$DONOR" "$C" ssh --profile wp-linux-canary -- docker image inspect "$IMAGE" > "$P/image-before.json"
transfer-idle-v2.sh:14: env COLIMA_HOME="$DONOR" "$C" ssh --profile wp-linux-canary -- sh -c 'set -eu; test -z "$(docker ps -q)"; if command -v ionice >/dev/null 2>&1; then exec nice -n 19 ionice -c3 docker save sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562; else exec nice -n 19 docker save sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562; fi' > "$P/runtime-image.tar"
transfer-idle-v2.sh:15: env COLIMA_HOME="$DONOR" "$C" ssh --profile wp-linux-canary -- docker ps --format '{{.ID}} {{.Image}} {{.Names}} {{.Status}}' > "$P/donor-after.txt"
transfer-idle-v2.sh:16: shasum -a 256 "$P/runtime-image.tar" > "$P/image-archive.sha256"
transfer-idle-v2.sh:17: env COLIMA_HOME="$TARGET" "$C" ssh --profile wp-linux-org -- sh -c 'set -eu; test "$(systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0; test -z "$(docker ps -q)"; umask 077; set -C; cat > /home/rodbot.guest/org-worker-20260920/runtime-image.tar; sha256sum /home/rodbot.guest/org-worker-20260920/runtime-image.tar' < "$P/runtime-image.tar" > "$P/image-guest-before.sha256"
transfer-idle-v2.sh:18: test "$(awk '{print $1}' "$P/image-archive.sha256")" = "$(awk '{print $1}' "$P/image-guest-before.sha256")"
transfer-idle-v2.sh:19: env COLIMA_HOME="$TARGET" "$C" ssh --profile wp-linux-org -- docker load -i /home/rodbot.guest/org-worker-20260920/runtime-image.tar > "$P/image-load.txt"
transfer-idle-v2.sh:20: env COLIMA_HOME="$TARGET" "$C" ssh --profile wp-linux-org -- sha256sum /home/rodbot.guest/org-worker-20260920/runtime-image.tar > "$P/image-guest-after.sha256"
transfer-idle-v2.sh:21: test "$(awk '{print $1}' "$P/image-archive.sha256")" = "$(awk '{print $1}' "$P/image-guest-after.sha256")"
transfer-idle-v2.sh:22: env COLIMA_HOME="$TARGET" "$C" ssh --profile wp-linux-org -- docker image inspect "$IMAGE" > "$P/image-after.json"
transfer-idle-v2.sh:23: python3 - "$P" <<'CHECK'
transfer-idle-v2.sh:24: import json,sys
transfer-idle-v2.sh:25: from pathlib import Path
transfer-idle-v2.sh:26: p=Path(sys.argv[1]);a=json.loads((p/'image-before.json').read_text());b=json.loads((p/'image-after.json').read_text())
transfer-idle-v2.sh:27: assert len(a)==len(b)==1 and a[0]['Id']==b[0]['Id']
transfer-idle-v2.sh:28: print('Image ID preserved:',b[0]['Id'])
transfer-idle-v2.sh:29: CHECK
````

## worker-cli-source.txt

SHA256 `f6e81afd888affc865446b57c981218e8ab350c8b7f3d6e21acf93bcd9b3e057`; 2265 bytes.

````text
worker-cli-source.txt:1: package main
worker-cli-source.txt:2: 
worker-cli-source.txt:3: import (
worker-cli-source.txt:4: 	"context"
worker-cli-source.txt:5: 	"errors"
worker-cli-source.txt:6: 	"flag"
worker-cli-source.txt:7: 	"os"
worker-cli-source.txt:8: 	"os/signal"
worker-cli-source.txt:9: 	"syscall"
worker-cli-source.txt:10: 
worker-cli-source.txt:11: 	"github.com/zeroemployeeorg/zero-employee/internal/localci"
worker-cli-source.txt:12: )
worker-cli-source.txt:13: 
worker-cli-source.txt:14: func workerCICommand(args []string) error {
worker-cli-source.txt:15: 	if len(args) == 0 {
worker-cli-source.txt:16: 		return errors.New("usage: zeo ci worker <install|serve|reconcile|transition> --runtime-root ROOT --plan ID")
worker-cli-source.txt:17: 	}
worker-cli-source.txt:18: 	f := flag.NewFlagSet("ci worker", flag.ContinueOnError)
worker-cli-source.txt:19: 	root := f.String("runtime-root", "", "private host runtime root")
worker-cli-source.txt:20: 	id := f.String("plan", "", "installed worker policy ID")
worker-cli-source.txt:21: 	next := f.String("next", "", "transition: already-installed incoming worker policy ID")
worker-cli-source.txt:22: 	file := f.String("file", "", "private worker policy for installation")
worker-cli-source.txt:23: 	migrateLabels := f.Bool("migrate-labels", false, "transition: atomically migrate the pinned guest labels and authenticate while paused")
worker-cli-source.txt:24: 	restingExit := f.Bool("resting-exit", false, "serve: report BLOCKED and exit normally so a service manager does not retry a missing prerequisite")
worker-cli-source.txt:25: 	if err := f.Parse(args[1:]); err != nil {
worker-cli-source.txt:26: 		return err
worker-cli-source.txt:27: 	}
worker-cli-source.txt:28: 	if f.NArg() != 0 || *root == "" {
worker-cli-source.txt:29: 		return errors.New("ci.worker_options_invalid")
worker-cli-source.txt:30: 	}
worker-cli-source.txt:31: 	if (*restingExit && args[0] != "serve") || (*migrateLabels && args[0] != "transition") {
worker-cli-source.txt:32: 		return errors.New("ci.worker_options_invalid")
worker-cli-source.txt:33: 	}
worker-cli-source.txt:34: 	if (*next != "") != (args[0] == "transition") {
worker-cli-source.txt:35: 		return errors.New("ci.worker_options_invalid")
worker-cli-source.txt:36: 	}
worker-cli-source.txt:37: 	s := localci.Store{Root: *root}
worker-cli-source.txt:38: 	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
worker-cli-source.txt:39: 	defer cancel()
worker-cli-source.txt:40: 	switch args[0] {
worker-cli-source.txt:41: 	case "install":
worker-cli-source.txt:42: 		var p localci.WorkerPolicy
worker-cli-source.txt:43: 		if err := readSingleJSON(*file, &p); err != nil {
worker-cli-source.txt:44: 			return err
worker-cli-source.txt:45: 		}
worker-cli-source.txt:46: 		if err := s.InstallWorker(p); err != nil {
worker-cli-source.txt:47: 			return err
worker-cli-source.txt:48: 		}
worker-cli-source.txt:49: 		return writeBufferedJSON(map[string]string{"id": p.ID, "state": "CONFIGURED", "policy_digest": localci.Digest(p)})
worker-cli-source.txt:50: 	case "serve":
worker-cli-source.txt:51: 		err := s.ServeWorker(ctx, *id)
worker-cli-source.txt:52: 		if err != nil && *restingExit {
worker-cli-source.txt:53: 			return writeBufferedJSON(map[string]string{"state": "BLOCKED", "reason": err.Error(), "plan_id": *id})
worker-cli-source.txt:54: 		}
worker-cli-source.txt:55: 		return err
worker-cli-source.txt:56: 	case "reconcile":
worker-cli-source.txt:57: 		return s.ReconcileWorker(ctx, *id)
worker-cli-source.txt:58: 	case "transition":
worker-cli-source.txt:59: 		if *migrateLabels {
worker-cli-source.txt:60: 			return s.TransitionWorkerLabels(ctx, *id, *next)
worker-cli-source.txt:61: 		}
worker-cli-source.txt:62: 		return s.TransitionWorker(ctx, *id, *next)
worker-cli-source.txt:63: 	default:
worker-cli-source.txt:64: 		return errors.New("ci.worker_command_invalid")
worker-cli-source.txt:65: 	}
worker-cli-source.txt:66: }
````

```text
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145
git status --short
(no output)
```
