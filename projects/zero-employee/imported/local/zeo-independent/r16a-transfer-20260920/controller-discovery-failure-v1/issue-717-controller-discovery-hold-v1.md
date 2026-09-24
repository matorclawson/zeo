# Controller Act7 parked: one stale PR aborts discovery

Operator bootstrapped controller in standing-activation-review-v3/controller-preflight-4100930997. Independent readback: controller stdout BLOCKED ci.github_source_observation_changed; launchd not running, exit0; runtime held record persists same reason. No401/authfailure observed. No App check or successful attestation claimed.

GitHub reads under contributor credentials (NOT claimed to be the App's response bytes): PR132 head58d06c7aed009c90b3fdf3458827a10d5e42e2a1, basemain6f26535b63460b25665f5b4ea17f1dcd72e05b35. PR131 head8305fd3cd3a5dfa47e7385b75e4c9531bc43f132, basemain df65a6c714497e45f1b7b7ed8f25824173de0caa. Both open/non-draft/in-repository, admitted authors and prefixes. Current main6f26535b. Thus PR131 is the independently observed candidate whose base mismatches current target; attributing the exact App response to it is an inference, not retained App HTTP evidence.

Qualified source: internal/delivery/server_lifecycle.go:214-246 serverCandidates returns the whole discovery error at230-231 for any admitted candidate with mismatched base. No candidate processing occurs until discovery succeeds. internal/delivery/server_trigger.go:38 also calls serverCandidates for the explicit --pull request, so that path is not a workaround. No futile request was invoked and no trigger claim consumed. Existing held record must not be removed manually; RetryServerLifecycle is the supported reset after root-cause resolution, and operator restarts the controller.

Fresh worker readiness still passes independently under v3: pipeline47/workflow118 assignedagent4, fullgate observed, workerENABLED, freshheartbeat, positivecapacity. No repeated worker activation, no PR131 edit/draft/closure, no policy narrowing, no controller retry, no source change, no bootstrap revocation, no ruleset change, no manual App publication.

Proposed narrow correction for review: treat an observed stale candidate as a per-candidate BLOCKED result instead of aborting validPR132/main discovery; preserve source equality and exact-head validation at dispatch/publication, and retain failures for GitHub transport/auth failures. For explicit --pull requests, validate the requested candidate without making unrelated PRs prerequisites. Qualification should cover stale131+valid132+main, stale requested PR refusal, and transport/auth fail-closed. This is a proposal, not implemented or qualified. An alternative requires the authorized owner ofPR131 to reconcile it, not this session mutating unrelated work to make CI run.

Request elder ruling on this smallest runtime correction/qualification path or existing admitted alternative. Existing authority expires2026-10-20T16:18:36Z; five-bootstrap deadline2026-10-03T00:00:00Z remains after standing attestation. SOW01 not shipped. DuckTyper untouched. Operator's exact-head GitHub review remains separate.

## Evidence 1: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/controller-discovery-failure-v1/RESULT.md

SHA256 `b1de51b19ac0ee2987742d05671108fa415075092d00517f7a61bfcb10456902`

```text
0001: # Controller Act7 parked: one stale PR aborts discovery
0002: 
0003: Operator bootstrapped controller in standing-activation-review-v3/controller-preflight-4100930997. Independent readback: controller stdout BLOCKED ci.github_source_observation_changed; launchd not running, exit0; runtime held record persists same reason. No401/authfailure observed. No App check or successful attestation claimed.
0004: 
0005: GitHub reads under contributor credentials (NOT claimed to be the App's response bytes): PR132 head58d06c7aed009c90b3fdf3458827a10d5e42e2a1, basemain6f26535b63460b25665f5b4ea17f1dcd72e05b35. PR131 head8305fd3cd3a5dfa47e7385b75e4c9531bc43f132, basemain df65a6c714497e45f1b7b7ed8f25824173de0caa. Both open/non-draft/in-repository, admitted authors and prefixes. Current main6f26535b. Thus PR131 is the independently observed candidate whose base mismatches current target; attributing the exact App response to it is an inference, not retained App HTTP evidence.
0006: 
0007: Qualified source: internal/delivery/server_lifecycle.go:214-246 serverCandidates returns the whole discovery error at230-231 for any admitted candidate with mismatched base. No candidate processing occurs until discovery succeeds. internal/delivery/server_trigger.go:38 also calls serverCandidates for the explicit --pull request, so that path is not a workaround. No futile request was invoked and no trigger claim consumed. Existing held record must not be removed manually; RetryServerLifecycle is the supported reset after root-cause resolution, and operator restarts the controller.
0008: 
0009: Fresh worker readiness still passes independently under v3: pipeline47/workflow118 assignedagent4, fullgate observed, workerENABLED, freshheartbeat, positivecapacity. No repeated worker activation, no PR131 edit/draft/closure, no policy narrowing, no controller retry, no source change, no bootstrap revocation, no ruleset change, no manual App publication.
0010: 
0011: Proposed narrow correction for review: treat an observed stale candidate as a per-candidate BLOCKED result instead of aborting validPR132/main discovery; preserve source equality and exact-head validation at dispatch/publication, and retain failures for GitHub transport/auth failures. For explicit --pull requests, validate the requested candidate without making unrelated PRs prerequisites. Qualification should cover stale131+valid132+main, stale requested PR refusal, and transport/auth fail-closed. This is a proposal, not implemented or qualified. An alternative requires the authorized owner ofPR131 to reconcile it, not this session mutating unrelated work to make CI run.
0012: 
0013: Request elder ruling on this smallest runtime correction/qualification path or existing admitted alternative. Existing authority expires2026-10-20T16:18:36Z; five-bootstrap deadline2026-10-03T00:00:00Z remains after standing attestation. SOW01 not shipped. DuckTyper untouched. Operator's exact-head GitHub review remains separate.
```

## Evidence 2: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/controller-discovery-failure-v1/controller-launchd.txt

SHA256 `39e375c3603018b1471cd1e46bf226c7fa39e3492ca1c8d3932de996d4d8218b`

```text
0001: gui/501/org.zeroemployee.zeo.ci.controller.org.20260920 = {
0002: 	active count = 0
0003: 	path = /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/controller.plist
0004: 	type = LaunchAgent
0005: 	state = not running
0006: 
0007: 	program = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0008: 	arguments = {
0009: 		/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0010: 		ci
0011: 		server
0012: 		serve
0013: 		--runtime-root
0014: 		/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime
0015: 		--policy
0016: 		org-runtime-production-20260920-v1
0017: 		--interval
0018: 		60
0019: 	}
0020: 
0021: 	stdout path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/controller.stdout
0022: 	stderr path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/controller.stderr
0023: 	inherited environment = {
0024: 		SSH_AUTH_SOCK => /var/run/com.apple.launchd.5C0gZxZZYQ/Listeners
0025: 	}
0026: 
0027: 	default environment = {
0028: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
0029: 	}
0030: 
0031: 	environment = {
0032: 		OSLogRateLimit => 64
0033: 		PATH => /opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
0034: 		LC_ALL => C
0035: 		HOME => /Users/rodbot
0036: 		XPC_SERVICE_NAME => org.zeroemployee.zeo.ci.controller.org.20260920
0037: 	}
0038: 
0039: 	domain = gui/501 [100037]
0040: 	asid = 100037
0041: 	minimum runtime = 15
0042: 	exit timeout = 40
0043: 	runs = 1
0044: 	last exit code = 0
0045: 
0046: 	semaphores = {
0047: 		successful exit => 0
0048: 	}
0049: 
0050: 	resource coalition = {
0051: 		ID = 286611
0052: 		type = resource
0053: 		state = active
0054: 		active count = 1
0055: 		name = org.zeroemployee.zeo.ci.controller.org.20260920
0056: 	}
0057: 
0058: 	jetsam coalition = {
0059: 		ID = 286612
0060: 		type = jetsam
0061: 		state = active
0062: 		active count = 1
0063: 		name = org.zeroemployee.zeo.ci.controller.org.20260920
0064: 	}
0065: 
0066: 	spawn type = daemon (3)
0067: 	jetsam priority = 40
0068: 	jetsam memory limit (active) = (unlimited)
0069: 	jetsam memory limit (inactive) = (unlimited)
0070: 	jetsamproperties category = daemon
0071: 	jetsam thread limit = 32
0072: 	cpumon = default
0073: 
0074: 	properties = runatload | inferred program
0075: }
```

## Evidence 3: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/controller-discovery-failure-v1/controller.stderr

SHA256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`

```text
0001: 
```

## Evidence 4: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/controller-discovery-failure-v1/controller.stdout

SHA256 `80dc59392f279e6dd6d6f1b9ccfb88dc18f2a1efff1b85b844b1f8391ec17030`

```text
0001: {"policy_id":"org-runtime-production-20260920-v1","reason":"ci.github_source_observation_changed","state":"BLOCKED"}
```

## Evidence 5: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/controller-discovery-failure-v1/held.json

SHA256 `811586c87874bacd3ce19a60bcabb06bbb775664130195baac4bdd981e944438`

```text
0001: {"reason":"ci.github_source_observation_changed","state":"BLOCKED"}
```

## Evidence 6: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/controller-discovery-failure-v1/main-ref.json

SHA256 `66bc0404cb81c3b76f427fe29d6266c2d67f2bf26d395babd0410bbff991c5c9`

```text
0001: {"ref":"refs/heads/main","node_id":"REF_kwDOTyiKva9yZWZzL2hlYWRzL21haW4","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/main","object":{"sha":"6f26535b63460b25665f5b4ea17f1dcd72e05b35","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/6f26535b63460b25665f5b4ea17f1dcd72e05b35"}}
```

## Evidence 7: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/controller-discovery-failure-v1/pack.go

SHA256 `42c4f807bd92d7cbd4cc5bebcc4216e3eae127439361133d34826bd8e70f940b`

```text
0001: package main
0002: import("bytes";"crypto/sha256";"encoding/json";"fmt";"io/fs";"os";"path/filepath";"strings")
0003: func main(){p:="/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/controller-discovery-failure-v1";v3:="/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3";source:="/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller";var out bytes.Buffer;b,e:=os.ReadFile(p+"/RESULT.md");if e!=nil{panic(e)};out.Write(b);var files []string;for _,dir:=range []string{p,v3+"/controller-preflight-4100930997",v3+"/readiness-1707749820"}{err:=filepath.WalkDir(dir,func(path string,d fs.DirEntry,err error)error{if err!=nil{return err};if !d.IsDir()&&!strings.HasPrefix(d.Name(),"issue-717-")&&d.Name()!="process-context.txt"{files=append(files,path)};return nil});if err!=nil{panic(err)}};for _,n:=range []string{"internal/delivery/server_lifecycle.go","internal/delivery/server_trigger.go","internal/delivery/server_source.go","cmd/zeo/ci_server.go"}{files=append(files,source+"/"+n)};for i,f:=range files{b,e:=os.ReadFile(f);if e!=nil{panic(e)};fmt.Fprintf(&out,"\n## Evidence %d: %s\n\nSHA256 `%x`\n\n```text\n",i+1,f,sha256.Sum256(b));for j,line:=range strings.Split(strings.TrimSuffix(string(b),"\n"),"\n"){fmt.Fprintf(&out,"%04d: %s\n",j+1,line)};out.WriteString("```\n")};name:=p+"/issue-717-controller-discovery-hold-v1.md";if e=os.WriteFile(name,out.Bytes(),0600);e!=nil{panic(e)};m:=map[string]any{"bytes":out.Len(),"sha256":fmt.Sprintf("%x",sha256.Sum256(out.Bytes()))};b,_=json.Marshal(m);fmt.Println(string(b))}
```

## Evidence 8: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/controller-discovery-failure-v1/pr131.json

SHA256 `b4fcd7c54a9f99abb7424c4277d5e9f6057b8f1ef08f49dd8754ae211f6c88eb`

```text
0001: {"base":{"ref":"main","sha":"df65a6c714497e45f1b7b7ed8f25824173de0caa"},"draft":false,"head":{"ref":"principal/sow43-delivery-20260916","repo":{"full_name":"rodriveracom/zero-employee"},"sha":"8305fd3cd3a5dfa47e7385b75e4c9531bc43f132"},"merged":false,"number":131,"state":"open","user":{"login":"profrod-principal"}}
```

## Evidence 9: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/controller-discovery-failure-v1/pr132.json

SHA256 `2abcfa1751726e85d843e1db0039c0af80488009f4718b804e2baeda3bfc6749`

```text
0001: {"base":{"ref":"main","sha":"6f26535b63460b25665f5b4ea17f1dcd72e05b35"},"draft":false,"head":{"ref":"principal/ducktyper-ci-bounds-20260919","repo":{"full_name":"rodriveracom/zero-employee"},"sha":"58d06c7aed009c90b3fdf3458827a10d5e42e2a1"},"merged":false,"number":132,"state":"open","user":{"login":"profrod-principal"}}
```

## Evidence 10: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/controller-preflight-4100930997/binding-verified.txt

SHA256 `705dbb4faa1cb01edd7925e26e3105bac4b6cd67115dbd79af469ef68d379ea2`

```text
0001: publisher and lifecycle match 645e7bca0adbdf8fa61b4870e6d25cffb44bf6a67b20bff0ec73b61d6f579603
```

## Evidence 11: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/controller-preflight-4100930997/bootstrap.txt

SHA256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`

```text
0001: 
```

## Evidence 12: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/controller-preflight-4100930997/clock.txt

SHA256 `a1b2807442e16b365374bda2d704283526c6afade69a1d99b9b75ef79f5108f5`

```text
0001: Clock-setting capability remains absent from lima-guestagent
0002:        Server: 91.189.91.157 (ntp.ubuntu.com)
0003: Poll interval: 34min 8s (min: 32s; max 34min 8s)
0004:          Leap: normal
0005:       Version: 4
0006:       Stratum: 2
0007:     Reference: 84A36001
0008:     Precision: 1us (-24)
0009: Root distance: 22.071ms (max: 5s)
0010:        Offset: -47.702ms
0011:         Delay: 113.993ms
0012:        Jitter: 78.466ms
0013:  Packet count: 13
0014:     Frequency: +1.182ppm
```

## Evidence 13: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/controller-preflight-4100930997/controller-before.txt

SHA256 `2cfb4afd3f2135cf7a506dd827495334f472be0f65ac6bb3172b6d08e0abafda`

```text
0001: Bad request.
0002: Could not find service "org.zeroemployee.zeo.ci.controller.org.20260920" in domain for user gui: 501
```

## Evidence 14: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/controller-preflight-4100930997/fresh-readiness.txt

SHA256 `6e57a55feecbb1fa4ad07307d4a08d74e0272492ae321b743caaf2dfcef0005e`

```text
0001: READINESS-07 PASSED pipeline 47 workflow 118 Evidence /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/readiness-715780963
```

## Evidence 15: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/controller-preflight-4100930997/image.json

SHA256 `5854aa4c1e805deddd8bcb2228cadbaa03a6969bbc7cce115fc75a863e2076be`

```text
0001: [
0002:     {
0003:         "Id": "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562",
0004:         "RepoTags": [],
0005:         "RepoDigests": [],
0006:         "Comment": "buildkit.dockerfile.v0",
0007:         "Created": "2026-09-14T15:12:13.143088081+01:00",
0008:         "Config": {
0009:             "User": "0:0",
0010:             "Env": [
0011:                 "PATH=/go/bin:/usr/local/go/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
0012:                 "GOLANG_VERSION=1.27.0",
0013:                 "GOTOOLCHAIN=local",
0014:                 "GOPATH=/go",
0015:                 "HOME=/opt/zeo-home",
0016:                 "GOCACHE=/opt/zeo-home/cache",
0017:                 "GOMODCACHE=/opt/zeo-home/mod",
0018:                 "ZEO=/opt/zeo-tools/zeo",
0019:                 "ZEO_RUNTIME_SOURCE=/opt/zeo-runtime"
0020:             ],
0021:             "Cmd": [
0022:                 "bash"
0023:             ],
0024:             "WorkingDir": "/woodpecker/src"
0025:         },
0026:         "Architecture": "arm64",
0027:         "Os": "linux",
0028:         "Size": 770484828,
0029:         "RootFS": {
0030:             "Type": "layers",
0031:             "Layers": [
0032:                 "sha256:ded5352e1593266510db9635d858232746801f4579439d3b7f9ae8da2b2bcd25",
0033:                 "sha256:9d897f560191c6878a8f8478cf0712796beaa6960f1d5fd63765c64d877496f7",
0034:                 "sha256:8b3ebe83732d60708c6694818d8456597ccb651bb94af1a7a5201b27e1b8d6a0",
0035:                 "sha256:57f82a12028428c3d52b7fb556433ddba62d809c24b18e3b8dfb322ea2d23d2d",
0036:                 "sha256:0ae06d04d543a33390ec8f5f261bf3c84d22472593e3e31097f97479a1ac9549",
0037:                 "sha256:1c71a8800a8d4b8a6d9b052ba08800e138ea7193a0a510fa3e22b8be0e9d0679",
0038:                 "sha256:5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef",
0039:                 "sha256:d814ee1a967f8b93c78f967a8914df99a01ecfc817b533dcecd42c0f9e40e149",
0040:                 "sha256:9ba264661f7b533bb8e0245eb01d9ed9ff59dfe4c9194027963c1ec9525e246f",
0041:                 "sha256:4e07d95255143a462da2babb4d76dca11f4718ae630ef71198fb24111eb454bb",
0042:                 "sha256:2210f8ef650b84bef67169251caedc5fab9aaa252c3b988faac39f00719b4597",
0043:                 "sha256:ed46a4b35349e51d9a4ada3b1a089094af397672773e6f9cc0cf4b16d0008107",
0044:                 "sha256:dd4933518d4c165a3b7f602f0019edeeff2ba7f3e09ba9f46810cfd04b5e3b0e",
0045:                 "sha256:bbaa325cb5a979ad10460b07ee32500ea19e72b1c1884ed70ed3389bdba10178",
0046:                 "sha256:8242d7339ea9f8acfcb7675d03166ca82bd328bbddb1dbae85a431f7a39dea3a",
0047:                 "sha256:8da890b67eeb2ccaa628a0c8cb05ca6608cda12aa56306593367698516143a5b",
0048:                 "sha256:200b194b675f18eaf20370ac56c3dc7ff4d493941b516df64d5bdc159d2a9639",
0049:                 "sha256:5c60b88654788468a0526b6b08f90c34f3924c07b98d518a4846c5cbb7f09f9f",
0050:                 "sha256:c7d1ab822b61ac1eb8235ea7898687016e15b63a9f1de3619aea261e45b47f17",
0051:                 "sha256:300dd7069ae6072cc33d10b0c49e2ffb2cb569c487975e934ff5eb0897b5907d",
0052:                 "sha256:5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef",
0053:                 "sha256:1d23c90f2893f2b95b76c5522437ed23a7d6c8aa5f00b75678e653866089f6c6",
0054:                 "sha256:e846b52e4ed2226f65687713b8d1fdfdd489bd291c000fcb03f4785ca9ec5147",
0055:                 "sha256:14c8b88a1cb4d96a35324fa4dd3d6b84135ea96dbfba92006015e3225ee2d437",
0056:                 "sha256:293dc2b115514e243582d5726dec1e52f933404094a9e19c8b2638ef996692d3",
0057:                 "sha256:5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef",
0058:                 "sha256:f70b263e08781fba9f91b0c7ec8bfe3a6d6b5715a14547c7d6b76c1dda34a723",
0059:                 "sha256:5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef"
0060:             ]
0061:         },
0062:         "Metadata": {
0063:             "LastTagTime": "2026-09-20T15:29:21.516129092Z"
0064:         },
0065:         "Descriptor": {
0066:             "mediaType": "application/vnd.oci.image.index.v1+json",
0067:             "digest": "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562",
0068:             "size": 856
0069:         }
0070:     }
0071: ]
```

## Evidence 16: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/controller-preflight-4100930997/launchd-readback.txt

SHA256 `6de577382ad394c784ead31861e0354c7aea28429903545bcf8c1065fb74015a`

```text
0001: gui/501/org.zeroemployee.zeo.ci.controller.org.20260920 = {
0002: 	active count = 1
0003: 	path = /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/controller.plist
0004: 	type = LaunchAgent
0005: 	state = xpcproxy
0006: 
0007: 	program = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0008: 	arguments = {
0009: 		/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0010: 		ci
0011: 		server
0012: 		serve
0013: 		--runtime-root
0014: 		/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime
0015: 		--policy
0016: 		org-runtime-production-20260920-v1
0017: 		--interval
0018: 		60
0019: 	}
0020: 
0021: 	stdout path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/controller.stdout
0022: 	stderr path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/controller.stderr
0023: 	inherited environment = {
0024: 		SSH_AUTH_SOCK => /var/run/com.apple.launchd.5C0gZxZZYQ/Listeners
0025: 	}
0026: 
0027: 	default environment = {
0028: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
0029: 	}
0030: 
0031: 	environment = {
0032: 		OSLogRateLimit => 64
0033: 		PATH => /opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
0034: 		LC_ALL => C
0035: 		HOME => /Users/rodbot
0036: 		XPC_SERVICE_NAME => org.zeroemployee.zeo.ci.controller.org.20260920
0037: 	}
0038: 
0039: 	domain = gui/501 [100037]
0040: 	asid = 100037
0041: 	minimum runtime = 15
0042: 	exit timeout = 40
0043: 	runs = 1
0044: 	pid = 2078
0045: 	immediate reason = speculative
0046: 	forks = 0
0047: 	execs = 0
0048: 	initialized = 0
0049: 	trampolined = 0
0050: 	started suspended = 0
0051: 	proxy started suspended = 0
0052: 	checked allocations = 0 (queried = 0)
0053: 	checked allocations reason = no host
0054: 	checked allocations flags = 0x0
0055: 	last exit code = (never exited)
0056: 
0057: 	semaphores = {
0058: 		successful exit => 0
0059: 	}
0060: 
0061: 	resource coalition = {
0062: 		ID = 286611
0063: 		type = resource
0064: 		state = active
0065: 		active count = 1
0066: 		name = org.zeroemployee.zeo.ci.controller.org.20260920
0067: 	}
0068: 
0069: 	jetsam coalition = {
0070: 		ID = 286612
0071: 		type = jetsam
0072: 		state = active
0073: 		active count = 1
0074: 		name = org.zeroemployee.zeo.ci.controller.org.20260920
0075: 	}
0076: 
0077: 	spawn type = daemon (3)
0078: 	jetsam priority = 40
0079: 	jetsam memory limit (active) = (unlimited)
0080: 	jetsam memory limit (inactive) = (unlimited)
0081: 	jetsamproperties category = daemon
0082: 	jetsam thread limit = 32
0083: 	cpumon = default
0084: 
0085: 	properties = runatload | inferred program
0086: }
```

## Evidence 17: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/controller-preflight-4100930997/uuid.txt

SHA256 `17af33c71bbdbf2ed211d6637c5e1ab7b5514c8b8bf40f67167c7c655c6ab89d`

```text
0001: 283DC34E-1271-47EF-A696-21AB1555BE35
```

## Evidence 18: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/controller-preflight-4100930997/volume.plist

SHA256 `8aaa03bd2b0918e5583b9b88281e7d93af2e85ae637f3b9fc8e4e0661eea6c44`

```text
0001: <?xml version="1.0" encoding="UTF-8"?>
0002: <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
0003: <plist version="1.0">
0004: <dict>
0005: 	<key>APFSContainerFree</key>
0006: 	<integer>197194559488</integer>
0007: 	<key>APFSContainerReference</key>
0008: 	<string>disk12</string>
0009: 	<key>APFSContainerSize</key>
0010: 	<integer>206158430208</integer>
0011: 	<key>APFSPhysicalStores</key>
0012: 	<array>
0013: 		<dict>
0014: 			<key>APFSPhysicalStore</key>
0015: 			<string>disk11s2</string>
0016: 		</dict>
0017: 	</array>
0018: 	<key>APFSSnapshot</key>
0019: 	<false/>
0020: 	<key>Bootable</key>
0021: 	<true/>
0022: 	<key>BusProtocol</key>
0023: 	<string>Disk Image</string>
0024: 	<key>CanBeMadeBootable</key>
0025: 	<false/>
0026: 	<key>CanBeMadeBootableRequiresDestroy</key>
0027: 	<false/>
0028: 	<key>CapacityInUse</key>
0029: 	<integer>8830230528</integer>
0030: 	<key>Content</key>
0031: 	<string>41504653-0000-11AA-AA11-00306543ECAC</string>
0032: 	<key>DeviceBlockSize</key>
0033: 	<integer>4096</integer>
0034: 	<key>DeviceIdentifier</key>
0035: 	<string>disk12s1</string>
0036: 	<key>DeviceNode</key>
0037: 	<string>/dev/disk12s1</string>
0038: 	<key>DeviceTreePath</key>
0039: 	<string>IODeviceTree:/</string>
0040: 	<key>DiskUUID</key>
0041: 	<string>283DC34E-1271-47EF-A696-21AB1555BE35</string>
0042: 	<key>Ejectable</key>
0043: 	<true/>
0044: 	<key>EjectableMediaAutomaticUnderSoftwareControl</key>
0045: 	<true/>
0046: 	<key>EjectableOnly</key>
0047: 	<true/>
0048: 	<key>Encryption</key>
0049: 	<false/>
0050: 	<key>EncryptionThisVolumeProper</key>
0051: 	<false/>
0052: 	<key>FileVault</key>
0053: 	<false/>
0054: 	<key>FilesystemName</key>
0055: 	<string>APFS</string>
0056: 	<key>FilesystemType</key>
0057: 	<string>apfs</string>
0058: 	<key>FilesystemUserVisibleName</key>
0059: 	<string>APFS</string>
0060: 	<key>FreeSpace</key>
0061: 	<integer>0</integer>
0062: 	<key>GlobalPermissionsEnabled</key>
0063: 	<false/>
0064: 	<key>IOKitSize</key>
0065: 	<integer>206158430208</integer>
0066: 	<key>IORegistryEntryName</key>
0067: 	<string>ZeoOrg20260920</string>
0068: 	<key>Internal</key>
0069: 	<false/>
0070: 	<key>Locked</key>
0071: 	<false/>
0072: 	<key>MediaName</key>
0073: 	<string></string>
0074: 	<key>MediaType</key>
0075: 	<string>Generic</string>
0076: 	<key>MountPoint</key>
0077: 	<string>/Volumes/ZeoOrg20260920</string>
0078: 	<key>OSInternalMedia</key>
0079: 	<false/>
0080: 	<key>ParentWholeDisk</key>
0081: 	<string>disk12</string>
0082: 	<key>PartitionMapPartition</key>
0083: 	<false/>
0084: 	<key>RAIDMaster</key>
0085: 	<false/>
0086: 	<key>RAIDSlice</key>
0087: 	<false/>
0088: 	<key>Removable</key>
0089: 	<true/>
0090: 	<key>RemovableMedia</key>
0091: 	<true/>
0092: 	<key>RemovableMediaOrExternalDevice</key>
0093: 	<true/>
0094: 	<key>SMARTDeviceSpecificKeysMayVaryNotGuaranteed</key>
0095: 	<dict/>
0096: 	<key>SMARTStatus</key>
0097: 	<string>Not Supported</string>
0098: 	<key>Sealed</key>
0099: 	<string>No</string>
0100: 	<key>Size</key>
0101: 	<integer>206158430208</integer>
0102: 	<key>SupportsGlobalPermissionsDisable</key>
0103: 	<true/>
0104: 	<key>SystemImage</key>
0105: 	<false/>
0106: 	<key>TotalSize</key>
0107: 	<integer>206158430208</integer>
0108: 	<key>VolumeAllocationBlockSize</key>
0109: 	<integer>4096</integer>
0110: 	<key>VolumeName</key>
0111: 	<string>ZeoOrg20260920</string>
0112: 	<key>VolumeSize</key>
0113: 	<integer>0</integer>
0114: 	<key>VolumeUUID</key>
0115: 	<string>283DC34E-1271-47EF-A696-21AB1555BE35</string>
0116: 	<key>WholeDisk</key>
0117: 	<false/>
0118: 	<key>Writable</key>
0119: 	<true/>
0120: 	<key>WritableMedia</key>
0121: 	<true/>
0122: 	<key>WritableVolume</key>
0123: 	<true/>
0124: </dict>
0125: </plist>
```

## Evidence 19: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/readiness-1707749820/agent4.json

SHA256 `20e0758e6a63c052f8be8ace030fc52081ff54a0bc7941b7d1f577f32439f2cd`

```text
0001: {
0002:   "backend": "docker",
0003:   "capacity": 1,
0004:   "custom_labels": {
0005:     "!pool": "zeo-org-20260920",
0006:     "platform": "linux/arm64",
0007:     "repo": "*"
0008:   },
0009:   "id": 4,
0010:   "last_contact": 1789939270,
0011:   "no_schedule": false,
0012:   "platform": "linux/arm64",
0013:   "version": "3.18.1"
0014: }
```

## Evidence 20: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/readiness-1707749820/capacity.json

SHA256 `8f36ef81c97b15f6b7ed0c7c0f5b447468916716d1f56f2729388462a11bb809`

```text
0001: [
0002:   {
0003:     "floor": 41231686042,
0004:     "free": 197193969664,
0005:     "margin": 52883068518,
0006:     "path": "/Volumes/ZeoOrg20260920",
0007:     "reserve": 103079215104
0008:   },
0009:   {
0010:     "floor": 200040454554,
0011:     "free": 623223996416,
0012:     "margin": 251384850022,
0013:     "path": "/Volumes/AIPEMedia1",
0014:     "reserve": 171798691840
0015:   }
0016: ]
```

## Evidence 21: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/readiness-1707749820/gate-logs.json

SHA256 `f46b9f4d94b650103c85a96f9410667c212a86acd0ebc9960f2dd007bccd8598`

```text
0001: [{"id":130950,"step_id":481,"time":0,"line":0,"data":"KyB0ZXN0ICIkKGdpdCByZXYtcGFyc2UgSEVBRCkiID0gIiRDSV9DT01NSVRfU0hBIg==","type":0},{"id":130951,"step_id":481,"time":0,"line":1,"data":"KyB0ZXN0ICEgLWUgL3Zhci9ydW4vZG9ja2VyLnNvY2s=","type":0},{"id":130952,"step_id":481,"time":0,"line":2,"data":"KyB0ZXN0ICEgLWUgL1VzZXJz","type":0},{"id":130953,"step_id":481,"time":0,"line":3,"data":"KyB0ZXN0IC16ICIi","type":0},{"id":130954,"step_id":481,"time":0,"line":4,"data":"KyBjaG93biAtUiA2NTUzNDo2NTUzNCAu","type":0},{"id":130955,"step_id":481,"time":0,"line":5,"data":"KyBzdSAtcyAvYmluL2Jhc2ggbm9ib2R5IC1jICdzZXQgLWV1byBwaXBlZmFpbDsgdGVzdCAiJChpZCAtdSkiIC1uZSAwOyBleHBvcnQgSE9NRT0vb3B0L3plby1ob21lIEdPQ0FDSEU9L29wdC96ZW8taG9tZS9jYWNoZSBHT01PRENBQ0hFPS9vcHQvemVvLWhvbWUvbW9kOyBleHBvcnQgR09UT09MQ0hBSU49bG9jYWwgR09NQVhQUk9DUz0yIEdPRkxBR1M9LXA9MjsgaWYgdGVzdCAiJENJX0NPTU1JVF9SRUYiID0gcmVmcy9oZWFkcy9tYWluOyB0aGVu","type":0},{"id":130956,"step_id":481,"time":0,"line":6,"data":"ICBSRUxFQVNFX0JBU0U9JChnaXQgcmV2LXBhcnNlIEhFQUReMSk7","type":0},{"id":130957,"step_id":481,"time":0,"line":7,"data":"ZWxpZiB0ZXN0ICIkQ0lfUElQRUxJTkVfRVZFTlQiID0gbWFudWFsOyB0aGVu","type":0},{"id":130958,"step_id":481,"time":0,"line":8,"data":"ICBSRUxFQVNFX0JBU0U9JChnaXQgcmV2LXBhcnNlIC0tdmVyaWZ5ICIkWkVPX0dPVkVSTkFOQ0VfQkFTRV57Y29tbWl0fSIpOw==","type":0},{"id":130959,"step_id":481,"time":0,"line":9,"data":"ZWxzZQ==","type":0},{"id":130960,"step_id":481,"time":0,"line":10,"data":"ICBSRUxFQVNFX0JBU0U9JChnaXQgcmV2LXBhcnNlIHJlZnMvcmVtb3Rlcy9vcmlnaW4vbWFpbik7","type":0},{"id":130961,"step_id":481,"time":0,"line":11,"data":"Zmk7IGV4cG9ydCBSRUxFQVNFX0JBU0U7IHByaW50ZiAiWkVPX0dPVkVSTkFOQ0VfUkFOR0UgJXMgJXM=","type":0},{"id":130962,"step_id":481,"time":0,"line":12,"data":"IiAiJFJFTEVBU0VfQkFTRSIgIiRDSV9DT01NSVRfU0hBIjsgbWFrZSB2ZXJpZnk7IHByaW50ZiAibWFrZSB2ZXJpZnkgR1JFRU46IGV2ZXJ5IGNvbmZpZ3VyZWQgR28gY29ycHVzIGdhdGUgcGFzc2Vk","type":0},{"id":130963,"step_id":481,"time":0,"line":13,"data":"Iic=","type":0},{"id":130964,"step_id":481,"time":0,"line":14,"data":"WkVPX0dPVkVSTkFOQ0VfUkFOR0UgYWE1OWUwNDQwOTYzZTA5ZTY2Nzg0YmFmNTNkMjg1YzFmZTEzYjM2ZCA2ZjI2NTM1YjYzNDYwYjI1NjY1ZjViNGVhMTdmMWRjZDcyZTA1YjM1","type":0},{"id":130965,"step_id":481,"time":8,"line":15,"data":"cHJvamVjdCByZWdpc3RyeSB2YWxpZA==","type":0},{"id":130966,"step_id":481,"time":8,"line":16,"data":"ICB6ZW8tcnVudGltZTogQUNUSVZFICh2ZXJpZnktcnVudGltZSwgdmVyaWZ5LXByb2plY3RzKQ==","type":0},{"id":130967,"step_id":481,"time":8,"line":17,"data":"ICB6ZW8tYXBwOiBQTEFOTkVEICh2ZXJpZnktYXBwKQ==","type":0},{"id":130968,"step_id":481,"time":8,"line":18,"data":"G1szNG1SdW5uaW5nIEdvIFVuaXQgMSBnYXRlLi4uGyhCG1tt","type":0},{"id":130969,"step_id":481,"time":88,"line":19,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8JMzcuMDU3cw==","type":0},{"id":130970,"step_id":481,"time":88,"line":20,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tYXBwLXN1cHBvcnQJMS4wMTJz","type":0},{"id":130971,"step_id":481,"time":88,"line":21,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tYXJjaGl2ZS1hdWRpdAkxLjAwOHM=","type":0},{"id":130972,"step_id":481,"time":88,"line":22,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tYm9vdHN0cmFwCTEuMDE1cw==","type":0},{"id":130973,"step_id":481,"time":88,"line":23,"data":"PyAgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tY2ktZ3Vlc3QJW25vIHRlc3QgZmlsZXNd","type":0},{"id":130974,"step_id":481,"time":88,"line":24,"data":"PyAgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tY2ktcG9saWN5LW1pcnJvcglbbm8gdGVzdCBmaWxlc10=","type":0},{"id":130975,"step_id":481,"time":88,"line":25,"data":"PyAgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tY2ktcG9saWN5LXJlbGVhc2UJW25vIHRlc3QgZmlsZXNd","type":0},{"id":130976,"step_id":481,"time":88,"line":26,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tY3V0b3ZlcgkxLjA2NHM=","type":0},{"id":130977,"step_id":481,"time":88,"line":27,"data":"PyAgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tbmF0aXZlLWNvbnRyb2xsZXIJW25vIHRlc3QgZmlsZXNd","type":0},{"id":130978,"step_id":481,"time":88,"line":28,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tbmF0aXZlLXJ1bm5lcgkxLjAxOHM=","type":0},{"id":130979,"step_id":481,"time":88,"line":29,"data":"PyAgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tb3JnLWdvdmVybmFuY2UJW25vIHRlc3QgZmlsZXNd","type":0},{"id":130980,"step_id":481,"time":88,"line":30,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tcmVsZWFzZS1zdXBwb3J0CTEuMDIxcw==","type":0},{"id":130981,"step_id":481,"time":88,"line":31,"data":"PyAgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tcmVwby1jaGVjawlbbm8gdGVzdCBmaWxlc10=","type":0},{"id":130982,"step_id":481,"time":88,"line":32,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NvbnRyYWN0cwkxLjIyNnM=","type":0},{"id":130983,"step_id":481,"time":88,"line":33,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2FyY2hpdmVhdWRpdAkxLjMyOHM=","type":0},{"id":130984,"step_id":481,"time":88,"line":34,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2F1dGhvcmluZwkyLjI1NXM=","type":0},{"id":130985,"step_id":481,"time":88,"line":35,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2F1dGhvcml0eWdhdGUJNy41NzNz","type":0},{"id":130986,"step_id":481,"time":88,"line":36,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2F1dGhvcml6YXRpb24JMS4yMjVz","type":0},{"id":130987,"step_id":481,"time":88,"line":37,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2F1dG9ub215CTEuMDM2cw==","type":0},{"id":130988,"step_id":481,"time":89,"line":38,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2Jvb3RzdHJhcHRvb2xzCTExLjU4NXM=","type":0},{"id":130989,"step_id":481,"time":94,"line":39,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2JvdW5kZWR0b29sCTUuODMwcw==","type":0},{"id":130990,"step_id":481,"time":94,"line":40,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2J1aWxkaWRlbnRpdHkJMS4wMDdz","type":0},{"id":130991,"step_id":481,"time":94,"line":41,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NhcGFiaWxpdGllcwkxLjAxMHM=","type":0},{"id":130992,"step_id":481,"time":94,"line":42,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NpcG9saWN5Z2F0ZQkxLjczM3M=","type":0},{"id":130993,"step_id":481,"time":94,"line":43,"data":"PyAgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NpcG9saWN5Z2F0ZS90ZXN0Zml4dHVyZXMJW25vIHRlc3QgZmlsZXNd","type":0},{"id":130994,"step_id":481,"time":141,"line":44,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NpcG9saWN5bWlycm9yCTQ3LjMxMnM=","type":0},{"id":130995,"step_id":481,"time":141,"line":45,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NpcG9saWN5cmVsZWFzZQk0Ljc3NnM=","type":0},{"id":130996,"step_id":481,"time":141,"line":46,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NpdXNhZ2UJMS4wMTlz","type":0},{"id":130997,"step_id":481,"time":141,"line":47,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NvbnNvbGVnZW9tZXRyeQkxLjA2N3M=","type":0},{"id":130998,"step_id":481,"time":141,"line":48,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NvbnNvbGV2aWV3CTYuMTA4cw==","type":0},{"id":130999,"step_id":481,"time":141,"line":49,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NvbnRleHRsZWRnZXIJMS4wNjNz","type":0},{"id":131000,"step_id":481,"time":141,"line":50,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NvcnB1cwkxLjUyOXM=","type":0},{"id":131001,"step_id":481,"time":141,"line":51,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NvcnB1c211dGF0aW9uCTIuMjc2cw==","type":0},{"id":131002,"step_id":481,"time":141,"line":52,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2N1c3RvZGlhbnJlY292ZXJ5CTE1LjI4NHM=","type":0},{"id":131003,"step_id":481,"time":142,"line":53,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2RlbGl2ZXJ5CTYuOTY3cw==","type":0},{"id":131004,"step_id":481,"time":142,"line":54,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2RvY3RyaW5lY2hlY2sJMS4wMjdz","type":0},{"id":131005,"step_id":481,"time":143,"line":55,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2RvbWFpbgkxLjAxNXM=","type":0},{"id":131006,"step_id":481,"time":143,"line":56,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2V2aWRlbmNlbWFwCTEuMDE0cw==","type":0},{"id":131007,"step_id":481,"time":147,"line":57,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2dvdmVybmFuY2UJMi45NDdz","type":0},{"id":131008,"step_id":481,"time":147,"line":58,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2d1ZXN0Y2xlYW51cAkxLjA0OHM=","type":0},{"id":131009,"step_id":481,"time":147,"line":59,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2luZmVyZW5jZWFkYXB0ZXIJMS4wOTlz","type":0},{"id":131010,"step_id":481,"time":147,"line":60,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2xlZ2FjeXF1ZXJ5CTEuMDA1cw==","type":0},{"id":131011,"step_id":481,"time":209,"line":61,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2xpZmVjeWNsZQk1OS4wMDlz","type":0},{"id":131012,"step_id":481,"time":209,"line":62,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2xvY2FsY2kJNC40NDhz","type":0},{"id":131013,"step_id":481,"time":209,"line":63,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL21jcAkxLjA2NHM=","type":0},{"id":131014,"step_id":481,"time":209,"line":64,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL21lZXRpbmdzCTEuNDgxcw==","type":0},{"id":131015,"step_id":481,"time":209,"line":65,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL21lbW9yeQkxLjAwNnM=","type":0},{"id":131016,"step_id":481,"time":209,"line":66,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL21pZ3JhdGUJNDguMzg3cw==","type":0},{"id":131017,"step_id":481,"time":347,"line":67,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL21vbmV5CTEzOC42ODNz","type":0},{"id":131018,"step_id":481,"time":347,"line":68,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL25hdGl2ZWNpCTMuMTEwcw==","type":0},{"id":131019,"step_id":481,"time":347,"line":69,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL25hdGl2ZWNvbnRyb2xsZXIJMi42NzZz","type":0},{"id":131020,"step_id":481,"time":347,"line":70,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL25hdGl2ZWNvdXJpZXIJMTMuMjQ5cw==","type":0},{"id":131021,"step_id":481,"time":347,"line":71,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL29wZXJhdG9yCTIuMTE4cw==","type":0},{"id":131022,"step_id":481,"time":347,"line":72,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL29wZXJhdG9yaW50ZXJhY3Rpb24JMS4xNTFz","type":0},{"id":131023,"step_id":481,"time":347,"line":73,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL29yZ2FuaXphdGlvbgkzLjM2MXM=","type":0},{"id":131024,"step_id":481,"time":347,"line":74,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL29yZ2JyaWVmY2hlY2sJMS4wNDdz","type":0},{"id":131025,"step_id":481,"time":347,"line":75,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL29yZ2dvdmVybmFuY2UJMS41NTJz","type":0},{"id":131026,"step_id":481,"time":347,"line":76,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL29yZ3NlYXRyZWdpc3RyeQkxLjAyMXM=","type":0},{"id":131027,"step_id":481,"time":347,"line":77,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL29yZ3dhdGNoZG9nCTEuMDM5cw==","type":0},{"id":131028,"step_id":481,"time":347,"line":78,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL29yaWVudGF0aW9uCTEuMTIycw==","type":0},{"id":131029,"step_id":481,"time":347,"line":79,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL291dGNvbWVzCTEuMDgycw==","type":0},{"id":131030,"step_id":481,"time":347,"line":80,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3BoeXNpY2FscGF0aAkxLjAwOXM=","type":0},{"id":131031,"step_id":481,"time":347,"line":81,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3Byb2Nlc3NpZGVudGl0eQkyLjAxMnM=","type":0},{"id":131032,"step_id":481,"time":347,"line":82,"data":"PyAgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3Byb3ZpZGVycwlbbm8gdGVzdCBmaWxlc10=","type":0},{"id":131033,"step_id":481,"time":347,"line":83,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3Byb3ZpZGVycy9mYWtlCTEuMDE2cw==","type":0},{"id":131034,"step_id":481,"time":347,"line":84,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3B1Ymxpc2gJMS41OTlz","type":0},{"id":131035,"step_id":481,"time":347,"line":85,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3JlY29uY2lsZQkxLjAwNnM=","type":0},{"id":131036,"step_id":481,"time":347,"line":86,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3JlbGF5CTQuOTAwcw==","type":0},{"id":131037,"step_id":481,"time":347,"line":87,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3JlbGVhc2VzdXBwb3J0CTEuMDk0cw==","type":0},{"id":131038,"step_id":481,"time":347,"line":88,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3JlcG9zaXRvcnljaGVjawkxLjI1NnM=","type":0},{"id":131039,"step_id":481,"time":347,"line":89,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3J1bnRpbWVjdXRvdmVyCTcuMzIzcw==","type":0},{"id":131040,"step_id":481,"time":347,"line":90,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3J1bnRpbWVwdWJsaWNhdGlvbgkxLjUwOHM=","type":0},{"id":131041,"step_id":481,"time":347,"line":91,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3NlYXRwcm9maWxlCTQuOTEzcw==","type":0},{"id":131042,"step_id":481,"time":347,"line":92,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3NlcnZpY2UJMTIuMzY3cw==","type":0},{"id":131043,"step_id":481,"time":347,"line":93,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3NlcnZpY2UvbGF1bmNoZAkxLjEyNXM=","type":0},{"id":131044,"step_id":481,"time":347,"line":94,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3Nlc3Npb250b29scwkxLjg5NnM=","type":0},{"id":131045,"step_id":481,"time":347,"line":95,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3Nvd21pcnJvcgkxLjAyN3M=","type":0},{"id":131046,"step_id":481,"time":347,"line":96,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3N0YW5kaW5ncmVjb3ZlcnkJNS4zNjdz","type":0},{"id":131047,"step_id":481,"time":347,"line":97,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3N0b3JlCTEuMTE4cw==","type":0},{"id":131048,"step_id":481,"time":347,"line":98,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3Rlcm1pbmFsCTEuMTE1cw==","type":0},{"id":131049,"step_id":481,"time":347,"line":99,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3Rlcm1pbmFsYWN0aXZhdGlvbgkyMS4zNzJz","type":0},{"id":131050,"step_id":481,"time":347,"line":100,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3Rvb2xpbmcJOC41MTVz","type":0},{"id":131051,"step_id":481,"time":358,"line":101,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3VuYXR0ZW5kZWRicmlkZ2UJMTguNDI0cw==","type":0},{"id":131052,"step_id":481,"time":358,"line":102,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3dvcmtzcGFjZXRvb2xzCTEuMTgycw==","type":0},{"id":131053,"step_id":481,"time":358,"line":103,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL3dyaXRpbmcJMS44NTBz","type":0},{"id":131054,"step_id":481,"time":358,"line":104,"data":"G1szMm09PT0gbWFrZSB2ZXJpZnktZ28gR1JFRU4gPT09GyhCG1tt","type":0},{"id":131055,"step_id":481,"time":358,"line":105,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvY21kL3plby9vcGVyYXRvcl90ZXN0LmdvOjgyOiBwcm9jZXNzLWhhbmRsZSBzaWduYWw7IHZlcmlmeSB0ZXN0IG93bnMgdGhlIGNoaWxk","type":0},{"id":131056,"step_id":481,"time":358,"line":106,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvY21kL3plby9vcGVyYXRvcl90ZXN0LmdvOjEwNjogcHJvY2Vzcy1oYW5kbGUgc2lnbmFsOyB2ZXJpZnkgdGVzdCBvd25zIHRoZSBjaGlsZA==","type":0},{"id":131057,"step_id":481,"time":358,"line":107,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvY21kL3plby9vcGVyYXRvcl90ZXN0LmdvOjEyNzogcHJvY2Vzcy1oYW5kbGUgc2lnbmFsOyB2ZXJpZnkgdGVzdCBvd25zIHRoZSBjaGlsZA==","type":0},{"id":131058,"step_id":481,"time":358,"line":108,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvY21kL3plby9wcmluY2lwYWxfdGVzdC5nbzoxMDM6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131059,"step_id":481,"time":358,"line":109,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvY21kL3plby9wcmluY2lwYWxfdGVzdC5nbzoxMDQ6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131060,"step_id":481,"time":358,"line":110,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvYXV0aG9yaXR5Z2F0ZS9nYXRlX3Rlc3QuZ286MzkwOiBwcm9jZXNzLWhhbmRsZSBzaWduYWw7IHZlcmlmeSB0ZXN0IG93bnMgdGhlIGNoaWxk","type":0},{"id":131061,"step_id":481,"time":358,"line":111,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvY29uc29sZWdlb21ldHJ5L2dlb21ldHJ5X3Rlc3QuZ286MTEyOiBwcm9jZXNzLWhhbmRsZSBzaWduYWw7IHZlcmlmeSB0ZXN0IG93bnMgdGhlIGNoaWxk","type":0},{"id":131062,"step_id":481,"time":358,"line":112,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvY3VzdG9kaWFucmVjb3ZlcnkvcHJvY2Vzc19jb250aW51aXR5X3Rlc3QuZ286NDk6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131063,"step_id":481,"time":358,"line":113,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvZGVsaXZlcnkvZWZmZWN0X2NvbmN1cnJlbnRfdGVzdC5nbzo3MDogcHJvY2Vzcy1oYW5kbGUgc2lnbmFsOyB2ZXJpZnkgdGVzdCBvd25zIHRoZSBjaGlsZA==","type":0},{"id":131064,"step_id":481,"time":358,"line":114,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvbGlmZWN5Y2xlL2V2aWRlbmNlX2dlbmVyYXRpb25fdGVzdC5nbzoxNTQ6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131065,"step_id":481,"time":358,"line":115,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvbGlmZWN5Y2xlL2V2aWRlbmNlX2hvc3RfcG9vbF90ZXN0LmdvOjY4OiBwcm9jZXNzLWhhbmRsZSBzaWduYWw7IHZlcmlmeSB0ZXN0IG93bnMgdGhlIGNoaWxk","type":0},{"id":131066,"step_id":481,"time":358,"line":116,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvbGlmZWN5Y2xlL2V2aWRlbmNlX2xhdW5jaF90ZXN0LmdvOjEwOTogcHJvY2Vzcy1oYW5kbGUgc2lnbmFsOyB2ZXJpZnkgdGVzdCBvd25zIHRoZSBjaGlsZA==","type":0},{"id":131067,"step_id":481,"time":358,"line":117,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvbGlmZWN5Y2xlL2V2aWRlbmNlX2xhdW5jaF90ZXN0LmdvOjE0NTogcHJvY2Vzcy1oYW5kbGUgc2lnbmFsOyB2ZXJpZnkgdGVzdCBvd25zIHRoZSBjaGlsZA==","type":0},{"id":131068,"step_id":481,"time":358,"line":118,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvbGlmZWN5Y2xlL2V2aWRlbmNlX21hcF90ZXN0LmdvOjY5OiBwcm9jZXNzLWhhbmRsZSBzaWduYWw7IHZlcmlmeSB0ZXN0IG93bnMgdGhlIGNoaWxk","type":0},{"id":131069,"step_id":481,"time":358,"line":119,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvbGlmZWN5Y2xlL2V2aWRlbmNlX293bmVyc2hpcF90ZXN0LmdvOjU4OiBwcm9jZXNzLWhhbmRsZSBzaWduYWw7IHZlcmlmeSB0ZXN0IG93bnMgdGhlIGNoaWxk","type":0},{"id":131070,"step_id":481,"time":358,"line":120,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvbGlmZWN5Y2xlL2V2aWRlbmNlX293bmVyc2hpcF90ZXN0LmdvOjEwOTogcHJvY2Vzcy1oYW5kbGUgc2lnbmFsOyB2ZXJpZnkgdGVzdCBvd25zIHRoZSBjaGlsZA==","type":0},{"id":131071,"step_id":481,"time":358,"line":121,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvbGlmZWN5Y2xlL2V2aWRlbmNlX293bmVyc2hpcF90ZXN0LmdvOjI0NDogcHJvY2Vzcy1oYW5kbGUgc2lnbmFsOyB2ZXJpZnkgdGVzdCBvd25zIHRoZSBjaGlsZA==","type":0},{"id":131072,"step_id":481,"time":358,"line":122,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvbGlmZWN5Y2xlL2V2aWRlbmNlX293bmVyc2hpcF90ZXN0LmdvOjMxMzogcHJvY2Vzcy1oYW5kbGUgc2lnbmFsOyB2ZXJpZnkgdGVzdCBvd25zIHRoZSBjaGlsZA==","type":0},{"id":131073,"step_id":481,"time":358,"line":123,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvbGlmZWN5Y2xlL2V2aWRlbmNlX293bmVyc2hpcF90ZXN0LmdvOjM0NjogcHJvY2Vzcy1oYW5kbGUgc2lnbmFsOyB2ZXJpZnkgdGVzdCBvd25zIHRoZSBjaGlsZA==","type":0},{"id":131074,"step_id":481,"time":358,"line":124,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvbGlmZWN5Y2xlL2V2aWRlbmNlX3Jlc291cmNlc190ZXN0LmdvOjg0OiBwcm9jZXNzLWhhbmRsZSBzaWduYWw7IHZlcmlmeSB0ZXN0IG93bnMgdGhlIGNoaWxk","type":0},{"id":131075,"step_id":481,"time":358,"line":125,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvbGlmZWN5Y2xlL2V2aWRlbmNlX3RpbWVyX3Rlc3QuZ286NDQ6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131076,"step_id":481,"time":358,"line":126,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvbGlmZWN5Y2xlL2V2aWRlbmNlX3RyYW5zYWN0aW9uX3Rlc3QuZ286MzQyOiBwcm9jZXNzLWhhbmRsZSBzaWduYWw7IHZlcmlmeSB0ZXN0IG93bnMgdGhlIGNoaWxk","type":0},{"id":131077,"step_id":481,"time":358,"line":127,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvbGlmZWN5Y2xlL2V2aWRlbmNlX3RyYW5zYWN0aW9uX3Rlc3QuZ286MzQ4OiBwcm9jZXNzLWhhbmRsZSBzaWduYWw7IHZlcmlmeSB0ZXN0IG93bnMgdGhlIGNoaWxk","type":0},{"id":131078,"step_id":481,"time":358,"line":128,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvbGlmZWN5Y2xlL25hdGl2ZV9zdG9wX2JvdW5kYXJ5X3Rlc3QuZ286Mzc6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131079,"step_id":481,"time":358,"line":129,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvbGlmZWN5Y2xlL25hdGl2ZV9zdG9wX2JvdW5kYXJ5X3Rlc3QuZ286NDA6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131080,"step_id":481,"time":358,"line":130,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvbGlmZWN5Y2xlL25hdGl2ZV9zdG9wX2JvdW5kYXJ5X3Rlc3QuZ286NjE6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131081,"step_id":481,"time":358,"line":131,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvbGlmZWN5Y2xlL3Byb3ZpZGVyX3N0b3BfZmVuY2VfdGVzdC5nbzo0OTogcHJvY2Vzcy1oYW5kbGUgc2lnbmFsOyB2ZXJpZnkgdGVzdCBvd25zIHRoZSBjaGlsZA==","type":0},{"id":131082,"step_id":481,"time":358,"line":132,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvb3JnYW5pemF0aW9uL3Njb3BlX2luZGV4X3Rlc3QuZ286NjE5OiBwcm9jZXNzLWhhbmRsZSBzaWduYWw7IHZlcmlmeSB0ZXN0IG93bnMgdGhlIGNoaWxk","type":0},{"id":131083,"step_id":481,"time":358,"line":133,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvcHJvY2Vzc2lkZW50aXR5L2Fic2VuY2VfdGVzdC5nbzozNzogcHJvY2Vzcy1oYW5kbGUgc2lnbmFsOyB2ZXJpZnkgdGVzdCBvd25zIHRoZSBjaGlsZA==","type":0},{"id":131084,"step_id":481,"time":358,"line":134,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvcHJvY2Vzc2lkZW50aXR5L2Fic2VuY2VfdGVzdC5nbzo0NTogcHJvY2Vzcy1oYW5kbGUgc2lnbmFsOyB2ZXJpZnkgdGVzdCBvd25zIHRoZSBjaGlsZA==","type":0},{"id":131085,"step_id":481,"time":358,"line":135,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvcHJvY2Vzc2lkZW50aXR5L2lkZW50aXR5X3Rlc3QuZ286NTQ6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131086,"step_id":481,"time":358,"line":136,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvcmVsYXkvcHJvamVjdF9wcm9qZWN0aW9uX3Rlc3QuZ286MzE4OiBwcm9jZXNzLWhhbmRsZSBzaWduYWw7IHZlcmlmeSB0ZXN0IG93bnMgdGhlIGNoaWxk","type":0},{"id":131087,"step_id":481,"time":358,"line":137,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvc2VydmljZS9sYXVuY2hkL3JlYWxfZGFyd2luX3Rlc3QuZ286MTEyOiB0ZXN0IGNvbW1hbmQgcmVhY2hlcyBob3N0IHZlcmIgbGF1bmNoY3Rs","type":0},{"id":131088,"step_id":481,"time":358,"line":138,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvc2VydmljZS9wcm9qZWN0X3JlbGF5X3Byb2plY3Rpb25fdGVzdC5nbzo3NzogcHJvY2Vzcy1oYW5kbGUgc2lnbmFsOyB2ZXJpZnkgdGVzdCBvd25zIHRoZSBjaGlsZA==","type":0},{"id":131089,"step_id":481,"time":358,"line":139,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvc2VydmljZS9wcm9qZWN0X3JlbGF5X3Byb2plY3Rpb25fdGVzdC5nbzoxMDU6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131090,"step_id":481,"time":358,"line":140,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvc2VydmljZS9wcm9qZWN0X3N0YXJ0X3JlcGxhY2VtZW50X3Rlc3QuZ286NTY6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131091,"step_id":481,"time":358,"line":141,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvc2VydmljZS9wcm9qZWN0X3RlYW1fdGVzdC5nbzoxNjk6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131092,"step_id":481,"time":358,"line":142,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvc2VydmljZS9wcm9qZWN0X3RlYW1fdGVzdC5nbzoyNTM6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131093,"step_id":481,"time":358,"line":143,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvc2VydmljZS9yZWNvdmVyeV90ZXN0LmdvOjE5MDogcHJvY2Vzcy1oYW5kbGUgc2lnbmFsOyB2ZXJpZnkgdGVzdCBvd25zIHRoZSBjaGlsZA==","type":0},{"id":131094,"step_id":481,"time":358,"line":144,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvc2VydmljZS9yZWNvdmVyeV90ZXN0LmdvOjU2MTogcHJvY2Vzcy1oYW5kbGUgc2lnbmFsOyB2ZXJpZnkgdGVzdCBvd25zIHRoZSBjaGlsZA==","type":0},{"id":131095,"step_id":481,"time":358,"line":145,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvc2VydmljZS9yZWNvdmVyeV90ZXN0LmdvOjU4MjogcHJvY2Vzcy1oYW5kbGUgc2lnbmFsOyB2ZXJpZnkgdGVzdCBvd25zIHRoZSBjaGlsZA==","type":0},{"id":131096,"step_id":481,"time":358,"line":146,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvc2VydmljZS90ZXJtaW5hbF9saXZlX2ZsZWV0X3Rlc3QuZ286MjE0OiBwcm9jZXNzLWhhbmRsZSBzaWduYWw7IHZlcmlmeSB0ZXN0IG93bnMgdGhlIGNoaWxk","type":0},{"id":131097,"step_id":481,"time":358,"line":147,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvc2VydmljZS90ZXJtaW5hbF9saXZlX3JlcGxhY2VtZW50X3Rlc3QuZ286NTExOiBwcm9jZXNzLWhhbmRsZSBzaWduYWw7IHZlcmlmeSB0ZXN0IG93bnMgdGhlIGNoaWxk","type":0},{"id":131098,"step_id":481,"time":358,"line":148,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvc2VydmljZS90ZXJtaW5hbF9saXZlX3Rlc3QuZ286MzA5OiBwcm9jZXNzLWhhbmRsZSBzaWduYWw7IHZlcmlmeSB0ZXN0IG93bnMgdGhlIGNoaWxk","type":0},{"id":131099,"step_id":481,"time":358,"line":149,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvdGVybWluYWxhY3RpdmF0aW9uL2xlZ2FjeV9yZWFkZXJfcHJvb2ZfdGVzdC5nbzoxMzI6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131100,"step_id":481,"time":358,"line":150,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvdGVybWluYWxhY3RpdmF0aW9uL2xlZ2FjeV9yZWFkZXJfcHJvb2ZfdGVzdC5nbzoxOTM6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131101,"step_id":481,"time":358,"line":151,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvdGVybWluYWxhY3RpdmF0aW9uL3Byb2plY3RfZ2VuZXJhdGlvbl90ZXN0LmdvOjYxOiBwcm9jZXNzLWhhbmRsZSBzaWduYWw7IHZlcmlmeSB0ZXN0IG93bnMgdGhlIGNoaWxk","type":0},{"id":131102,"step_id":481,"time":358,"line":152,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvdGVybWluYWxhY3RpdmF0aW9uL3Byb2plY3RfZ2VuZXJhdGlvbl90ZXN0LmdvOjg0OiBwcm9jZXNzLWhhbmRsZSBzaWduYWw7IHZlcmlmeSB0ZXN0IG93bnMgdGhlIGNoaWxk","type":0},{"id":131103,"step_id":481,"time":358,"line":153,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvdGVybWluYWxhY3RpdmF0aW9uL3JldGlyZV90ZXN0LmdvOjIyOiBwcm9jZXNzLWhhbmRsZSBzaWduYWw7IHZlcmlmeSB0ZXN0IG93bnMgdGhlIGNoaWxk","type":0},{"id":131104,"step_id":481,"time":358,"line":154,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvdGVybWluYWxhY3RpdmF0aW9uL3JldGlyZV90ZXN0LmdvOjU0OiBwcm9jZXNzLWhhbmRsZSBzaWduYWw7IHZlcmlmeSB0ZXN0IG93bnMgdGhlIGNoaWxk","type":0},{"id":131105,"step_id":481,"time":358,"line":155,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvdGVybWluYWxhY3RpdmF0aW9uL3JldGlyZV90ZXN0LmdvOjEyMjogc2VsZi1zY29wZWQgc2lnbmFsOyB2ZXJpZnkgY2hpbGQtdGVzdCBndWFyZA==","type":0},{"id":131106,"step_id":481,"time":358,"line":156,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvdGVybWluYWxhY3RpdmF0aW9uL3JldGlyZV90ZXN0LmdvOjE0NTogcHJvY2Vzcy1oYW5kbGUgc2lnbmFsOyB2ZXJpZnkgdGVzdCBvd25zIHRoZSBjaGlsZA==","type":0},{"id":131107,"step_id":481,"time":358,"line":157,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvdGVybWluYWxhY3RpdmF0aW9uL3JldGlyZV90ZXN0LmdvOjE4MzogcHJvY2Vzcy1oYW5kbGUgc2lnbmFsOyB2ZXJpZnkgdGVzdCBvd25zIHRoZSBjaGlsZA==","type":0},{"id":131108,"step_id":481,"time":358,"line":158,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvdGVybWluYWxhY3RpdmF0aW9uL3JldGlyZV90ZXN0LmdvOjIwMDogcHJvY2Vzcy1oYW5kbGUgc2lnbmFsOyB2ZXJpZnkgdGVzdCBvd25zIHRoZSBjaGlsZA==","type":0},{"id":131109,"step_id":481,"time":358,"line":159,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvdGVybWluYWxhY3RpdmF0aW9uL3NlYXRfcmVwbGFjZW1lbnRfdGVzdC5nbzo2MzogcHJvY2Vzcy1oYW5kbGUgc2lnbmFsOyB2ZXJpZnkgdGVzdCBvd25zIHRoZSBjaGlsZA==","type":0},{"id":131110,"step_id":481,"time":358,"line":160,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvdGVybWluYWxhY3RpdmF0aW9uL3NlYXRfcmVwbGFjZW1lbnRfdGVzdC5nbzoxMjM6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131111,"step_id":481,"time":358,"line":161,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvdGVybWluYWxhY3RpdmF0aW9uL3NlYXRfcmVwbGFjZW1lbnRfdGVzdC5nbzoxMzU6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131112,"step_id":481,"time":358,"line":162,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvdGVybWluYWxhY3RpdmF0aW9uL3NlYXRfcmVwbGFjZW1lbnRfdGVzdC5nbzoyOTQ6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131113,"step_id":481,"time":358,"line":163,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvdGVybWluYWxhY3RpdmF0aW9uL3NlYXRfcmVwbGFjZW1lbnRfdGVzdC5nbzo1NjM6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131114,"step_id":481,"time":358,"line":164,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvdGVybWluYWxhY3RpdmF0aW9uL3NlYXRfcmVwbGFjZW1lbnRfdGVzdC5nbzo2MTk6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131115,"step_id":481,"time":358,"line":165,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvdGVybWluYWxhY3RpdmF0aW9uL3NlYXRfcmVwbGFjZW1lbnRfdGVzdC5nbzo3Nzg6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131116,"step_id":481,"time":358,"line":166,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvdGVybWluYWxhY3RpdmF0aW9uL3dvcmtzcGFjZV9yZXRpcmVtZW50X3Rlc3QuZ286NjM6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131117,"step_id":481,"time":358,"line":167,"data":"QURWSVNPUlkgL3dvb2RwZWNrZXIvc3JjL2dpdGh1Yi5jb20vcm9kcml2ZXJhY29tL3plcm8tZW1wbG95ZWUvaW50ZXJuYWwvdGVybWluYWxhY3RpdmF0aW9uL3dvcmtzcGFjZV9yZXRpcmVtZW50X3Rlc3QuZ286Nzk6IHByb2Nlc3MtaGFuZGxlIHNpZ25hbDsgdmVyaWZ5IHRlc3Qgb3ducyB0aGUgY2hpbGQ=","type":0},{"id":131118,"step_id":481,"time":359,"line":168,"data":null,"type":0},{"id":131119,"step_id":481,"time":359,"line":169,"data":"G1szMm09PT0gbWFrZSB2ZXJpZnkgR1JFRU4gKHJlZ2lzdHJ5ICsgYWN0aXZlIHByb2plY3RzKSA9PT0bKEIbW20=","type":0},{"id":131120,"step_id":481,"time":359,"line":170,"data":"bWFrZSB2ZXJpZnkgR1JFRU46IGV2ZXJ5IGNvbmZpZ3VyZWQgR28gY29ycHVzIGdhdGUgcGFzc2Vk","type":0}]
```

## Evidence 22: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/readiness-1707749820/gate-logs.txt

SHA256 `eccb65228eb5bca982d6821279e2ee9b389442c7505ef06140822a650a6e350a`

```text
0001: + test "$(git rev-parse HEAD)" = "$CI_COMMIT_SHA"
0002: + test ! -e /var/run/docker.sock
0003: + test ! -e /Users
0004: + test -z ""
0005: + chown -R 65534:65534 .
0006: + su -s /bin/bash nobody -c 'set -euo pipefail; test "$(id -u)" -ne 0; export HOME=/opt/zeo-home GOCACHE=/opt/zeo-home/cache GOMODCACHE=/opt/zeo-home/mod; export GOTOOLCHAIN=local GOMAXPROCS=2 GOFLAGS=-p=2; if test "$CI_COMMIT_REF" = refs/heads/main; then
0007:   RELEASE_BASE=$(git rev-parse HEAD^1);
0008: elif test "$CI_PIPELINE_EVENT" = manual; then
0009:   RELEASE_BASE=$(git rev-parse --verify "$ZEO_GOVERNANCE_BASE^{commit}");
0010: else
0011:   RELEASE_BASE=$(git rev-parse refs/remotes/origin/main);
0012: fi; export RELEASE_BASE; printf "ZEO_GOVERNANCE_RANGE %s %s
0013: " "$RELEASE_BASE" "$CI_COMMIT_SHA"; make verify; printf "make verify GREEN: every configured Go corpus gate passed
0014: "'
0015: ZEO_GOVERNANCE_RANGE aa59e0440963e09e66784baf53d285c1fe13b36d 6f26535b63460b25665f5b4ea17f1dcd72e05b35
0016: project registry valid
0017:   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
0018:   zeo-app: PLANNED (verify-app)
0019: [34mRunning Go Unit 1 gate...(B[m
0020: ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	37.057s
0021: ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.012s
0022: ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.008s
0023: ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.015s
0024: ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
0025: ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
0026: ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
0027: ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.064s
0028: ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
0029: ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.018s
0030: ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
0031: ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.021s
0032: ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
0033: ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.226s
0034: ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.328s
0035: ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.255s
0036: ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.573s
0037: ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.225s
0038: ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.036s
0039: ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.585s
0040: ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.830s
0041: ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.007s
0042: ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.010s
0043: ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.733s
0044: ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
0045: ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	47.312s
0046: ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	4.776s
0047: ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.019s
0048: ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.067s
0049: ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.108s
0050: ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	1.063s
0051: ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.529s
0052: ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.276s
0053: ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	15.284s
0054: ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	6.967s
0055: ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.027s
0056: ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.015s
0057: ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.014s
0058: ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.947s
0059: ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.048s
0060: ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.099s
0061: ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.005s
0062: ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	59.009s
0063: ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	4.448s
0064: ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.064s
0065: ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.481s
0066: ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.006s
0067: ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	48.387s
0068: ok  	github.com/zeroemployeeorg/zero-employee/internal/money	138.683s
0069: ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	3.110s
0070: ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.676s
0071: ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.249s
0072: ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	2.118s
0073: ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.151s
0074: ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	3.361s
0075: ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.047s
0076: ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.552s
0077: ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.021s
0078: ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.039s
0079: ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.122s
0080: ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.082s
0081: ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.009s
0082: ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.012s
0083: ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
0084: ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.016s
0085: ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.599s
0086: ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.006s
0087: ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.900s
0088: ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.094s
0089: ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.256s
0090: ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	7.323s
0091: ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.508s
0092: ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.913s
0093: ok  	github.com/zeroemployeeorg/zero-employee/internal/service	12.367s
0094: ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.125s
0095: ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.896s
0096: ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.027s
0097: ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	5.367s
0098: ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.118s
0099: ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.115s
0100: ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	21.372s
0101: ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.515s
0102: ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.424s
0103: ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.182s
0104: ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.850s
0105: [32m=== make verify-go GREEN ===(B[m
0106: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
0107: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
0108: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
0109: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
0110: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
0111: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
0112: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
0113: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
0114: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
0115: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
0116: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
0117: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
0118: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
0119: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
0120: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
0121: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
0122: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
0123: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
0124: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
0125: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
0126: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
0127: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
0128: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
0129: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
0130: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
0131: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
0132: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
0133: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
0134: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
0135: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
0136: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/processidentity/identity_test.go:54: process-handle signal; verify test owns the child
0137: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
0138: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
0139: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
0140: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
0141: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
0142: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
0143: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
0144: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
0145: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
0146: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
0147: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
0148: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
0149: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
0150: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
0151: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
0152: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
0153: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
0154: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
0155: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
0156: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
0157: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
0158: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
0159: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
0160: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
0161: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
0162: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
0163: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
0164: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
0165: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
0166: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
0167: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
0168: ADVISORY /woodpecker/src/github.com/rodriveracom/zero-employee/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
0169: 
0170: [32m=== make verify GREEN (registry + active projects) ===(B[m
0171: make verify GREEN: every configured Go corpus gate passed
```

## Evidence 23: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/readiness-1707749820/guest-runtime.txt

SHA256 `12dbffe4cd64c7b0c26e2d2b98454004cd27a57f42bd2d4b73f2b5b2e2e79065`

```text
0001: 0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831  /proc/2024/exe
```

## Evidence 24: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/readiness-1707749820/launchd.txt

SHA256 `a7b50f312b534914c6c346aadf0c67afe094c3b4b493bfc41a8c828eef857e50`

```text
0001: gui/501/org.zeroemployee.zeo.ci.worker.org.20260920.v3 = {
0002: 	active count = 1
0003: 	path = /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/worker.plist
0004: 	type = LaunchAgent
0005: 	state = running
0006: 
0007: 	program = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0008: 	arguments = {
0009: 		/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0010: 		ci
0011: 		worker
0012: 		serve
0013: 		--runtime-root
0014: 		/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920
0015: 		--plan
0016: 		org-runtime-worker-20260920-v3
0017: 		--resting-exit
0018: 	}
0019: 
0020: 	stdout path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stdout
0021: 	stderr path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stderr
0022: 	inherited environment = {
0023: 		SSH_AUTH_SOCK => /var/run/com.apple.launchd.5C0gZxZZYQ/Listeners
0024: 	}
0025: 
0026: 	default environment = {
0027: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
0028: 	}
0029: 
0030: 	environment = {
0031: 		OSLogRateLimit => 64
0032: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
0033: 		LC_ALL => C
0034: 		HOME => /Users/rodbot
0035: 		XPC_SERVICE_NAME => org.zeroemployee.zeo.ci.worker.org.20260920.v3
0036: 	}
0037: 
0038: 	domain = gui/501 [100037]
0039: 	asid = 100037
0040: 	minimum runtime = 10
0041: 	exit timeout = 40
0042: 	runs = 1
0043: 	pid = 77514
0044: 	immediate reason = speculative
0045: 	forks = 6160
0046: 	execs = 1
0047: 	initialized = 1
0048: 	trampolined = 1
0049: 	started suspended = 0
0050: 	proxy started suspended = 0
0051: 	checked allocations = 0 (queried = 1)
0052: 	checked allocations reason = no host
0053: 	checked allocations flags = 0x0
0054: 	last exit code = (never exited)
0055: 
0056: 	semaphores = {
0057: 		successful exit => 0
0058: 	}
0059: 
0060: 	resource coalition = {
0061: 		ID = 283964
0062: 		type = resource
0063: 		state = active
0064: 		active count = 1
0065: 		name = org.zeroemployee.zeo.ci.worker.org.20260920.v3
0066: 	}
0067: 
0068: 	jetsam coalition = {
0069: 		ID = 283965
0070: 		type = jetsam
0071: 		state = active
0072: 		active count = 1
0073: 		name = org.zeroemployee.zeo.ci.worker.org.20260920.v3
0074: 	}
0075: 
0076: 	spawn type = background (5)
0077: 	jetsam priority = 40
0078: 	jetsam memory limit (active) = (unlimited)
0079: 	jetsam memory limit (inactive) = (unlimited)
0080: 	jetsamproperties category = daemon
0081: 	jetsam thread limit = 32
0082: 	cpumon = default
0083: 
0084: 	properties = runatload | low priority i/o | inferred program
0085: }
```

## Evidence 25: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/readiness-1707749820/observation0.json

SHA256 `09a6a59d72852bf349ac7682de81986a86c2941047f2f8bd48090ed9ed38a941`

```text
0001: {"state":"PREPARING","at":"2026-09-20T19:34:26.966071Z"}
```

## Evidence 26: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/readiness-1707749820/observation1.json

SHA256 `5a9ff3998c2d8e001186b12c2ee262d117cdbc2e6f22364ef2782f50634e962b`

```text
0001: {"state":"ENABLED","at":"2026-09-20T19:34:36.564405Z"}
```

## Evidence 27: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/readiness-1707749820/owner.json

SHA256 `7cccfe88ceea328b5b7a9064057be23dd174239dcdc72b27ad3084d327cb76f0`

```text
0001: {"schema":"zeo.worker-admission-owner/v1","root":"/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920","policy_digest":"5253385d12016b304f47985d45034228b6d6e264acee6a6b9d39b5a1856ba9b4"}
```

## Evidence 28: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/readiness-1707749820/pipeline-list.json

SHA256 `63c11c8ca1f38fa90754ad4736308cb020deeffb8c3adca71bdf45c605516934`

```text
0001: [{"id":383,"number":47,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"success","errors":null,"created":1789913813,"updated":1789933242,"started":1789932877,"finished":1789933242,"deploy_to":"","deploy_task":"","commit":"6f26535b63460b25665f5b4ea17f1dcd72e05b35","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/6f26535b63460b25665f5b4ea17f1dcd72e05b35","reviewed_by":"","reviewed":0,"changed_files":[".release/org-pool-r9-20260920.md",".woodpecker/runtime-go-v1.yml","internal/localci/external_storage.go","internal/localci/worker_admission_host.go","internal/localci/worker_control_root_test.go","internal/localci/worker_live_preconditions_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #137 from rodriveracom/principal/org-pool-r9-20260920\n\nAdmit fresh worker venues with isolated pool and pinned control transport","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":370,"number":45,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"killed","errors":null,"created":1789908846,"updated":1789922446,"started":1789922046,"finished":1789922446,"deploy_to":"","deploy_task":"","commit":"3ce22ae73ad5207f599b7a7284351188c9877416","branch":"main","rerun_count":0,"ref":"refs/pull/137/merge","refspec":"principal/org-pool-r9-20260920:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/137","reviewed_by":"","reviewed":0,"cancel_info":{"canceled_by_user":"profrod-principal"},"changed_files":[".release/org-pool-r9-20260920.md",".woodpecker/runtime-go-v1.yml","internal/localci/external_storage.go","internal/localci/worker_admission_host.go","internal/localci/worker_control_root_test.go","internal/localci/worker_live_preconditions_test.go"],"pr_draft":true,"version":"3.18.1","title":"Route runtime CI to the dedicated org pool and verify admission preconditions","message":"Route runtime CI to the dedicated org pool and verify admission preconditions","timestamp":0,"sender":"matorclawson","author_email":""},{"id":354,"number":43,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789872556,"updated":1789908848,"started":0,"finished":1789908848,"deploy_to":"","deploy_task":"","commit":"da801d1116b5d978dd66c15383ceda0bf6362443","branch":"main","rerun_count":0,"ref":"refs/pull/137/merge","refspec":"principal/org-pool-r9-20260920:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/137","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":45},"changed_files":[".release/org-pool-r9-20260920.md",".woodpecker/runtime-go-v1.yml","internal/localci/worker_live_preconditions_test.go"],"pr_draft":true,"version":"3.18.1","title":"Route runtime CI to the dedicated org pool and verify admission preconditions","message":"Route runtime CI to the dedicated org pool and verify admission preconditions","timestamp":0,"sender":"matorclawson","author_email":""},{"id":343,"number":42,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789868330,"updated":1789868331,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"d5b9285caadd490269af2c8bd6b7fbbbfee8d72b","branch":"main","rerun_count":0,"ref":"refs/pull/132/merge","refspec":"principal/ducktyper-ci-bounds-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/132","reviewed_by":"","reviewed":0,"changed_files":[".release/ducktyper-ci-terminal-evidence.md",".release/ducktyper-source-custody-bound.md","internal/cibounds/source.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/localci/blob.go","internal/localci/frozen.go","internal/localci/model.go","internal/localci/recovery.go","internal/localci/runner.go","internal/localci/server_evidence_bound_test.go","internal/localci/server_observer.go","internal/localci/server_policy.go","internal/localci/source_bound_test.go","internal/localci/store.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_migration_guest.go","internal/localci/worker_migration_host_test.go","internal/nativeci/blob.go","internal/nativeci/source_bound_test.go","internal/runtimecutover/transition_test.go"],"version":"3.18.1","title":"Support bounded DuckTyper worker and trusted CI evidence","message":"Support bounded DuckTyper worker and trusted CI evidence","timestamp":0,"sender":"matorclawson","author_email":""},{"id":337,"number":40,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789867188,"updated":1789913815,"started":0,"finished":1789913815,"deploy_to":"","deploy_task":"","commit":"aa59e0440963e09e66784baf53d285c1fe13b36d","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/aa59e0440963e09e66784baf53d285c1fe13b36d","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":47},"changed_files":[".release/worker-label-migration.md",".release/worker-transition-migration-guard.md","cmd/zeo/ci_worker.go","docs/acceptance/worker-v2-migration-20260920/review.md","internal/localci/worker_admission_host.go","internal/localci/worker_migration.go","internal/localci/worker_migration_guest.go","internal/localci/worker_migration_guest_test.go","internal/localci/worker_migration_host_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_preflight_test.go","internal/localci/worker_transition_test.go","internal/runtimecutover/transition_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #136 from rodriveracom/principal/worker-v2-migration-20260920\n\nMigrate pinned worker labels with paused registration and recovery","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":335,"number":39,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789866559,"updated":1789866560,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"f8569db91b5a4549426119846e43c754b4f79751","branch":"main","rerun_count":0,"ref":"refs/pull/136/merge","refspec":"principal/worker-v2-migration-20260920:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/136","reviewed_by":"","reviewed":0,"changed_files":[".release/worker-label-migration.md",".release/worker-transition-migration-guard.md","cmd/zeo/ci_worker.go","docs/acceptance/worker-v2-migration-20260920/review.md","internal/localci/worker_admission_host.go","internal/localci/worker_migration.go","internal/localci/worker_migration_guest.go","internal/localci/worker_migration_guest_test.go","internal/localci/worker_migration_host_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_preflight_test.go","internal/localci/worker_transition_test.go","internal/runtimecutover/transition_test.go"],"version":"3.18.1","title":"Migrate pinned worker labels with paused registration and recovery","message":"Migrate pinned worker labels with paused registration and recovery","timestamp":0,"sender":"matorclawson","author_email":""},{"id":325,"number":38,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789860032,"updated":1789867189,"started":0,"finished":1789867189,"deploy_to":"","deploy_task":"","commit":"71f15edf5d4bff7bf37e71aac8bba7a7efa303d2","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/71f15edf5d4bff7bf37e71aac8bba7a7efa303d2","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":40},"changed_files":[".release/worker-v2-admission.md","cmd/zeo/ci_worker.go","docs/acceptance/worker-v2-20260919/review.md","internal/localci/worker_admission_host.go","internal/localci/worker_admission_multi_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transition_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #135 from rodriveracom/principal/worker-v2-review-20260919\n\nAdd bounded worker v2 admission and guard transition ownership","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":323,"number":37,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789858337,"updated":1789858338,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"67d049f93aeea0e6f1f74d29abe33e485e178747","branch":"main","rerun_count":0,"ref":"refs/pull/135/merge","refspec":"principal/worker-v2-review-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/135","reviewed_by":"","reviewed":0,"changed_files":[".release/worker-v2-admission.md","cmd/zeo/ci_worker.go","docs/acceptance/worker-v2-20260919/review.md","internal/localci/worker_admission_host.go","internal/localci/worker_admission_multi_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transition_test.go"],"version":"3.18.1","title":"Add bounded worker v2 admission and guard transition ownership","message":"Add bounded worker v2 admission and guard transition ownership","timestamp":0,"sender":"rodriveracom","author_email":""},{"id":320,"number":35,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789857989,"updated":1789860034,"started":0,"finished":1789860034,"deploy_to":"","deploy_task":"","commit":"3fde6b61d73b03b54840eadab07d7a5a37452e41","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/3fde6b61d73b03b54840eadab07d7a5a37452e41","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":38},"changed_files":[".release/architect-acquisition-custody-continuation.md",".release/architect-binding-expiry-escalation.md",".release/architect-bootstrap-observation-expiry.md",".release/architect-canonical-facts.md",".release/architect-conversation-reconciliation.md",".release/architect-draft-utf8.md",".release/architect-exceptional-custodian-recovery.md",".release/architect-exceptional-executor.md",".release/architect-input-and-custody.md",".release/architect-missing-response.md",".release/architect-native-acquisition.md",".release/architect-native-bootstrap-proof.md",".release/architect-native-custody-export.md",".release/architect-native-partition-initialization.md",".release/architect-native-window-renewal.md",".release/architect-native-window.md",".release/architect-operator-observation.md",".release/architect-policy-admission.md",".release/architect-process-custody-lock.md",".release/architect-provider-callback-custody.md",".release/architect-recovery-observation.md",".release/architect-retirement-isolation.md",".release/architect-staged-native-recovery.md",".release/architect-stop-incarnation-fence.md",".release/architect-text-observation.md",".release/integrated-recovery-checkpoints.md",".release/isolated-provider-restoration.md",".release/native-provider-continuity.md",".release/provider-observation-isolation.md",".release/restricted-tool-execution.md",".release/standing-recovery-broker.md",".release/supervisor-custody-shutdown.md","cmd/zeo-bootstrap/main.go","cmd/zeo-bootstrap/native_acquire.go","cmd/zeo-bootstrap/native_acquire_observe_test.go","cmd/zeo-bootstrap/native_acquire_test.go","cmd/zeo-bootstrap/native_window.go","cmd/zeo-bootstrap/native_window_test.go","cmd/zeo/architect.go","cmd/zeo/architect_interaction.go","cmd/zeo/architect_interaction_test.go","cmd/zeo/architect_recovery.go","cmd/zeo/architect_recovery_test.go","cmd/zeo/architect_target.go","cmd/zeo/architect_test.go","cmd/zeo/architect_text.go","cmd/zeo/architect_text_test.go","cmd/zeo/ci_native.go","cmd/zeo/ci_native_bootstrap.go","cmd/zeo/main.go","cmd/zeo/principal.go","contracts/contracts_test.go","contracts/organization_attempt.schema.json","contracts/organization_topology_v2.schema.json","docs/acceptance/architect-bootstrap-operational-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-bootstrap-operational-20260917/install-guest.sh","docs/acceptance/architect-bootstrap-operational-20260917/install-host.sh","docs/acceptance/architect-bootstrap-operational-20260917/remove-guest.sh","docs/acceptance/architect-bootstrap-operational-20260917/remove-host.sh","docs/acceptance/architect-bootstrap-operational-20260917/repository-gate.recipe.sh","docs/acceptance/architect-installer-reconciliation-20260918/continue-install.sh","docs/acceptance/architect-integrated-recovery-20260917/5247aeb-remaining-gates.recipe.sh","docs/acceptance/architect-integrated-recovery-20260917/c69ef28-repository-gate.recipe.sh","docs/acceptance/architect-native-bootstrap-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-native-bootstrap-20260917/repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/5ea50af-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/9a8a8d6-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/administrator-preflight.sh","docs/acceptance/architect-native-integration-20260918/df86b59-darwin-cross-build.recipe.sh","docs/acceptance/architect-native-integration-20260918/df86b59-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/install-acquisition-tools.sh","docs/acceptance/architect-native-window-20260918/administrator-prepare.sh","docs/acceptance/architect-native-window-20260918/continue-acquisition.sh","docs/acceptance/architect-native-window-20260918/continue-attached.sh","docs/acceptance/architect-native-window-20260918/continue-guest-console.sh","docs/acceptance/architect-native-window-20260918/continue-guest-key-owners.sh","docs/acceptance/architect-native-window-20260918/continue-guest-quota.sh","docs/acceptance/architect-native-window-20260918/continue-preflight.sh","docs/acceptance/architect-native-window-20260918/continue-provisioned-acquisition.sh","docs/acceptance/architect-native-window-20260918/continue-zero.sh","docs/acceptance/architect-native-window-20260918/initialize-partition.sh","docs/acceptance/architect-native-window-20260918/inspect-acquisition-failure.sh","docs/acceptance/architect-native-window-20260918/inspect-agent-window.sh","docs/acceptance/architect-native-window-20260918/inspect-attempt.sh","docs/acceptance/architect-native-window-20260918/inspect-container-failure.sh","docs/acceptance/architect-native-window-20260918/inspect-guest-ssh-key.sh","docs/acceptance/architect-native-window-20260918/inspect-headless-ssh.sh","docs/acceptance/architect-native-window-20260918/prepare-agent-diagnostic.sh","docs/acceptance/architect-native-window-20260918/prepare-agent-window.sh","docs/acceptance/architect-native-window-20260918/prepare-guest-console.sh","docs/acceptance/architect-native-window-20260918/prepare-headless-ssh.sh","docs/acceptance/architect-native-window-20260918/renew-disjoint-acquisition.sh","docs/acceptance/architect-native-window-20260918/renew-window.sh","docs/acceptance/architect-native-window-20260918/test-memory-preflight.sh","docs/acceptance/architect-overnight-integration-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-overnight-integration-20260917/install-guest.sh","docs/acceptance/architect-overnight-integration-20260917/install-host.sh","docs/acceptance/architect-overnight-integration-20260917/repository-gate.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-0a1ba27-repository-gate.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-6a031ef-darwin-cross-build.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-6a031ef-repository-gate.recipe.sh","docs/architect-execution-boundary.md","docs/architect-integrated-recovery-20260917.md","docs/architect-integrated-recovery-plan-20260917.md","docs/architect-operator-reliability-20260916.md","docs/architect-publication-review-20260919.md","docs/architect-standing-recovery-policy-20260917.md","docs/architect-supervisor-shutdown-20260917.md","docs/models/standing-recovery-protocol.md","internal/bootstraptools/native_acquire.go","internal/bootstraptools/native_acquire_local.go","internal/bootstraptools/native_acquire_local_test.go","internal/bootstraptools/native_acquire_observe.go","internal/bootstraptools/native_acquire_observe_test.go","internal/bootstraptools/native_acquire_supervision.go","internal/bootstraptools/native_acquire_supervision_test.go","internal/bootstraptools/native_acquire_test.go","internal/bootstraptools/native_window_acquisition_effectful.go","internal/bootstraptools/native_window_acquisition_effectful_test.go","internal/bootstraptools/native_window_acquisition_guard_resume.go","internal/bootstraptools/native_window_acquisition_guard_resume_test.go","internal/bootstraptools/native_window_acquisition_resume.go","internal/bootstraptools/native_window_acquisition_resume_test.go","internal/bootstraptools/native_window_agent.go","internal/bootstraptools/native_window_agent_policy.go","internal/bootstraptools/native_window_agent_policy_test.go","internal/bootstraptools/native_window_agent_test.go","internal/bootstraptools/native_window_allocate.go","internal/bootstraptools/native_window_allocate_test.go","internal/bootstraptools/native_window_attached_resume.go","internal/bootstraptools/native_window_backing.go","internal/bootstraptools/native_window_backing_test.go","internal/bootstraptools/native_window_guest.go","internal/bootstraptools/native_window_guest_continue.go","internal/bootstraptools/native_window_guest_continue_test.go","internal/bootstraptools/native_window_guest_key.go","internal/bootstraptools/native_window_guest_key_test.go","internal/bootstraptools/native_window_guest_test.go","internal/bootstraptools/native_window_monitor.go","internal/bootstraptools/native_window_monitor_test.go","internal/bootstraptools/native_window_observe.go","internal/bootstraptools/native_window_partition_guard.go","internal/bootstraptools/native_window_partition_guard_test.go","internal/bootstraptools/native_window_partition_resume.go","internal/bootstraptools/native_window_partition_resume_test.go","internal/bootstraptools/native_window_prepare.go","internal/bootstraptools/native_window_process.go","internal/bootstraptools/native_window_process_test.go","internal/bootstraptools/native_window_reconcile.go","internal/bootstraptools/native_window_reconcile_attached.go","internal/bootstraptools/native_window_reconcile_attached_test.go","internal/bootstraptools/native_window_reconcile_test.go","internal/bootstraptools/native_window_renew.go","internal/bootstraptools/native_window_renew_test.go","internal/bootstraptools/native_window_resume.go","internal/bootstraptools/native_window_resume_test.go","internal/bootstraptools/native_window_ssh.go","internal/bootstraptools/native_window_ssh_reconcile.go","internal/bootstraptools/native_window_ssh_reconcile_test.go","internal/bootstraptools/native_window_ssh_test.go","internal/bootstraptools/native_window_whole.go","internal/bootstraptools/native_window_whole_test.go","internal/bootstraptools/native_window_zero_resume.go","internal/bootstraptools/native_window_zero_resume_test.go","internal/bootstraptools/testdata/native-image-disk9.json","internal/bootstraptools/testdata/native-unpartitioned-disk9.json","internal/bootstraptools/testdata/native-whole-disk9.json","internal/boundedtool/arch_linux_amd64.go","internal/boundedtool/arch_linux_arm64.go","internal/boundedtool/containment_linux.go","internal/boundedtool/containment_other.go","internal/boundedtool/lifecycle_linux_test.go","internal/boundedtool/read.go","internal/boundedtool/runner_linux.go","internal/boundedtool/runner_linux_test.go","internal/boundedtool/types.go","internal/custodianrecovery/admission.go","internal/custodianrecovery/canonical.go","internal/custodianrecovery/offline_approval.go","internal/custodianrecovery/offline_approval_test.go","internal/custodianrecovery/process_continuity_test.go","internal/custodianrecovery/production.go","internal/custodianrecovery/production_combined_test.go","internal/custodianrecovery/production_test.go","internal/custodianrecovery/recovery.go","internal/custodianrecovery/recovery_test.go","internal/lifecycle/allocation_custody_test.go","internal/lifecycle/claude.go","internal/lifecycle/codex.go","internal/lifecycle/codex_terminal.go","internal/lifecycle/codex_test.go","internal/lifecycle/continuity_results.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_retirement.go","internal/lifecycle/endpoint_retirement_test.go","internal/lifecycle/evidence_delivery_test.go","internal/lifecycle/exceptional_recovery.go","internal/lifecycle/exceptional_recovery_test.go","internal/lifecycle/incarnation.go","internal/lifecycle/native_continuity_test.go","internal/lifecycle/native_descendant_boundary_test.go","internal/lifecycle/native_stop_boundary_test.go","internal/lifecycle/operator_observation.go","internal/lifecycle/operator_observation_test.go","internal/lifecycle/organization_binding.go","internal/lifecycle/provider_custody.go","internal/lifecycle/provider_operations.go","internal/lifecycle/provider_operations_test.go","internal/lifecycle/provider_shutdown.go","internal/lifecycle/provider_stop_fence_test.go","internal/lifecycle/provider_transition.go","internal/lifecycle/restoration_continuity_test.go","internal/lifecycle/rotation.go","internal/lifecycle/rotation_isolation_test.go","internal/lifecycle/store.go","internal/lifecycle/supervision.go","internal/lifecycle/types.go","internal/meetings/inspect_reviews.go","internal/meetings/inspect_reviews_test.go","internal/nativeci/bootstrap_proof.go","internal/nativeci/bootstrap_proof_test.go","internal/nativeci/custody_qualification.go","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/protocol.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/operator/inspect.go","internal/operator/inspect_test.go","internal/operator/operations.go","internal/operator/protocol_test.go","internal/operator/recovery.go","internal/operator/recovery_test.go","internal/operator/store.go","internal/operatorinteraction/reconcile.go","internal/operatorinteraction/reconcile_test.go","internal/operatorinteraction/store.go","internal/operatorinteraction/store_test.go","internal/organization/binding_guard.go","internal/organization/checkpoint_fence.go","internal/organization/inspect_work.go","internal/organization/inspect_work_test.go","internal/organization/organization.go","internal/organization/topology.go","internal/organization/topology_test.go","internal/organization/work.go","internal/outcomes/inspect.go","internal/outcomes/inspect_test.go","internal/outcomes/store.go","internal/relay/exceptional_reconcile.go","internal/service/api.go","internal/service/architect.go","internal/service/architect_authority.go","internal/service/architect_recovery_visibility.go","internal/service/architect_recovery_visibility_test.go","internal/service/architect_test.go","internal/service/architect_visibility.go","internal/service/capacity.go","internal/service/coordinator.go","internal/service/endpoint_restore_ownership_test.go","internal/service/expired_binding_continuity_test.go","internal/service/native_recovery_adapter.go","internal/service/native_recovery_adapter_test.go","internal/service/operator.go","internal/service/provider_callback_shutdown_test.go","internal/service/recovery_admission.go","internal/service/recovery_admission_test.go","internal/service/recovery_configuration.go","internal/service/reliability_boundaries_test.go","internal/service/restoration_isolation_test.go","internal/service/restoration_obligations_test.go","internal/service/runtime_callbacks.go","internal/service/runtime_tasks.go","internal/service/shutdown.go","internal/service/standing_recovery.go","internal/service/standing_recovery_test.go","internal/service/startup_budget.go","internal/service/supervisor_isolation.go","internal/standingrecovery/canonical.go","internal/standingrecovery/canonical_test.go","internal/standingrecovery/detection.go","internal/standingrecovery/maintenance.go","internal/standingrecovery/native_attempt.go","internal/standingrecovery/native_attempt_test.go","internal/standingrecovery/operator_admission.go","internal/standingrecovery/protocol_model_test.go","internal/standingrecovery/recovery.go","internal/standingrecovery/recovery_test.go","internal/standingrecovery/supervisor.go","protocol/operator-v1.schema.json"],"version":"3.18.1","title":"","message":"Merge pull request #133 from rodriveracom/principal/architect-operator-reliability-20260919\n\nArchitect interaction and fenced recovery of commissioned work","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":309,"number":34,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789849603,"updated":1789858339,"started":0,"finished":1789858339,"deploy_to":"","deploy_task":"","commit":"8f0e4beb656bc38fdb62172b2d9bcb25137917d2","branch":"main","rerun_count":0,"ref":"refs/pull/135/merge","refspec":"principal/worker-v2-review-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/135","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":37},"changed_files":[".release/worker-v2-admission.md","cmd/zeo/ci_worker.go","docs/acceptance/worker-v2-20260919/review.md","internal/localci/worker_admission_host.go","internal/localci/worker_admission_multi_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transition_test.go"],"version":"3.18.1","title":"Add bounded worker v2 admission and guard transition ownership","message":"Add bounded worker v2 admission and guard transition ownership","timestamp":0,"sender":"matorclawson","author_email":""},{"id":305,"number":33,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789848253,"updated":1789848254,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"c76c985e483d308640ab33f8b1dc93968e2aded0","branch":"main","rerun_count":0,"ref":"refs/pull/133/merge","refspec":"principal/architect-operator-reliability-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/133","reviewed_by":"","reviewed":0,"changed_files":[".release/architect-acquisition-custody-continuation.md",".release/architect-binding-expiry-escalation.md",".release/architect-bootstrap-observation-expiry.md",".release/architect-canonical-facts.md",".release/architect-conversation-reconciliation.md",".release/architect-draft-utf8.md",".release/architect-exceptional-custodian-recovery.md",".release/architect-exceptional-executor.md",".release/architect-input-and-custody.md",".release/architect-missing-response.md",".release/architect-native-acquisition.md",".release/architect-native-bootstrap-proof.md",".release/architect-native-custody-export.md",".release/architect-native-partition-initialization.md",".release/architect-native-window-renewal.md",".release/architect-native-window.md",".release/architect-operator-observation.md",".release/architect-policy-admission.md",".release/architect-process-custody-lock.md",".release/architect-provider-callback-custody.md",".release/architect-recovery-observation.md",".release/architect-retirement-isolation.md",".release/architect-staged-native-recovery.md",".release/architect-stop-incarnation-fence.md",".release/architect-text-observation.md",".release/integrated-recovery-checkpoints.md",".release/isolated-provider-restoration.md",".release/native-provider-continuity.md",".release/provider-observation-isolation.md",".release/restricted-tool-execution.md",".release/standing-recovery-broker.md",".release/supervisor-custody-shutdown.md","cmd/zeo-bootstrap/main.go","cmd/zeo-bootstrap/native_acquire.go","cmd/zeo-bootstrap/native_acquire_observe_test.go","cmd/zeo-bootstrap/native_acquire_test.go","cmd/zeo-bootstrap/native_window.go","cmd/zeo-bootstrap/native_window_test.go","cmd/zeo/architect.go","cmd/zeo/architect_interaction.go","cmd/zeo/architect_interaction_test.go","cmd/zeo/architect_recovery.go","cmd/zeo/architect_recovery_test.go","cmd/zeo/architect_target.go","cmd/zeo/architect_test.go","cmd/zeo/architect_text.go","cmd/zeo/architect_text_test.go","cmd/zeo/ci_native.go","cmd/zeo/ci_native_bootstrap.go","cmd/zeo/main.go","cmd/zeo/principal.go","contracts/contracts_test.go","contracts/organization_attempt.schema.json","contracts/organization_topology_v2.schema.json","docs/acceptance/architect-bootstrap-operational-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-bootstrap-operational-20260917/install-guest.sh","docs/acceptance/architect-bootstrap-operational-20260917/install-host.sh","docs/acceptance/architect-bootstrap-operational-20260917/remove-guest.sh","docs/acceptance/architect-bootstrap-operational-20260917/remove-host.sh","docs/acceptance/architect-bootstrap-operational-20260917/repository-gate.recipe.sh","docs/acceptance/architect-installer-reconciliation-20260918/continue-install.sh","docs/acceptance/architect-integrated-recovery-20260917/5247aeb-remaining-gates.recipe.sh","docs/acceptance/architect-integrated-recovery-20260917/c69ef28-repository-gate.recipe.sh","docs/acceptance/architect-native-bootstrap-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-native-bootstrap-20260917/repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/5ea50af-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/9a8a8d6-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/administrator-preflight.sh","docs/acceptance/architect-native-integration-20260918/df86b59-darwin-cross-build.recipe.sh","docs/acceptance/architect-native-integration-20260918/df86b59-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/install-acquisition-tools.sh","docs/acceptance/architect-native-window-20260918/administrator-prepare.sh","docs/acceptance/architect-native-window-20260918/continue-acquisition.sh","docs/acceptance/architect-native-window-20260918/continue-attached.sh","docs/acceptance/architect-native-window-20260918/continue-guest-console.sh","docs/acceptance/architect-native-window-20260918/continue-guest-key-owners.sh","docs/acceptance/architect-native-window-20260918/continue-guest-quota.sh","docs/acceptance/architect-native-window-20260918/continue-preflight.sh","docs/acceptance/architect-native-window-20260918/continue-provisioned-acquisition.sh","docs/acceptance/architect-native-window-20260918/continue-zero.sh","docs/acceptance/architect-native-window-20260918/initialize-partition.sh","docs/acceptance/architect-native-window-20260918/inspect-acquisition-failure.sh","docs/acceptance/architect-native-window-20260918/inspect-agent-window.sh","docs/acceptance/architect-native-window-20260918/inspect-attempt.sh","docs/acceptance/architect-native-window-20260918/inspect-container-failure.sh","docs/acceptance/architect-native-window-20260918/inspect-guest-ssh-key.sh","docs/acceptance/architect-native-window-20260918/inspect-headless-ssh.sh","docs/acceptance/architect-native-window-20260918/prepare-agent-diagnostic.sh","docs/acceptance/architect-native-window-20260918/prepare-agent-window.sh","docs/acceptance/architect-native-window-20260918/prepare-guest-console.sh","docs/acceptance/architect-native-window-20260918/prepare-headless-ssh.sh","docs/acceptance/architect-native-window-20260918/renew-disjoint-acquisition.sh","docs/acceptance/architect-native-window-20260918/renew-window.sh","docs/acceptance/architect-native-window-20260918/test-memory-preflight.sh","docs/acceptance/architect-overnight-integration-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-overnight-integration-20260917/install-guest.sh","docs/acceptance/architect-overnight-integration-20260917/install-host.sh","docs/acceptance/architect-overnight-integration-20260917/repository-gate.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-0a1ba27-repository-gate.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-6a031ef-darwin-cross-build.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-6a031ef-repository-gate.recipe.sh","docs/architect-execution-boundary.md","docs/architect-integrated-recovery-20260917.md","docs/architect-integrated-recovery-plan-20260917.md","docs/architect-operator-reliability-20260916.md","docs/architect-publication-review-20260919.md","docs/architect-standing-recovery-policy-20260917.md","docs/architect-supervisor-shutdown-20260917.md","docs/models/standing-recovery-protocol.md","internal/bootstraptools/native_acquire.go","internal/bootstraptools/native_acquire_local.go","internal/bootstraptools/native_acquire_local_test.go","internal/bootstraptools/native_acquire_observe.go","internal/bootstraptools/native_acquire_observe_test.go","internal/bootstraptools/native_acquire_supervision.go","internal/bootstraptools/native_acquire_supervision_test.go","internal/bootstraptools/native_acquire_test.go","internal/bootstraptools/native_window_acquisition_effectful.go","internal/bootstraptools/native_window_acquisition_effectful_test.go","internal/bootstraptools/native_window_acquisition_guard_resume.go","internal/bootstraptools/native_window_acquisition_guard_resume_test.go","internal/bootstraptools/native_window_acquisition_resume.go","internal/bootstraptools/native_window_acquisition_resume_test.go","internal/bootstraptools/native_window_agent.go","internal/bootstraptools/native_window_agent_policy.go","internal/bootstraptools/native_window_agent_policy_test.go","internal/bootstraptools/native_window_agent_test.go","internal/bootstraptools/native_window_allocate.go","internal/bootstraptools/native_window_allocate_test.go","internal/bootstraptools/native_window_attached_resume.go","internal/bootstraptools/native_window_backing.go","internal/bootstraptools/native_window_backing_test.go","internal/bootstraptools/native_window_guest.go","internal/bootstraptools/native_window_guest_continue.go","internal/bootstraptools/native_window_guest_continue_test.go","internal/bootstraptools/native_window_guest_key.go","internal/bootstraptools/native_window_guest_key_test.go","internal/bootstraptools/native_window_guest_test.go","internal/bootstraptools/native_window_monitor.go","internal/bootstraptools/native_window_monitor_test.go","internal/bootstraptools/native_window_observe.go","internal/bootstraptools/native_window_partition_guard.go","internal/bootstraptools/native_window_partition_guard_test.go","internal/bootstraptools/native_window_partition_resume.go","internal/bootstraptools/native_window_partition_resume_test.go","internal/bootstraptools/native_window_prepare.go","internal/bootstraptools/native_window_process.go","internal/bootstraptools/native_window_process_test.go","internal/bootstraptools/native_window_reconcile.go","internal/bootstraptools/native_window_reconcile_attached.go","internal/bootstraptools/native_window_reconcile_attached_test.go","internal/bootstraptools/native_window_reconcile_test.go","internal/bootstraptools/native_window_renew.go","internal/bootstraptools/native_window_renew_test.go","internal/bootstraptools/native_window_resume.go","internal/bootstraptools/native_window_resume_test.go","internal/bootstraptools/native_window_ssh.go","internal/bootstraptools/native_window_ssh_reconcile.go","internal/bootstraptools/native_window_ssh_reconcile_test.go","internal/bootstraptools/native_window_ssh_test.go","internal/bootstraptools/native_window_whole.go","internal/bootstraptools/native_window_whole_test.go","internal/bootstraptools/native_window_zero_resume.go","internal/bootstraptools/native_window_zero_resume_test.go","internal/bootstraptools/testdata/native-image-disk9.json","internal/bootstraptools/testdata/native-unpartitioned-disk9.json","internal/bootstraptools/testdata/native-whole-disk9.json","internal/boundedtool/arch_linux_amd64.go","internal/boundedtool/arch_linux_arm64.go","internal/boundedtool/containment_linux.go","internal/boundedtool/containment_other.go","internal/boundedtool/lifecycle_linux_test.go","internal/boundedtool/read.go","internal/boundedtool/runner_linux.go","internal/boundedtool/runner_linux_test.go","internal/boundedtool/types.go","internal/custodianrecovery/admission.go","internal/custodianrecovery/canonical.go","internal/custodianrecovery/offline_approval.go","internal/custodianrecovery/offline_approval_test.go","internal/custodianrecovery/process_continuity_test.go","internal/custodianrecovery/production.go","internal/custodianrecovery/production_combined_test.go","internal/custodianrecovery/production_test.go","internal/custodianrecovery/recovery.go","internal/custodianrecovery/recovery_test.go","internal/lifecycle/allocation_custody_test.go","internal/lifecycle/claude.go","internal/lifecycle/codex.go","internal/lifecycle/codex_terminal.go","internal/lifecycle/codex_test.go","internal/lifecycle/continuity_results.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_retirement.go","internal/lifecycle/endpoint_retirement_test.go","internal/lifecycle/evidence_delivery_test.go","internal/lifecycle/exceptional_recovery.go","internal/lifecycle/exceptional_recovery_test.go","internal/lifecycle/incarnation.go","internal/lifecycle/native_continuity_test.go","internal/lifecycle/native_descendant_boundary_test.go","internal/lifecycle/native_stop_boundary_test.go","internal/lifecycle/operator_observation.go","internal/lifecycle/operator_observation_test.go","internal/lifecycle/organization_binding.go","internal/lifecycle/provider_custody.go","internal/lifecycle/provider_operations.go","internal/lifecycle/provider_operations_test.go","internal/lifecycle/provider_shutdown.go","internal/lifecycle/provider_stop_fence_test.go","internal/lifecycle/provider_transition.go","internal/lifecycle/restoration_continuity_test.go","internal/lifecycle/rotation.go","internal/lifecycle/rotation_isolation_test.go","internal/lifecycle/store.go","internal/lifecycle/supervision.go","internal/lifecycle/types.go","internal/meetings/inspect_reviews.go","internal/meetings/inspect_reviews_test.go","internal/nativeci/bootstrap_proof.go","internal/nativeci/bootstrap_proof_test.go","internal/nativeci/custody_qualification.go","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/protocol.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/operator/inspect.go","internal/operator/inspect_test.go","internal/operator/operations.go","internal/operator/protocol_test.go","internal/operator/recovery.go","internal/operator/recovery_test.go","internal/operator/store.go","internal/operatorinteraction/reconcile.go","internal/operatorinteraction/reconcile_test.go","internal/operatorinteraction/store.go","internal/operatorinteraction/store_test.go","internal/organization/binding_guard.go","internal/organization/checkpoint_fence.go","internal/organization/inspect_work.go","internal/organization/inspect_work_test.go","internal/organization/organization.go","internal/organization/topology.go","internal/organization/topology_test.go","internal/organization/work.go","internal/outcomes/inspect.go","internal/outcomes/inspect_test.go","internal/outcomes/store.go","internal/relay/exceptional_reconcile.go","internal/service/api.go","internal/service/architect.go","internal/service/architect_authority.go","internal/service/architect_recovery_visibility.go","internal/service/architect_recovery_visibility_test.go","internal/service/architect_test.go","internal/service/architect_visibility.go","internal/service/capacity.go","internal/service/coordinator.go","internal/service/endpoint_restore_ownership_test.go","internal/service/expired_binding_continuity_test.go","internal/service/native_recovery_adapter.go","internal/service/native_recovery_adapter_test.go","internal/service/operator.go","internal/service/provider_callback_shutdown_test.go","internal/service/recovery_admission.go","internal/service/recovery_admission_test.go","internal/service/recovery_configuration.go","internal/service/reliability_boundaries_test.go","internal/service/restoration_isolation_test.go","internal/service/restoration_obligations_test.go","internal/service/runtime_callbacks.go","internal/service/runtime_tasks.go","internal/service/shutdown.go","internal/service/standing_recovery.go","internal/service/standing_recovery_test.go","internal/service/startup_budget.go","internal/service/supervisor_isolation.go","internal/standingrecovery/canonical.go","internal/standingrecovery/canonical_test.go","internal/standingrecovery/detection.go","internal/standingrecovery/maintenance.go","internal/standingrecovery/native_attempt.go","internal/standingrecovery/native_attempt_test.go","internal/standingrecovery/operator_admission.go","internal/standingrecovery/protocol_model_test.go","internal/standingrecovery/recovery.go","internal/standingrecovery/recovery_test.go","internal/standingrecovery/supervisor.go","protocol/operator-v1.schema.json"],"pr_draft":true,"version":"3.18.1","title":"Architect interaction and fenced recovery of commissioned work","message":"Architect interaction and fenced recovery of commissioned work","timestamp":0,"sender":"matorclawson","author_email":""},{"id":298,"number":31,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789837914,"updated":1789857990,"started":0,"finished":1789857990,"deploy_to":"","deploy_task":"","commit":"b696be62a61561ee78a5d6e13ffbc6478fc7a31d","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/b696be62a61561ee78a5d6e13ffbc6478fc7a31d","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":35},"changed_files":[".github/workflows/ci-policy-release-v1.yml",".github/workflows/ci.yml",".github/workflows/inference-native-engine-v1.yml",".github/workflows/inference-native-engine-v2.yml",".github/workflows/operator-native.yml",".github/workflows/publish.yml",".github/workflows/runtime-native.yml",".github/workflows/runtime-release-publish-v1.yml",".github/workflows/zeo.yml",".release/ci-woodpecker-gate-v1.md",".woodpecker/runtime-go-v1.yml","CONTRIBUTING.md","README.md","docs/ci-gate.md","docs/ci-migration.md","docs/ci-usage.md","docs/migration/go-only-ci-policy-caller-design-20260912-v3.md","docs/migration/go-only-ci-policy-generation-design-20260912-v1.md","docs/migration/go-only-ci-policy-necessity-audit-20260911-v1.md","docs/migration/operator-native-workflow-validation-20260912-v1.md","internal/cipolicyrelease/migration_test.go","internal/cipolicyrelease/producer_test.go","scripts/ci-ruleset-migrate.sh"],"version":"3.18.1","title":"","message":"Merge pull request #134 from rodriveracom/principal/woodpecker-gate-v1\n\nRetire automatic Actions and retain the App owned Woodpecker gate","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":296,"number":30,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789837689,"updated":1789837690,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"5929a466139177408d1718cd0175ff8320290699","branch":"main","rerun_count":0,"ref":"refs/pull/134/merge","refspec":"principal/woodpecker-gate-v1:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/134","reviewed_by":"","reviewed":0,"changed_files":[".github/workflows/ci-policy-release-v1.yml",".github/workflows/ci.yml",".github/workflows/inference-native-engine-v1.yml",".github/workflows/inference-native-engine-v2.yml",".github/workflows/operator-native.yml",".github/workflows/publish.yml",".github/workflows/runtime-native.yml",".github/workflows/runtime-release-publish-v1.yml",".github/workflows/zeo.yml",".release/ci-woodpecker-gate-v1.md",".woodpecker/runtime-go-v1.yml","CONTRIBUTING.md","README.md","docs/ci-gate.md","docs/ci-migration.md","docs/ci-usage.md","docs/migration/go-only-ci-policy-caller-design-20260912-v3.md","docs/migration/go-only-ci-policy-generation-design-20260912-v1.md","docs/migration/go-only-ci-policy-necessity-audit-20260911-v1.md","docs/migration/operator-native-workflow-validation-20260912-v1.md","internal/cipolicyrelease/migration_test.go","internal/cipolicyrelease/producer_test.go","scripts/ci-ruleset-migrate.sh"],"version":"3.18.1","title":"Retire automatic Actions and retain the App owned Woodpecker gate","message":"Retire automatic Actions and retain the App owned Woodpecker gate","timestamp":0,"sender":"matorclawson","author_email":""},{"id":256,"number":29,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789783125,"updated":1789868332,"started":0,"finished":1789868332,"deploy_to":"","deploy_task":"","commit":"f7d3a476dd5cd22cb7e46acdafed75464b1f0b4b","branch":"main","rerun_count":0,"ref":"refs/pull/132/merge","refspec":"principal/ducktyper-ci-bounds-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/132","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":42},"changed_files":[".release/ducktyper-ci-terminal-evidence.md",".release/ducktyper-source-custody-bound.md","internal/cibounds/source.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/localci/blob.go","internal/localci/frozen.go","internal/localci/model.go","internal/localci/recovery.go","internal/localci/runner.go","internal/localci/server_evidence_bound_test.go","internal/localci/server_observer.go","internal/localci/server_policy.go","internal/localci/source_bound_test.go","internal/localci/store.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/nativeci/blob.go","internal/nativeci/source_bound_test.go","internal/runtimecutover/transition_test.go"],"version":"3.18.1","title":"Support bounded DuckTyper source custody and a scoped worker service","message":"Support bounded DuckTyper source custody and a scoped worker service","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":253,"number":28,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789782642,"updated":1789848255,"started":0,"finished":1789848255,"deploy_to":"","deploy_task":"","commit":"c2cfbfd129a3d59ff8ac8b015b14d1f19ea507fd","branch":"main","rerun_count":0,"ref":"refs/pull/133/merge","refspec":"principal/architect-operator-reliability-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/133","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":33},"changed_files":[".release/architect-acquisition-custody-continuation.md",".release/architect-binding-expiry-escalation.md",".release/architect-bootstrap-observation-expiry.md",".release/architect-canonical-facts.md",".release/architect-conversation-reconciliation.md",".release/architect-draft-utf8.md",".release/architect-exceptional-custodian-recovery.md",".release/architect-exceptional-executor.md",".release/architect-input-and-custody.md",".release/architect-missing-response.md",".release/architect-native-acquisition.md",".release/architect-native-bootstrap-proof.md",".release/architect-native-custody-export.md",".release/architect-native-partition-initialization.md",".release/architect-native-window-renewal.md",".release/architect-native-window.md",".release/architect-operator-observation.md",".release/architect-policy-admission.md",".release/architect-process-custody-lock.md",".release/architect-provider-callback-custody.md",".release/architect-recovery-observation.md",".release/architect-retirement-isolation.md",".release/architect-staged-native-recovery.md",".release/architect-stop-incarnation-fence.md",".release/architect-text-observation.md",".release/integrated-recovery-checkpoints.md",".release/isolated-provider-restoration.md",".release/native-provider-continuity.md",".release/provider-observation-isolation.md",".release/restricted-tool-execution.md",".release/standing-recovery-broker.md",".release/supervisor-custody-shutdown.md","cmd/zeo-bootstrap/main.go","cmd/zeo-bootstrap/native_acquire.go","cmd/zeo-bootstrap/native_acquire_observe_test.go","cmd/zeo-bootstrap/native_acquire_test.go","cmd/zeo-bootstrap/native_window.go","cmd/zeo-bootstrap/native_window_test.go","cmd/zeo/architect.go","cmd/zeo/architect_interaction.go","cmd/zeo/architect_interaction_test.go","cmd/zeo/architect_recovery.go","cmd/zeo/architect_recovery_test.go","cmd/zeo/architect_target.go","cmd/zeo/architect_test.go","cmd/zeo/architect_text.go","cmd/zeo/architect_text_test.go","cmd/zeo/ci_native.go","cmd/zeo/ci_native_bootstrap.go","cmd/zeo/main.go","cmd/zeo/principal.go","contracts/contracts_test.go","contracts/organization_attempt.schema.json","contracts/organization_topology_v2.schema.json","docs/acceptance/architect-bootstrap-operational-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-bootstrap-operational-20260917/install-guest.sh","docs/acceptance/architect-bootstrap-operational-20260917/install-host.sh","docs/acceptance/architect-bootstrap-operational-20260917/remove-guest.sh","docs/acceptance/architect-bootstrap-operational-20260917/remove-host.sh","docs/acceptance/architect-bootstrap-operational-20260917/repository-gate.recipe.sh","docs/acceptance/architect-installer-reconciliation-20260918/continue-install.sh","docs/acceptance/architect-integrated-recovery-20260917/5247aeb-remaining-gates.recipe.sh","docs/acceptance/architect-integrated-recovery-20260917/c69ef28-repository-gate.recipe.sh","docs/acceptance/architect-native-bootstrap-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-native-bootstrap-20260917/repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/5ea50af-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/9a8a8d6-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/administrator-preflight.sh","docs/acceptance/architect-native-integration-20260918/df86b59-darwin-cross-build.recipe.sh","docs/acceptance/architect-native-integration-20260918/df86b59-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/install-acquisition-tools.sh","docs/acceptance/architect-native-window-20260918/administrator-prepare.sh","docs/acceptance/architect-native-window-20260918/continue-acquisition.sh","docs/acceptance/architect-native-window-20260918/continue-attached.sh","docs/acceptance/architect-native-window-20260918/continue-guest-console.sh","docs/acceptance/architect-native-window-20260918/continue-guest-key-owners.sh","docs/acceptance/architect-native-window-20260918/continue-guest-quota.sh","docs/acceptance/architect-native-window-20260918/continue-preflight.sh","docs/acceptance/architect-native-window-20260918/continue-provisioned-acquisition.sh","docs/acceptance/architect-native-window-20260918/continue-zero.sh","docs/acceptance/architect-native-window-20260918/initialize-partition.sh","docs/acceptance/architect-native-window-20260918/inspect-acquisition-failure.sh","docs/acceptance/architect-native-window-20260918/inspect-agent-window.sh","docs/acceptance/architect-native-window-20260918/inspect-attempt.sh","docs/acceptance/architect-native-window-20260918/inspect-container-failure.sh","docs/acceptance/architect-native-window-20260918/inspect-guest-ssh-key.sh","docs/acceptance/architect-native-window-20260918/inspect-headless-ssh.sh","docs/acceptance/architect-native-window-20260918/prepare-agent-diagnostic.sh","docs/acceptance/architect-native-window-20260918/prepare-agent-window.sh","docs/acceptance/architect-native-window-20260918/prepare-guest-console.sh","docs/acceptance/architect-native-window-20260918/prepare-headless-ssh.sh","docs/acceptance/architect-native-window-20260918/renew-disjoint-acquisition.sh","docs/acceptance/architect-native-window-20260918/renew-window.sh","docs/acceptance/architect-native-window-20260918/test-memory-preflight.sh","docs/acceptance/architect-overnight-integration-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-overnight-integration-20260917/install-guest.sh","docs/acceptance/architect-overnight-integration-20260917/install-host.sh","docs/acceptance/architect-overnight-integration-20260917/repository-gate.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-0a1ba27-repository-gate.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-6a031ef-darwin-cross-build.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-6a031ef-repository-gate.recipe.sh","docs/architect-execution-boundary.md","docs/architect-integrated-recovery-20260917.md","docs/architect-integrated-recovery-plan-20260917.md","docs/architect-operator-reliability-20260916.md","docs/architect-publication-review-20260919.md","docs/architect-standing-recovery-policy-20260917.md","docs/architect-supervisor-shutdown-20260917.md","docs/models/standing-recovery-protocol.md","internal/bootstraptools/native_acquire.go","internal/bootstraptools/native_acquire_local.go","internal/bootstraptools/native_acquire_local_test.go","internal/bootstraptools/native_acquire_observe.go","internal/bootstraptools/native_acquire_observe_test.go","internal/bootstraptools/native_acquire_supervision.go","internal/bootstraptools/native_acquire_supervision_test.go","internal/bootstraptools/native_acquire_test.go","internal/bootstraptools/native_window_acquisition_effectful.go","internal/bootstraptools/native_window_acquisition_effectful_test.go","internal/bootstraptools/native_window_acquisition_guard_resume.go","internal/bootstraptools/native_window_acquisition_guard_resume_test.go","internal/bootstraptools/native_window_acquisition_resume.go","internal/bootstraptools/native_window_acquisition_resume_test.go","internal/bootstraptools/native_window_agent.go","internal/bootstraptools/native_window_agent_policy.go","internal/bootstraptools/native_window_agent_policy_test.go","internal/bootstraptools/native_window_agent_test.go","internal/bootstraptools/native_window_allocate.go","internal/bootstraptools/native_window_allocate_test.go","internal/bootstraptools/native_window_attached_resume.go","internal/bootstraptools/native_window_backing.go","internal/bootstraptools/native_window_backing_test.go","internal/bootstraptools/native_window_guest.go","internal/bootstraptools/native_window_guest_continue.go","internal/bootstraptools/native_window_guest_continue_test.go","internal/bootstraptools/native_window_guest_key.go","internal/bootstraptools/native_window_guest_key_test.go","internal/bootstraptools/native_window_guest_test.go","internal/bootstraptools/native_window_monitor.go","internal/bootstraptools/native_window_monitor_test.go","internal/bootstraptools/native_window_observe.go","internal/bootstraptools/native_window_partition_guard.go","internal/bootstraptools/native_window_partition_guard_test.go","internal/bootstraptools/native_window_partition_resume.go","internal/bootstraptools/native_window_partition_resume_test.go","internal/bootstraptools/native_window_prepare.go","internal/bootstraptools/native_window_process.go","internal/bootstraptools/native_window_process_test.go","internal/bootstraptools/native_window_reconcile.go","internal/bootstraptools/native_window_reconcile_attached.go","internal/bootstraptools/native_window_reconcile_attached_test.go","internal/bootstraptools/native_window_reconcile_test.go","internal/bootstraptools/native_window_renew.go","internal/bootstraptools/native_window_renew_test.go","internal/bootstraptools/native_window_resume.go","internal/bootstraptools/native_window_resume_test.go","internal/bootstraptools/native_window_ssh.go","internal/bootstraptools/native_window_ssh_reconcile.go","internal/bootstraptools/native_window_ssh_reconcile_test.go","internal/bootstraptools/native_window_ssh_test.go","internal/bootstraptools/native_window_whole.go","internal/bootstraptools/native_window_whole_test.go","internal/bootstraptools/native_window_zero_resume.go","internal/bootstraptools/native_window_zero_resume_test.go","internal/bootstraptools/testdata/native-image-disk9.json","internal/bootstraptools/testdata/native-unpartitioned-disk9.json","internal/bootstraptools/testdata/native-whole-disk9.json","internal/boundedtool/arch_linux_amd64.go","internal/boundedtool/arch_linux_arm64.go","internal/boundedtool/containment_linux.go","internal/boundedtool/containment_other.go","internal/boundedtool/lifecycle_linux_test.go","internal/boundedtool/read.go","internal/boundedtool/runner_linux.go","internal/boundedtool/runner_linux_test.go","internal/boundedtool/types.go","internal/custodianrecovery/admission.go","internal/custodianrecovery/canonical.go","internal/custodianrecovery/offline_approval.go","internal/custodianrecovery/offline_approval_test.go","internal/custodianrecovery/process_continuity_test.go","internal/custodianrecovery/production.go","internal/custodianrecovery/production_combined_test.go","internal/custodianrecovery/production_test.go","internal/custodianrecovery/recovery.go","internal/custodianrecovery/recovery_test.go","internal/lifecycle/allocation_custody_test.go","internal/lifecycle/claude.go","internal/lifecycle/codex.go","internal/lifecycle/codex_terminal.go","internal/lifecycle/codex_test.go","internal/lifecycle/continuity_results.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_retirement.go","internal/lifecycle/endpoint_retirement_test.go","internal/lifecycle/exceptional_recovery.go","internal/lifecycle/exceptional_recovery_test.go","internal/lifecycle/incarnation.go","internal/lifecycle/native_continuity_test.go","internal/lifecycle/native_descendant_boundary_test.go","internal/lifecycle/native_stop_boundary_test.go","internal/lifecycle/operator_observation.go","internal/lifecycle/operator_observation_test.go","internal/lifecycle/organization_binding.go","internal/lifecycle/provider_custody.go","internal/lifecycle/provider_operations.go","internal/lifecycle/provider_operations_test.go","internal/lifecycle/provider_shutdown.go","internal/lifecycle/provider_stop_fence_test.go","internal/lifecycle/provider_transition.go","internal/lifecycle/restoration_continuity_test.go","internal/lifecycle/rotation.go","internal/lifecycle/rotation_isolation_test.go","internal/lifecycle/store.go","internal/lifecycle/supervision.go","internal/lifecycle/types.go","internal/meetings/inspect_reviews.go","internal/meetings/inspect_reviews_test.go","internal/nativeci/bootstrap_proof.go","internal/nativeci/bootstrap_proof_test.go","internal/nativeci/custody_qualification.go","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/protocol.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/operator/inspect.go","internal/operator/inspect_test.go","internal/operator/operations.go","internal/operator/protocol_test.go","internal/operator/recovery.go","internal/operator/recovery_test.go","internal/operator/store.go","internal/operatorinteraction/reconcile.go","internal/operatorinteraction/reconcile_test.go","internal/operatorinteraction/store.go","internal/operatorinteraction/store_test.go","internal/organization/binding_guard.go","internal/organization/checkpoint_fence.go","internal/organization/inspect_work.go","internal/organization/inspect_work_test.go","internal/organization/organization.go","internal/organization/topology.go","internal/organization/topology_test.go","internal/organization/work.go","internal/outcomes/inspect.go","internal/outcomes/inspect_test.go","internal/outcomes/store.go","internal/relay/exceptional_reconcile.go","internal/service/api.go","internal/service/architect.go","internal/service/architect_authority.go","internal/service/architect_recovery_visibility.go","internal/service/architect_recovery_visibility_test.go","internal/service/architect_test.go","internal/service/architect_visibility.go","internal/service/capacity.go","internal/service/coordinator.go","internal/service/endpoint_restore_ownership_test.go","internal/service/expired_binding_continuity_test.go","internal/service/native_recovery_adapter.go","internal/service/native_recovery_adapter_test.go","internal/service/operator.go","internal/service/provider_callback_shutdown_test.go","internal/service/recovery_admission.go","internal/service/recovery_admission_test.go","internal/service/recovery_configuration.go","internal/service/reliability_boundaries_test.go","internal/service/restoration_isolation_test.go","internal/service/restoration_obligations_test.go","internal/service/runtime_callbacks.go","internal/service/runtime_tasks.go","internal/service/shutdown.go","internal/service/standing_recovery.go","internal/service/standing_recovery_test.go","internal/service/startup_budget.go","internal/service/supervisor_isolation.go","internal/standingrecovery/canonical.go","internal/standingrecovery/canonical_test.go","internal/standingrecovery/detection.go","internal/standingrecovery/maintenance.go","internal/standingrecovery/native_attempt.go","internal/standingrecovery/native_attempt_test.go","internal/standingrecovery/operator_admission.go","internal/standingrecovery/protocol_model_test.go","internal/standingrecovery/recovery.go","internal/standingrecovery/recovery_test.go","internal/standingrecovery/supervisor.go","protocol/operator-v1.schema.json"],"pr_draft":true,"version":"3.18.1","title":"Architect interaction and fenced recovery of commissioned work","message":"Architect interaction and fenced recovery of commissioned work","timestamp":0,"sender":"matorclawson","author_email":""},{"id":247,"number":27,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789780405,"updated":1789783126,"started":0,"finished":1789783126,"deploy_to":"","deploy_task":"","commit":"997047cf901da898ceccc1a478e9542a553f2f69","branch":"main","rerun_count":0,"ref":"refs/pull/132/merge","refspec":"principal/ducktyper-ci-bounds-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/132","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":29},"changed_files":[".release/ducktyper-source-custody-bound.md","internal/cibounds/source.go","internal/delivery/server_lifecycle.go","internal/localci/blob.go","internal/localci/frozen.go","internal/localci/source_bound_test.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/nativeci/blob.go","internal/nativeci/source_bound_test.go"],"pr_draft":true,"version":"3.18.1","title":"Share the fleet source limit across CI receipt executors","message":"Share the fleet source limit across CI receipt executors","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":242,"number":26,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789779048,"updated":1789780407,"started":0,"finished":1789780407,"deploy_to":"","deploy_task":"","commit":"23c5c2e49dc2698d37a8e240ae6cf02707da093d","branch":"main","rerun_count":0,"ref":"refs/pull/132/merge","refspec":"principal/ducktyper-ci-bounds-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/132","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":27},"changed_files":[".release/ducktyper-source-custody-bound.md","internal/cibounds/source.go","internal/delivery/server_lifecycle.go","internal/localci/blob.go","internal/localci/frozen.go","internal/localci/source_bound_test.go","internal/nativeci/blob.go","internal/nativeci/source_bound_test.go"],"pr_draft":true,"version":"3.18.1","title":"Share the fleet source limit across CI receipt executors","message":"Share the fleet source limit across CI receipt executors","timestamp":0,"sender":"rodriveracom","author_email":""},{"id":241,"number":25,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789778663,"updated":1789779050,"started":0,"finished":1789779050,"deploy_to":"","deploy_task":"","commit":"b5ceb9ae21ca984cdd14b6f2d3336db476cce388","branch":"main","rerun_count":0,"ref":"refs/pull/132/merge","refspec":"principal/ducktyper-ci-bounds-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/132","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":26},"changed_files":[".release/ducktyper-source-custody-bound.md","internal/cibounds/source.go","internal/delivery/server_lifecycle.go","internal/localci/blob.go","internal/localci/frozen.go","internal/localci/source_bound_test.go","internal/nativeci/blob.go","internal/nativeci/source_bound_test.go"],"pr_draft":true,"version":"3.18.1","title":"Share the fleet source limit across CI receipt executors","message":"Share the fleet source limit across CI receipt executors","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":170,"number":24,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789549529,"updated":1789549530,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"8305fd3cd3a5dfa47e7385b75e4c9531bc43f132","branch":"main","rerun_count":0,"ref":"refs/pull/131/merge","refspec":"principal/sow43-delivery-20260916:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/131","reviewed_by":"","reviewed":0,"changed_files":["cmd/zeo/ci_worker.go","docs/sow43-worker-transition-20260916.md","internal/localci/worker_admission_host.go","internal/localci/worker_admission_multi_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transition_test.go"],"version":"3.18.1","title":"SOW43: bounded multi-repository worker admission with verified label semantics and crash-proven transition","message":"SOW43: bounded multi-repository worker admission with verified label semantics and crash-proven transition","timestamp":0,"sender":"rodriveracom","author_email":""},{"id":168,"number":23,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789524292,"updated":1789549531,"started":0,"finished":1789549531,"deploy_to":"","deploy_task":"","commit":"aa7c028690a56e54838ccdb46c65424f6d371458","branch":"main","rerun_count":0,"ref":"refs/pull/131/merge","refspec":"principal/sow43-delivery-20260916:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/131","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":24},"changed_files":["cmd/zeo/ci_worker.go","docs/sow43-worker-transition-20260916.md","internal/localci/worker_admission_host.go","internal/localci/worker_admission_multi_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transition_test.go"],"version":"3.18.1","title":"SOW43: bounded multi-repository worker admission with verified label semantics and crash-proven transition","message":"SOW43: bounded multi-repository worker admission with verified label semantics and crash-proven transition","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":166,"number":22,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789523802,"updated":1789837916,"started":0,"finished":1789837916,"deploy_to":"","deploy_task":"","commit":"df65a6c714497e45f1b7b7ed8f25824173de0caa","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/df65a6c714497e45f1b7b7ed8f25824173de0caa","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":31},"changed_files":["cmd/zeo/actor_outcome.go","docs/operator-overnight-window-20260916.md","internal/lifecycle/outcome_window.go","internal/lifecycle/outcome_window_test.go","internal/lifecycle/types.go","internal/service/outcome_admission.go","internal/service/overnight_admission_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #130 from rodriveracom/principal/overnight-window-20260916\n\nSupport an explicit eight-hour Operator outcome window bounded by ownership","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":164,"number":21,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789523733,"updated":1789523734,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"37b08d196854e115df864690c56141cfa83ee695","branch":"main","rerun_count":0,"ref":"refs/pull/130/merge","refspec":"principal/overnight-window-20260916:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/130","reviewed_by":"","reviewed":0,"changed_files":["cmd/zeo/actor_outcome.go","docs/operator-overnight-window-20260916.md","internal/lifecycle/outcome_window.go","internal/lifecycle/outcome_window_test.go","internal/lifecycle/types.go","internal/service/outcome_admission.go","internal/service/overnight_admission_test.go"],"version":"3.18.1","title":"Support an explicit eight-hour Operator outcome window bounded by ownership","message":"Support an explicit eight-hour Operator outcome window bounded by ownership","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":161,"number":20,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789521614,"updated":1789523803,"started":0,"finished":1789523803,"deploy_to":"","deploy_task":"","commit":"b16135b35c7b667d8ab77ef5e3f2fc9693d1d148","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/b16135b35c7b667d8ab77ef5e3f2fc9693d1d148","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":22},"changed_files":["cmd/zeo/actor_outcome.go","cmd/zeo/main.go","cmd/zeo/principal.go","cmd/zeo/principal_console_commands.go","cmd/zeo/principal_rotation_reconcile.go","cmd/zeo/principal_rotation_reconcile_test.go","cmd/zeo/principal_test.go","docs/operator-console-rotation-recovery-20260916.md","docs/operator-execution-continuity-20260916.md","internal/capabilities/capabilities.go","internal/capabilities/dispatch_test.go","internal/lifecycle/claude.go","internal/lifecycle/continuity_results.go","internal/lifecycle/continuity_results_test.go","internal/lifecycle/controller.go","internal/lifecycle/controller_test.go","internal/lifecycle/outcome_dispatch.go","internal/lifecycle/store.go","internal/lifecycle/types.go","internal/relay/authority.go","internal/relay/rotation_reconcile.go","internal/relay/rotation_reconcile_test.go","internal/service/coordinator.go","internal/service/outcome_admission.go","internal/service/outcome_admission_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #129 from rodriveracom/principal/coordinator-continuity-20260916\n\nCoordinator continuity: outcome dispatch admission, receipt compatibility, late-result retention, relay rotation reconcile","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":160,"number":19,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789520886,"updated":1789520887,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"313ce860ee7af995c5571d91dbd0ba68f89db9f2","branch":"main","rerun_count":0,"ref":"refs/pull/129/merge","refspec":"principal/coordinator-continuity-20260916:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/129","reviewed_by":"","reviewed":0,"changed_files":["cmd/zeo/actor_outcome.go","cmd/zeo/main.go","cmd/zeo/principal.go","cmd/zeo/principal_console_commands.go","cmd/zeo/principal_rotation_reconcile.go","cmd/zeo/principal_rotation_reconcile_test.go","cmd/zeo/principal_test.go","docs/operator-console-rotation-recovery-20260916.md","docs/operator-execution-continuity-20260916.md","internal/capabilities/capabilities.go","internal/capabilities/dispatch_test.go","internal/lifecycle/claude.go","internal/lifecycle/continuity_results.go","internal/lifecycle/continuity_results_test.go","internal/lifecycle/controller.go","internal/lifecycle/controller_test.go","internal/lifecycle/outcome_dispatch.go","internal/lifecycle/store.go","internal/lifecycle/types.go","internal/relay/authority.go","internal/relay/rotation_reconcile.go","internal/relay/rotation_reconcile_test.go","internal/service/coordinator.go","internal/service/outcome_admission.go","internal/service/outcome_admission_test.go"],"version":"3.18.1","title":"Coordinator continuity: outcome dispatch admission, receipt compatibility, late-result retention, relay rotation reconcile","message":"Coordinator continuity: outcome dispatch admission, receipt compatibility, late-result retention, relay rotation reconcile","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":156,"number":18,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789504252,"updated":1789504253,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"3dc26342612bc92d614b0280571d2d573ab053c0","branch":"main","rerun_count":0,"ref":"refs/pull/128/merge","refspec":"principal/console-terminal-v6b-20260915:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/128","reviewed_by":"","reviewed":0,"changed_files":[".release/console-receipt-repair.md","cmd/zeo/principal.go","cmd/zeo/principal_console_commands.go","cmd/zeo/principal_console_terminal_darwin.go","cmd/zeo/principal_console_terminal_other.go","cmd/zeo/principal_console_test.go","cmd/zeo/principal_console_ui.go","cmd/zeo/principal_console_ui_test.go","internal/lifecycle/actor_receipt_frame.go","internal/lifecycle/claude.go","internal/lifecycle/console_repair_contract_test.go","internal/lifecycle/console_repair_test.go"],"version":"3.18.1","title":"Deliver console terminal V4-V6 repairs for review","message":"Deliver console terminal V4-V6 repairs for review","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":153,"number":17,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789503776,"updated":1789503778,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"52f7d2601ef49dbbb80245812fbe58055892508c","branch":"main","rerun_count":0,"ref":"refs/pull/127/merge","refspec":"principal/console-terminal-v6-20260915:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/127","reviewed_by":"","reviewed":0,"changed_files":[".release/console-receipt-repair.md","cmd/zeo/principal.go","cmd/zeo/principal_console_commands.go","cmd/zeo/principal_console_terminal_darwin.go","cmd/zeo/principal_console_terminal_other.go","cmd/zeo/principal_console_test.go","cmd/zeo/principal_console_ui.go","cmd/zeo/principal_console_ui_test.go","internal/lifecycle/actor_receipt_frame.go","internal/lifecycle/claude.go","internal/lifecycle/console_repair_contract_test.go","internal/lifecycle/console_repair_test.go"],"version":"3.18.1","title":"Deliver console terminal V4-V6 repairs for review","message":"Deliver console terminal V4-V6 repairs for review","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":151,"number":16,"author":"profrod-principal","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789500486,"updated":1789521616,"started":0,"finished":1789521616,"deploy_to":"","deploy_task":"","commit":"20a700143d41f3f24a98302a71dd783aa04948d5","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/20a700143d41f3f24a98302a71dd783aa04948d5","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":20},"changed_files":[".release/principal-live-succession.md","cmd/zeo/main.go","cmd/zeo/principal.go","cmd/zeo/principal_console_test.go","cmd/zeo/principal_stop.go","cmd/zeo/principal_test.go","internal/lifecycle/actor_text_test.go","internal/lifecycle/claude.go","internal/lifecycle/codex.go","internal/lifecycle/controller.go","internal/lifecycle/store.go","internal/lifecycle/types.go"],"version":"3.18.1","title":"","message":"Merge pull request #126 from rodriveracom/principal/runtime-succession-20260915\n\nSupport live Principal succession through the managed terminal","timestamp":0,"sender":"profrod-principal","author_email":"mator+principal@aiautomators.club"},{"id":149,"number":15,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789497266,"updated":1789497267,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"1d27a904e29607d274f7db4ece9505ee361738e1","branch":"main","rerun_count":0,"ref":"refs/pull/126/merge","refspec":"principal/runtime-succession-20260915:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/126","reviewed_by":"","reviewed":0,"changed_files":[".release/principal-live-succession.md","cmd/zeo/main.go","cmd/zeo/principal.go","cmd/zeo/principal_console_test.go","cmd/zeo/principal_stop.go","cmd/zeo/principal_test.go","internal/lifecycle/actor_text_test.go","internal/lifecycle/claude.go","internal/lifecycle/codex.go","internal/lifecycle/controller.go","internal/lifecycle/store.go","internal/lifecycle/types.go"],"version":"3.18.1","title":"Support live Principal succession through the managed terminal","message":"Support live Principal succession through the managed terminal","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":146,"number":14,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789489806,"updated":1789497268,"started":0,"finished":1789497268,"deploy_to":"","deploy_task":"","commit":"3821f79fe6c79f4b6d85a9d3b40e411b12b1f7e4","branch":"main","rerun_count":0,"ref":"refs/pull/126/merge","refspec":"principal/runtime-succession-20260915:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/126","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":15},"changed_files":[".release/principal-live-succession.md","cmd/zeo/main.go","cmd/zeo/principal.go","cmd/zeo/principal_stop.go","cmd/zeo/principal_test.go"],"version":"3.18.1","title":"Support live Principal succession through the managed terminal","message":"Support live Principal succession through the managed terminal","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":143,"number":13,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789484353,"updated":1789500487,"started":0,"finished":1789500487,"deploy_to":"","deploy_task":"","commit":"6d4e9c053bd430f0725bbfab8d2fe773f306b23c","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/6d4e9c053bd430f0725bbfab8d2fe773f306b23c","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":16},"changed_files":[".release/native-custody-and-ci-diagnostics.md","cmd/zeo/ci_native.go","cmd/zeo/ci_native_custody.go","internal/delivery/github_client.go","internal/delivery/token_exchange_diagnostic_test.go","internal/nativeci/custody_offline.go","internal/nativeci/custody_offline_test.go","internal/nativeci/custody_qualification.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/runtimecutover/crash_recovery_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #125 from rodriveracom/master/runtime-woodpecker-20260914\n\nComplete native custody tools and repair CI qualification timing","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":140,"number":12,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789483215,"updated":1789483217,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"dae4a6dc518a35fb21e09f251923ae83054db611","branch":"main","rerun_count":0,"ref":"refs/pull/125/merge","refspec":"master/runtime-woodpecker-20260914:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/125","reviewed_by":"","reviewed":0,"changed_files":[".release/native-custody-and-ci-diagnostics.md","cmd/zeo/ci_native.go","cmd/zeo/ci_native_custody.go","internal/delivery/github_client.go","internal/delivery/token_exchange_diagnostic_test.go","internal/nativeci/custody_offline.go","internal/nativeci/custody_offline_test.go","internal/nativeci/custody_qualification.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/runtimecutover/crash_recovery_test.go"],"version":"3.18.1","title":"Complete native custody tools and repair CI qualification timing","message":"Complete native custody tools and repair CI qualification timing","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":137,"number":11,"author":"profrod-principal","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789482061,"updated":1789484355,"started":0,"finished":1789484355,"deploy_to":"","deploy_task":"","commit":"23f608f071ecc2d76c52e730a91afb99232d1b59","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/23f608f071ecc2d76c52e730a91afb99232d1b59","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":13},"changed_files":[".github/workflows/inference-native-engine-v2.yml",".release/codex-expired-status-transport.md",".release/codex-queued-acknowledgment.md",".release/durable-inference-outcomes.md",".release/empty-evidence-refusal-proof.md",".release/evidence-assessment-guidance.md",".release/evidence-bounded-thinking-profile.md",".release/evidence-qwen-sampling-profile.md",".release/evidence-rationale-before-assessment.md",".release/evidence-rejected-turn-queue-recovery.md",".release/evidence-source-citation-bounds.md",".release/inference-bounded-qualification-generations.md",".release/inference-codex-command-serialization.md",".release/inference-codex-malformed-receipt.md",".release/inference-codex-poll-fence.md",".release/inference-host-memory-bytes.md",".release/inference-host-revocation-command.md",".release/inference-job-filesystem-boundary.md",".release/inference-literal-claim-guidance.md",".release/inference-metal-aggregate-accounting.md",".release/inference-native-metal-custody.md",".release/inference-outcome-path-boundary.md",".release/inference-private-endpoint-retirement.md",".release/inference-profile-backend.md",".release/inference-qualified-output-request.md",".release/inference-resource-profile-binding.md",".release/inference-resource-reservations.md",".release/inference-resource-restart-proof.md",".release/inference-retirement-canonical-proof.md",".release/inference-scheduled-observation.md",".release/inference-shared-host-pool.md",".release/qwen35-research-model.md",".release/qwen35-sampling-comparison.md",".release/staged-recovery-boundary-test.md",".release/uncached-model-validation.md","cmd/zeo/inference.go","cmd/zeo/inference_revoke_test.go","cmd/zeo/main.go","internal/evidencemap/assessment_guidance.go","internal/evidencemap/map.go","internal/inferenceadapter/adapter.go","internal/inferenceadapter/evidence_citations.go","internal/inferenceadapter/evidence_citations_test.go","internal/inferenceadapter/evidence_empty_test.go","internal/inferenceadapter/evidence_format.go","internal/inferenceadapter/evidence_format_test.go","internal/inferenceadapter/evidence_qwen35_sampling_test.go","internal/inferenceadapter/evidence_reasoning_test.go","internal/inferenceadapter/evidence_sampling.go","internal/inferenceadapter/evidence_sampling_test.go","internal/inferenceadapter/response.go","internal/lifecycle/codex.go","internal/lifecycle/codex_dispatch.go","internal/lifecycle/codex_dispatch_test.go","internal/lifecycle/codex_expired_status_test.go","internal/lifecycle/codex_poll_fence_test.go","internal/lifecycle/codex_queue_timer_test.go","internal/lifecycle/codex_terminal.go","internal/lifecycle/codex_terminal_test.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_retirement.go","internal/lifecycle/endpoint_retirement_test.go","internal/lifecycle/evidence_assignment.go","internal/lifecycle/evidence_assignment_test.go","internal/lifecycle/evidence_backend.go","internal/lifecycle/evidence_backend_test.go","internal/lifecycle/evidence_canary_capacity.go","internal/lifecycle/evidence_delivery_test.go","internal/lifecycle/evidence_generation.go","internal/lifecycle/evidence_generation_test.go","internal/lifecycle/evidence_host_memory.go","internal/lifecycle/evidence_host_memory_test.go","internal/lifecycle/evidence_host_pool.go","internal/lifecycle/evidence_host_pool_test.go","internal/lifecycle/evidence_job_path_test.go","internal/lifecycle/evidence_metal_host_test.go","internal/lifecycle/evidence_model_policy.go","internal/lifecycle/evidence_model_policy_test.go","internal/lifecycle/evidence_observation.go","internal/lifecycle/evidence_observation_test.go","internal/lifecycle/evidence_outcome.go","internal/lifecycle/evidence_outcome_test.go","internal/lifecycle/evidence_ownership.go","internal/lifecycle/evidence_qwen35_sampling_test.go","internal/lifecycle/evidence_read_darwin.go","internal/lifecycle/evidence_read_linux.go","internal/lifecycle/evidence_read_test.go","internal/lifecycle/evidence_reasoning.go","internal/lifecycle/evidence_reasoning_test.go","internal/lifecycle/evidence_resources.go","internal/lifecycle/evidence_resources_test.go","internal/lifecycle/evidence_sampling_test.go","internal/lifecycle/evidence_schedule.go","internal/lifecycle/evidence_schedule_test.go","internal/lifecycle/evidence_transaction.go","internal/lifecycle/evidence_worker.go","internal/lifecycle/malformed_receipt.go","internal/lifecycle/malformed_receipt_test.go","internal/lifecycle/staffing_resource.go","internal/lifecycle/store.go","internal/lifecycle/types.go","internal/runtimecutover/crash_recovery_test.go","internal/service/coordinator.go"],"version":"3.18.1","title":"","message":"Merge pull request #123 from rodriveracom/master/runtime-inference-routine-20260913\n\nAdd bounded local inference operation and actor consumption","timestamp":0,"sender":"profrod-principal","author_email":"mator+principal@aiautomators.club"},{"id":134,"number":10,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789481836,"updated":1789481837,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"60e10dc8acaa096086dbc8210a53922fe555826c","branch":"main","rerun_count":0,"ref":"refs/pull/123/merge","refspec":"master/runtime-inference-routine-20260913:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/123","reviewed_by":"","reviewed":0,"changed_files":[".github/workflows/inference-native-engine-v2.yml",".release/codex-expired-status-transport.md",".release/codex-queued-acknowledgment.md",".release/durable-inference-outcomes.md",".release/empty-evidence-refusal-proof.md",".release/evidence-assessment-guidance.md",".release/evidence-bounded-thinking-profile.md",".release/evidence-qwen-sampling-profile.md",".release/evidence-rationale-before-assessment.md",".release/evidence-rejected-turn-queue-recovery.md",".release/evidence-source-citation-bounds.md",".release/inference-bounded-qualification-generations.md",".release/inference-codex-command-serialization.md",".release/inference-codex-malformed-receipt.md",".release/inference-codex-poll-fence.md",".release/inference-host-memory-bytes.md",".release/inference-host-revocation-command.md",".release/inference-job-filesystem-boundary.md",".release/inference-literal-claim-guidance.md",".release/inference-metal-aggregate-accounting.md",".release/inference-native-metal-custody.md",".release/inference-outcome-path-boundary.md",".release/inference-private-endpoint-retirement.md",".release/inference-profile-backend.md",".release/inference-qualified-output-request.md",".release/inference-resource-profile-binding.md",".release/inference-resource-reservations.md",".release/inference-resource-restart-proof.md",".release/inference-retirement-canonical-proof.md",".release/inference-scheduled-observation.md",".release/inference-shared-host-pool.md",".release/qwen35-research-model.md",".release/qwen35-sampling-comparison.md",".release/staged-recovery-boundary-test.md",".release/uncached-model-validation.md","cmd/zeo/inference.go","cmd/zeo/inference_revoke_test.go","cmd/zeo/main.go","internal/evidencemap/assessment_guidance.go","internal/evidencemap/map.go","internal/inferenceadapter/adapter.go","internal/inferenceadapter/evidence_citations.go","internal/inferenceadapter/evidence_citations_test.go","internal/inferenceadapter/evidence_empty_test.go","internal/inferenceadapter/evidence_format.go","internal/inferenceadapter/evidence_format_test.go","internal/inferenceadapter/evidence_qwen35_sampling_test.go","internal/inferenceadapter/evidence_reasoning_test.go","internal/inferenceadapter/evidence_sampling.go","internal/inferenceadapter/evidence_sampling_test.go","internal/inferenceadapter/response.go","internal/lifecycle/codex.go","internal/lifecycle/codex_dispatch.go","internal/lifecycle/codex_dispatch_test.go","internal/lifecycle/codex_expired_status_test.go","internal/lifecycle/codex_poll_fence_test.go","internal/lifecycle/codex_queue_timer_test.go","internal/lifecycle/codex_terminal.go","internal/lifecycle/codex_terminal_test.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_retirement.go","internal/lifecycle/endpoint_retirement_test.go","internal/lifecycle/evidence_assignment.go","internal/lifecycle/evidence_assignment_test.go","internal/lifecycle/evidence_backend.go","internal/lifecycle/evidence_backend_test.go","internal/lifecycle/evidence_canary_capacity.go","internal/lifecycle/evidence_delivery_test.go","internal/lifecycle/evidence_generation.go","internal/lifecycle/evidence_generation_test.go","internal/lifecycle/evidence_host_memory.go","internal/lifecycle/evidence_host_memory_test.go","internal/lifecycle/evidence_host_pool.go","internal/lifecycle/evidence_host_pool_test.go","internal/lifecycle/evidence_job_path_test.go","internal/lifecycle/evidence_metal_host_test.go","internal/lifecycle/evidence_model_policy.go","internal/lifecycle/evidence_model_policy_test.go","internal/lifecycle/evidence_observation.go","internal/lifecycle/evidence_observation_test.go","internal/lifecycle/evidence_outcome.go","internal/lifecycle/evidence_outcome_test.go","internal/lifecycle/evidence_ownership.go","internal/lifecycle/evidence_qwen35_sampling_test.go","internal/lifecycle/evidence_read_darwin.go","internal/lifecycle/evidence_read_linux.go","internal/lifecycle/evidence_read_test.go","internal/lifecycle/evidence_reasoning.go","internal/lifecycle/evidence_reasoning_test.go","internal/lifecycle/evidence_resources.go","internal/lifecycle/evidence_resources_test.go","internal/lifecycle/evidence_sampling_test.go","internal/lifecycle/evidence_schedule.go","internal/lifecycle/evidence_schedule_test.go","internal/lifecycle/evidence_transaction.go","internal/lifecycle/evidence_worker.go","internal/lifecycle/malformed_receipt.go","internal/lifecycle/malformed_receipt_test.go","internal/lifecycle/staffing_resource.go","internal/lifecycle/store.go","internal/lifecycle/types.go","internal/runtimecutover/crash_recovery_test.go","internal/service/coordinator.go"],"version":"3.18.1","title":"Add bounded local inference operation and actor consumption","message":"Add bounded local inference operation and actor consumption","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":133,"number":9,"author":"profrod-principal","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789481421,"updated":1789482063,"started":0,"finished":1789482063,"deploy_to":"","deploy_task":"","commit":"0b3d64ff31fd61c6abf04150114c12c8f270441b","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/0b3d64ff31fd61c6abf04150114c12c8f270441b","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":11},"changed_files":[".github/workflows/operator-native.yml",".release/go-only-branch-reconciliation-20260912.md","Makefile","app/Operator/OperatorCalendarRecording.swift","app/Operator/OperatorCapturedSource.swift","app/Operator/OperatorControls.swift","app/Operator/OperatorDocument.swift","app/Operator/OperatorDocumentAssets.swift","app/Operator/OperatorDocumentExport.swift","app/Operator/OperatorDocumentStore.swift","app/Operator/OperatorLocalCapabilities.swift","app/Operator/OperatorMeetingCapture.swift","app/Operator/OperatorMeetingSession.swift","app/Operator/OperatorPromotionBodies.swift","app/Operator/OperatorPromotionExecutor.swift","app/Operator/OperatorPromotionGateway.swift","app/Operator/OperatorPromotionNativeHistory.swift","app/Operator/OperatorPromotionPlan.swift","app/Operator/OperatorPromotionPreview.swift","app/Operator/OperatorPromotionRecoveryStatus.swift","app/Operator/OperatorPromotionUndo.swift","app/Operator/OperatorPromotionUndoUI.swift","app/Operator/OperatorRecordingContext.swift","app/Operator/OperatorRecordingExcerpt.swift","app/Operator/OperatorRecordingPlayer.swift","app/Operator/OperatorRichAttachments.swift","app/Operator/OperatorRichEditor.swift","app/Operator/OperatorShell.swift","app/Operator/OperatorSourceActions.swift","app/Operator/OperatorSourceGateway.swift","app/Operator/OperatorSourceResolution.swift","app/Operator/OperatorSourceSelection.swift","app/Operator/OperatorSummaryInsertion.swift","app/Operator/OperatorTaskLinks.swift","app/Operator/OperatorTranscriptCorrection.swift","app/Operator/OperatorTranscriptCorrectionField.swift","app/Operator/OperatorTranscriptReview.swift","app/Operator/OperatorWorkViews.swift","app/Operator/OperatorWorkspace.swift","app/Operator/OperatorWorkspaceMigration.swift","app/Operator/OperatorWorkspaceViews.swift","app/Operator/OperatorWritingCapture.swift","app/Operator/OperatorWritingClipboard.swift","app/Operator/OperatorWritingDictation.swift","app/Operator/OperatorWritingGateway.swift","app/Operator/OperatorWritingPromotion.swift","app/Operator/OperatorWritingSource.swift","app/Operator/OperatorWritingSync.swift","app/Operator/test-legacy-writing-v1.sh","app/Operator/test-legacy-writing-v2.sh","app/Operator/test-summary-insertion-v1.sh","app/Operator/test-summary-insertion-v2.sh","app/Operator/test-summary-insertion-v3.sh","app/Operator/test-writing-dictation-v1.sh","app/Operator/test-writing-dictation-v2.sh","app/OperatorTests/OperatorCaptureTests.swift","app/OperatorTests/OperatorDocumentTests.swift","app/OperatorTests/OperatorLegacyWritingIntegrationTests.swift","app/OperatorTests/OperatorMeetingSessionTests.swift","app/OperatorTests/OperatorMeetingTranscriptionSessionTests.swift","app/OperatorTests/OperatorPromotionIntegrationTests.swift","app/OperatorTests/OperatorPromotionTests.swift","app/OperatorTests/OperatorSourceGatewayTests.swift","app/OperatorTests/OperatorSourceTests.swift","app/OperatorTests/OperatorSummaryInsertionTests.swift","app/OperatorTests/OperatorTranscriptCorrectionFieldTests.swift","app/OperatorTests/OperatorWorkspaceMigrationTests.swift","app/OperatorTests/OperatorWorkspaceTests.swift","app/OperatorTests/OperatorWritingDictationTests.swift","app/Support/InstallerLayout.swift","app/Support/InstallerLayoutTests.swift","app/Support/test-installer-layout-venues-v1.sh","app/Support/test-installer-layout-venues-v2.sh","app/ZEOPlayground/Meeting/LiveSpeechTranscriber.swift","app/ZEOPlayground/Meeting/LocalRecordingTranscriber.swift","app/ZEOPlayground/Meeting/MeetingArchivedAudio.swift","app/ZEOPlayground/Meeting/MeetingArchivedAudioFile.swift","app/ZEOPlayground/Meeting/MeetingArchivedTranscriber.swift","app/ZEOPlayground/Meeting/MeetingAudioArchive.swift","app/ZEOPlayground/Meeting/MeetingAudioPlayback.swift","app/ZEOPlayground/Meeting/MeetingCapture.swift","app/ZEOPlayground/Meeting/MeetingFinalization.swift","app/ZEOPlayground/Meeting/MeetingLiveTranscriptionRelay.swift","app/ZEOPlayground/Meeting/MeetingRecord.swift","app/ZEOPlayground/Meeting/MeetingStore.swift","app/ZEOPlayground/Meeting/MeetingSummary.swift","app/ZEOPlayground/Meeting/MeetingSummaryRuntime.swift","app/ZEOPlayground/Meeting/MeetingTranscriptVersions.swift","app/ZEOPlayground/Meeting/MeetingTranscriptWriter.swift","app/ZEOPlayground/Meeting/MeetingTranscriptionJob.swift","app/ZEOPlayground/Voice/VoiceCapture.swift","app/ZEOPlayground/test-live-speech-transcriber-v2.sh","app/ZEOPlayground/test-local-summary-v3.sh","app/ZEOPlayground/test-playground-v14.sh","app/ZEOPlayground/test-recording-transcriber-v3.sh","app/ZEOPlaygroundTests/LiveSpeechTranscriberSmoke.swift","app/ZEOPlaygroundTests/MeetingArchivedAudioTests.swift","app/ZEOPlaygroundTests/MeetingArchivedTranscriberSmoke.swift","app/ZEOPlaygroundTests/MeetingAudioArchiveTests.swift","app/ZEOPlaygroundTests/MeetingAudioPlaybackTests.swift","app/ZEOPlaygroundTests/MeetingFinalizationTests.swift","app/ZEOPlaygroundTests/MeetingImportTests.swift","app/ZEOPlaygroundTests/MeetingStartupTests.swift","app/ZEOPlaygroundTests/MeetingStoreTests.swift","app/ZEOPlaygroundTests/MeetingTranscriptVersionTests.swift","app/ZEOPlaygroundTests/MeetingTranscriptWriterTests.swift","app/ZEOPlaygroundTests/MeetingTranscriptionJobTests.swift","app/ZEOPlaygroundTests/RecordingCompanionTests.swift","app/ZEOPlaygroundTests/VoiceCaptureLifecycleTests.swift","docs/migration/installer-layout-abi-review-20260912-v1.md","docs/migration/installer-layout-abi-review-20260912-v2.md","docs/migration/installer-layout-abi-review-20260912-v3.md","docs/migration/installer-layout-abi-review-20260912-v4.md","docs/migration/installer-layout-abi-review-20260912-v5.md","docs/migration/installer-layout-abi-review-20260912-v6.md","docs/migration/installer-layout-abi-review-20260912-v7.md","docs/migration/installer-layout-abi-review-20260912-v8.md","docs/migration/installer-layout-swift-sdk-20260912-v1.md","docs/migration/installer-layout-swift-sdk-20260912-v2.md","docs/migration/installer-layout-swift-sdk-20260912-v3.md","docs/migration/installer-layout-swift-sdk-20260912-v4.md","docs/migration/installer-layout-swift-sdk-20260912-v5.md","docs/migration/installer-layout-swift-sdk-20260912-v6.md","docs/migration/internal-operations-integration-20260912-v1.md","docs/migration/internal-operations-integration-review-20260912-v1.md","docs/migration/internal-operations-integration-review-20260912-v2.md","docs/migration/internal-operations-integration-review-20260912-v3.md","docs/migration/internal-operations-renderer-prerequisite-20260912-v1.md","docs/migration/operator-native-workflow-validation-20260912-v1.md","docs/migration/operator-shell-expression-decomposition-20260912-v1.md","docs/migration/operator-shell-expression-review-20260912-v1.md","docs/migration/operator-shell-expression-review-20260912-v2.md"],"version":"3.18.1","title":"","message":"Merge pull request #113 from rodriveracom/principal/runtime-go-only-reconciliation-20260912-v2\n\nIntegrate Swift app workflows and qualify the native installer","timestamp":0,"sender":"profrod-principal","author_email":"mator+principal@aiautomators.club"},{"id":131,"number":8,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789481188,"updated":1789481189,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"b669ecefdfc19066f764acaa3eb0fb24d08456a9","branch":"main","rerun_count":0,"ref":"refs/pull/113/merge","refspec":"principal/runtime-go-only-reconciliation-20260912-v2:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/113","reviewed_by":"","reviewed":0,"changed_files":[".github/workflows/operator-native.yml",".release/go-only-branch-reconciliation-20260912.md","Makefile","app/Operator/OperatorCalendarRecording.swift","app/Operator/OperatorCapturedSource.swift","app/Operator/OperatorControls.swift","app/Operator/OperatorDocument.swift","app/Operator/OperatorDocumentAssets.swift","app/Operator/OperatorDocumentExport.swift","app/Operator/OperatorDocumentStore.swift","app/Operator/OperatorLocalCapabilities.swift","app/Operator/OperatorMeetingCapture.swift","app/Operator/OperatorMeetingSession.swift","app/Operator/OperatorPromotionBodies.swift","app/Operator/OperatorPromotionExecutor.swift","app/Operator/OperatorPromotionGateway.swift","app/Operator/OperatorPromotionNativeHistory.swift","app/Operator/OperatorPromotionPlan.swift","app/Operator/OperatorPromotionPreview.swift","app/Operator/OperatorPromotionRecoveryStatus.swift","app/Operator/OperatorPromotionUndo.swift","app/Operator/OperatorPromotionUndoUI.swift","app/Operator/OperatorRecordingContext.swift","app/Operator/OperatorRecordingExcerpt.swift","app/Operator/OperatorRecordingPlayer.swift","app/Operator/OperatorRichAttachments.swift","app/Operator/OperatorRichEditor.swift","app/Operator/OperatorShell.swift","app/Operator/OperatorSourceActions.swift","app/Operator/OperatorSourceGateway.swift","app/Operator/OperatorSourceResolution.swift","app/Operator/OperatorSourceSelection.swift","app/Operator/OperatorSummaryInsertion.swift","app/Operator/OperatorTaskLinks.swift","app/Operator/OperatorTranscriptCorrection.swift","app/Operator/OperatorTranscriptCorrectionField.swift","app/Operator/OperatorTranscriptReview.swift","app/Operator/OperatorWorkViews.swift","app/Operator/OperatorWorkspace.swift","app/Operator/OperatorWorkspaceMigration.swift","app/Operator/OperatorWorkspaceViews.swift","app/Operator/OperatorWritingCapture.swift","app/Operator/OperatorWritingClipboard.swift","app/Operator/OperatorWritingDictation.swift","app/Operator/OperatorWritingGateway.swift","app/Operator/OperatorWritingPromotion.swift","app/Operator/OperatorWritingSource.swift","app/Operator/OperatorWritingSync.swift","app/Operator/test-legacy-writing-v1.sh","app/Operator/test-legacy-writing-v2.sh","app/Operator/test-summary-insertion-v1.sh","app/Operator/test-summary-insertion-v2.sh","app/Operator/test-summary-insertion-v3.sh","app/Operator/test-writing-dictation-v1.sh","app/Operator/test-writing-dictation-v2.sh","app/OperatorTests/OperatorCaptureTests.swift","app/OperatorTests/OperatorDocumentTests.swift","app/OperatorTests/OperatorLegacyWritingIntegrationTests.swift","app/OperatorTests/OperatorMeetingSessionTests.swift","app/OperatorTests/OperatorMeetingTranscriptionSessionTests.swift","app/OperatorTests/OperatorPromotionIntegrationTests.swift","app/OperatorTests/OperatorPromotionTests.swift","app/OperatorTests/OperatorSourceGatewayTests.swift","app/OperatorTests/OperatorSourceTests.swift","app/OperatorTests/OperatorSummaryInsertionTests.swift","app/OperatorTests/OperatorTranscriptCorrectionFieldTests.swift","app/OperatorTests/OperatorWorkspaceMigrationTests.swift","app/OperatorTests/OperatorWorkspaceTests.swift","app/OperatorTests/OperatorWritingDictationTests.swift","app/Support/InstallerLayout.swift","app/Support/InstallerLayoutTests.swift","app/Support/test-installer-layout-venues-v1.sh","app/Support/test-installer-layout-venues-v2.sh","app/ZEOPlayground/Meeting/LiveSpeechTranscriber.swift","app/ZEOPlayground/Meeting/LocalRecordingTranscriber.swift","app/ZEOPlayground/Meeting/MeetingArchivedAudio.swift","app/ZEOPlayground/Meeting/MeetingArchivedAudioFile.swift","app/ZEOPlayground/Meeting/MeetingArchivedTranscriber.swift","app/ZEOPlayground/Meeting/MeetingAudioArchive.swift","app/ZEOPlayground/Meeting/MeetingAudioPlayback.swift","app/ZEOPlayground/Meeting/MeetingCapture.swift","app/ZEOPlayground/Meeting/MeetingFinalization.swift","app/ZEOPlayground/Meeting/MeetingLiveTranscriptionRelay.swift","app/ZEOPlayground/Meeting/MeetingRecord.swift","app/ZEOPlayground/Meeting/MeetingStore.swift","app/ZEOPlayground/Meeting/MeetingSummary.swift","app/ZEOPlayground/Meeting/MeetingSummaryRuntime.swift","app/ZEOPlayground/Meeting/MeetingTranscriptVersions.swift","app/ZEOPlayground/Meeting/MeetingTranscriptWriter.swift","app/ZEOPlayground/Meeting/MeetingTranscriptionJob.swift","app/ZEOPlayground/Voice/VoiceCapture.swift","app/ZEOPlayground/test-live-speech-transcriber-v2.sh","app/ZEOPlayground/test-local-summary-v3.sh","app/ZEOPlayground/test-playground-v14.sh","app/ZEOPlayground/test-recording-transcriber-v3.sh","app/ZEOPlaygroundTests/LiveSpeechTranscriberSmoke.swift","app/ZEOPlaygroundTests/MeetingArchivedAudioTests.swift","app/ZEOPlaygroundTests/MeetingArchivedTranscriberSmoke.swift","app/ZEOPlaygroundTests/MeetingAudioArchiveTests.swift","app/ZEOPlaygroundTests/MeetingAudioPlaybackTests.swift","app/ZEOPlaygroundTests/MeetingFinalizationTests.swift","app/ZEOPlaygroundTests/MeetingImportTests.swift","app/ZEOPlaygroundTests/MeetingStartupTests.swift","app/ZEOPlaygroundTests/MeetingStoreTests.swift","app/ZEOPlaygroundTests/MeetingTranscriptVersionTests.swift","app/ZEOPlaygroundTests/MeetingTranscriptWriterTests.swift","app/ZEOPlaygroundTests/MeetingTranscriptionJobTests.swift","app/ZEOPlaygroundTests/RecordingCompanionTests.swift","app/ZEOPlaygroundTests/VoiceCaptureLifecycleTests.swift","docs/migration/installer-layout-abi-review-20260912-v1.md","docs/migration/installer-layout-abi-review-20260912-v2.md","docs/migration/installer-layout-abi-review-20260912-v3.md","docs/migration/installer-layout-abi-review-20260912-v4.md","docs/migration/installer-layout-abi-review-20260912-v5.md","docs/migration/installer-layout-abi-review-20260912-v6.md","docs/migration/installer-layout-abi-review-20260912-v7.md","docs/migration/installer-layout-abi-review-20260912-v8.md","docs/migration/installer-layout-swift-sdk-20260912-v1.md","docs/migration/installer-layout-swift-sdk-20260912-v2.md","docs/migration/installer-layout-swift-sdk-20260912-v3.md","docs/migration/installer-layout-swift-sdk-20260912-v4.md","docs/migration/installer-layout-swift-sdk-20260912-v5.md","docs/migration/installer-layout-swift-sdk-20260912-v6.md","docs/migration/internal-operations-integration-20260912-v1.md","docs/migration/internal-operations-integration-review-20260912-v1.md","docs/migration/internal-operations-integration-review-20260912-v2.md","docs/migration/internal-operations-integration-review-20260912-v3.md","docs/migration/internal-operations-renderer-prerequisite-20260912-v1.md","docs/migration/operator-native-workflow-validation-20260912-v1.md","docs/migration/operator-shell-expression-decomposition-20260912-v1.md","docs/migration/operator-shell-expression-review-20260912-v1.md","docs/migration/operator-shell-expression-review-20260912-v2.md"],"version":"3.18.1","title":"Integrate Swift app workflows and qualify the native installer","message":"Integrate Swift app workflows and qualify the native installer","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":128,"number":7,"author":"profrod-principal","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789480382,"updated":1789481423,"started":0,"finished":1789481423,"deploy_to":"","deploy_task":"","commit":"a0b4f9741587fde1db9a40d7bb13966406952a52","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/a0b4f9741587fde1db9a40d7bb13966406952a52","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":9},"changed_files":[".release/ci-external-storage-admission.md",".release/managed-console-retirement.md",".release/native-ci-publication.md",".release/server-ci-lifecycle.md",".release/woodpecker-server-observation.md",".release/worker-restart-admission.md",".woodpecker/runtime-go-v1.yml","cmd/zeo/ci.go","cmd/zeo/ci_local.go","cmd/zeo/ci_native.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","internal/delivery/local_ci.go","internal/delivery/receipt_candidate.go","internal/delivery/receipt_candidate_test.go","internal/delivery/server_ci_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/delivery/server_source.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/localci/external_storage.go","internal/localci/external_storage_test.go","internal/localci/model.go","internal/localci/publication_lock.go","internal/localci/publication_lock_test.go","internal/localci/runner.go","internal/localci/server_inventory.go","internal/localci/server_observer.go","internal/localci/server_observer_test.go","internal/localci/server_policy.go","internal/localci/server_policy_test.go","internal/localci/server_range_test.go","internal/localci/server_trigger_guard.go","internal/localci/server_trigger_guard_test.go","internal/localci/source_bundle.go","internal/localci/source_bundle_test.go","internal/localci/worker_admission.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_firewall.go","internal/localci/worker_firewall_test.go","internal/localci/worker_shutdown_test.go","internal/localci/worker_socket.go","internal/localci/worker_socket_test.go","internal/nativeci/delivery_adapter.go","internal/nativeci/publication_retirement.go","internal/nativeci/publication_retirement_test.go","internal/nativecontroller/README.md","internal/nativecontroller/cleanup_diagnostic.go","internal/nativecontroller/cleanup_diagnostic_test.go","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/publish/publish.go","internal/publish/publish_test.go","internal/publish/source_bundle_test.go","internal/relay/authority.go","internal/relay/console_retirement_test.go","internal/service/local_ci.go"],"version":"3.18.1","title":"","message":"Merge pull request #124 from rodriveracom/master/runtime-woodpecker-20260914\n\nQualify CI through standing Go lifecycle and worker recovery","timestamp":0,"sender":"profrod-principal","author_email":"mator+principal@aiautomators.club"},{"id":114,"number":5,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789436913,"updated":1789483217,"started":0,"finished":1789483217,"deploy_to":"","deploy_task":"","commit":"fc7674464271bf336b9e6a3a6bd31b3dc7016f3d","branch":"main","rerun_count":0,"ref":"refs/pull/124/merge","refspec":"master/runtime-woodpecker-20260914:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/124","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":12},"changed_files":[".release/ci-external-storage-admission.md",".release/managed-console-retirement.md",".release/native-ci-publication.md",".release/server-ci-lifecycle.md",".release/woodpecker-server-observation.md",".release/worker-restart-admission.md",".woodpecker/runtime-go-v1.yml","cmd/zeo/ci.go","cmd/zeo/ci_local.go","cmd/zeo/ci_native.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","internal/delivery/local_ci.go","internal/delivery/receipt_candidate.go","internal/delivery/receipt_candidate_test.go","internal/delivery/server_ci_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/delivery/server_source.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/localci/external_storage.go","internal/localci/external_storage_test.go","internal/localci/model.go","internal/localci/publication_lock.go","internal/localci/publication_lock_test.go","internal/localci/runner.go","internal/localci/server_inventory.go","internal/localci/server_observer.go","internal/localci/server_observer_test.go","internal/localci/server_policy.go","internal/localci/server_policy_test.go","internal/localci/server_range_test.go","internal/localci/server_trigger_guard.go","internal/localci/server_trigger_guard_test.go","internal/localci/source_bundle.go","internal/localci/source_bundle_test.go","internal/localci/worker_admission.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_firewall.go","internal/localci/worker_firewall_test.go","internal/localci/worker_shutdown_test.go","internal/localci/worker_socket.go","internal/localci/worker_socket_test.go","internal/nativeci/delivery_adapter.go","internal/nativeci/publication_retirement.go","internal/nativeci/publication_retirement_test.go","internal/nativecontroller/README.md","internal/nativecontroller/cleanup_diagnostic.go","internal/nativecontroller/cleanup_diagnostic_test.go","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/publish/publish.go","internal/publish/publish_test.go","internal/publish/source_bundle_test.go","internal/relay/authority.go","internal/relay/console_retirement_test.go","internal/service/local_ci.go"],"version":"3.18.1","title":"Qualify CI through standing Go lifecycle and worker recovery","message":"Qualify CI through standing Go lifecycle and worker recovery","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":111,"number":4,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789435480,"updated":1789436914,"started":0,"finished":1789436914,"deploy_to":"","deploy_task":"","commit":"e1b65659e0e656f641736188e7cfa5c40ae4b8e5","branch":"main","rerun_count":0,"ref":"refs/pull/124/merge","refspec":"master/runtime-woodpecker-20260914:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/124","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":5},"changed_files":[".release/ci-external-storage-admission.md",".release/managed-console-retirement.md",".release/native-ci-publication.md",".release/server-ci-lifecycle.md",".release/woodpecker-server-observation.md",".release/worker-restart-admission.md",".woodpecker/runtime-go-v1.yml","cmd/zeo/ci.go","cmd/zeo/ci_local.go","cmd/zeo/ci_native.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","internal/delivery/local_ci.go","internal/delivery/receipt_candidate.go","internal/delivery/receipt_candidate_test.go","internal/delivery/server_ci_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/delivery/server_source.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/localci/external_storage.go","internal/localci/external_storage_test.go","internal/localci/model.go","internal/localci/publication_lock.go","internal/localci/publication_lock_test.go","internal/localci/runner.go","internal/localci/server_inventory.go","internal/localci/server_observer.go","internal/localci/server_observer_test.go","internal/localci/server_policy.go","internal/localci/server_policy_test.go","internal/localci/server_range_test.go","internal/localci/server_trigger_guard.go","internal/localci/server_trigger_guard_test.go","internal/localci/source_bundle.go","internal/localci/source_bundle_test.go","internal/localci/worker_admission.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_firewall.go","internal/localci/worker_firewall_test.go","internal/localci/worker_shutdown_test.go","internal/localci/worker_socket.go","internal/localci/worker_socket_test.go","internal/nativeci/delivery_adapter.go","internal/nativeci/publication_retirement.go","internal/nativeci/publication_retirement_test.go","internal/nativecontroller/README.md","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/publish/publish.go","internal/publish/publish_test.go","internal/publish/source_bundle_test.go","internal/relay/authority.go","internal/relay/console_retirement_test.go","internal/service/local_ci.go"],"version":"3.18.1","title":"Qualify CI through standing Go lifecycle and worker recovery","message":"Qualify CI through standing Go lifecycle and worker recovery","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":106,"number":3,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789432944,"updated":1789435481,"started":0,"finished":1789435481,"deploy_to":"","deploy_task":"","commit":"e47098c30d6ae7b3b9ba4b301203bcd2989f4fa5","branch":"main","rerun_count":0,"ref":"refs/pull/124/merge","refspec":"master/runtime-woodpecker-20260914:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/124","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":4},"changed_files":[".release/ci-external-storage-admission.md",".release/managed-console-retirement.md",".release/native-ci-publication.md",".release/server-ci-lifecycle.md",".release/woodpecker-server-observation.md",".release/worker-restart-admission.md",".woodpecker/runtime-go-v1.yml","cmd/zeo/ci.go","cmd/zeo/ci_local.go","cmd/zeo/ci_native.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","internal/delivery/local_ci.go","internal/delivery/receipt_candidate.go","internal/delivery/receipt_candidate_test.go","internal/delivery/server_ci_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/delivery/server_source.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/localci/external_storage.go","internal/localci/external_storage_test.go","internal/localci/model.go","internal/localci/publication_lock.go","internal/localci/publication_lock_test.go","internal/localci/runner.go","internal/localci/server_inventory.go","internal/localci/server_observer.go","internal/localci/server_observer_test.go","internal/localci/server_policy.go","internal/localci/server_policy_test.go","internal/localci/server_range_test.go","internal/localci/server_trigger_guard.go","internal/localci/server_trigger_guard_test.go","internal/localci/worker_admission.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_firewall.go","internal/localci/worker_firewall_test.go","internal/localci/worker_shutdown_test.go","internal/localci/worker_socket.go","internal/localci/worker_socket_test.go","internal/nativeci/delivery_adapter.go","internal/nativeci/publication_retirement.go","internal/nativeci/publication_retirement_test.go","internal/nativecontroller/README.md","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/relay/authority.go","internal/relay/console_retirement_test.go","internal/service/local_ci.go"],"version":"3.18.1","title":"Qualify CI through standing Go lifecycle and worker recovery","message":"Qualify CI through standing Go lifecycle and worker recovery","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":101,"number":2,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789428583,"updated":1789432945,"started":0,"finished":1789432945,"deploy_to":"","deploy_task":"","commit":"f5bcc247afae03103eaf53c63976dc9177da13b3","branch":"main","rerun_count":0,"ref":"refs/pull/124/merge","refspec":"master/runtime-woodpecker-20260914:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/124","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":3},"changed_files":[".release/ci-external-storage-admission.md",".release/managed-console-retirement.md",".release/native-ci-publication.md",".release/server-ci-lifecycle.md",".release/woodpecker-server-observation.md",".release/worker-restart-admission.md",".woodpecker/runtime-go-v1.yml","cmd/zeo/ci.go","cmd/zeo/ci_local.go","cmd/zeo/ci_native.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","internal/delivery/local_ci.go","internal/delivery/receipt_candidate.go","internal/delivery/receipt_candidate_test.go","internal/delivery/server_ci_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/delivery/server_source.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/localci/external_storage.go","internal/localci/external_storage_test.go","internal/localci/model.go","internal/localci/publication_lock.go","internal/localci/publication_lock_test.go","internal/localci/runner.go","internal/localci/server_inventory.go","internal/localci/server_observer.go","internal/localci/server_observer_test.go","internal/localci/server_policy.go","internal/localci/server_policy_test.go","internal/localci/server_range_test.go","internal/localci/server_trigger_guard.go","internal/localci/server_trigger_guard_test.go","internal/localci/worker_admission.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_firewall.go","internal/localci/worker_firewall_test.go","internal/localci/worker_shutdown_test.go","internal/localci/worker_socket.go","internal/localci/worker_socket_test.go","internal/nativeci/delivery_adapter.go","internal/nativecontroller/README.md","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/relay/authority.go","internal/relay/console_retirement_test.go","internal/service/local_ci.go"],"version":"3.18.1","title":"Qualify CI through standing Go lifecycle and worker recovery","message":"Qualify CI through standing Go lifecycle and worker recovery","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":98,"number":1,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789426747,"updated":1789428585,"started":0,"finished":1789428585,"deploy_to":"","deploy_task":"","commit":"060cd80010031abec82396d89043c48fe32768f7","branch":"main","rerun_count":0,"ref":"refs/pull/124/merge","refspec":"master/runtime-woodpecker-20260914:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/124","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":2},"changed_files":[".release/ci-external-storage-admission.md",".release/managed-console-retirement.md",".release/native-ci-publication.md",".release/server-ci-lifecycle.md",".release/woodpecker-server-observation.md",".release/worker-restart-admission.md",".woodpecker/runtime-go-v1.yml","cmd/zeo/ci.go","cmd/zeo/ci_local.go","cmd/zeo/ci_native.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","internal/delivery/local_ci.go","internal/delivery/receipt_candidate.go","internal/delivery/receipt_candidate_test.go","internal/delivery/server_ci_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/delivery/server_source.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/localci/external_storage.go","internal/localci/external_storage_test.go","internal/localci/model.go","internal/localci/publication_lock.go","internal/localci/publication_lock_test.go","internal/localci/runner.go","internal/localci/server_inventory.go","internal/localci/server_observer.go","internal/localci/server_observer_test.go","internal/localci/server_policy.go","internal/localci/server_policy_test.go","internal/localci/server_range_test.go","internal/localci/server_trigger_guard.go","internal/localci/server_trigger_guard_test.go","internal/localci/worker_admission.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_firewall.go","internal/localci/worker_firewall_test.go","internal/localci/worker_shutdown_test.go","internal/localci/worker_socket.go","internal/localci/worker_socket_test.go","internal/nativeci/delivery_adapter.go","internal/relay/authority.go","internal/relay/console_retirement_test.go","internal/service/local_ci.go"],"version":"3.18.1","title":"Qualify CI through standing Go lifecycle and worker recovery","message":"Qualify CI through standing Go lifecycle and worker recovery","timestamp":0,"sender":"profrod-principal","author_email":""}]
```

## Evidence 29: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/readiness-1707749820/readiness-07.json

SHA256 `e9646fc5f959d6a1726e4abdba16a4521eaf410cff7ff0ac374d066fa1cac6fa`

```text
0001: {
0002:   "agent_id": 4,
0003:   "evidence_directory": "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/readiness-1707749820",
0004:   "evidence_sha256": {
0005:     "agent4.json": "20e0758e6a63c052f8be8ace030fc52081ff54a0bc7941b7d1f577f32439f2cd",
0006:     "capacity.json": "8f36ef81c97b15f6b7ed0c7c0f5b447468916716d1f56f2729388462a11bb809",
0007:     "gate-logs.json": "f46b9f4d94b650103c85a96f9410667c212a86acd0ebc9960f2dd007bccd8598",
0008:     "gate-logs.txt": "eccb65228eb5bca982d6821279e2ee9b389442c7505ef06140822a650a6e350a",
0009:     "guest-runtime.txt": "12dbffe4cd64c7b0c26e2d2b98454004cd27a57f42bd2d4b73f2b5b2e2e79065",
0010:     "launchd.txt": "a7b50f312b534914c6c346aadf0c67afe094c3b4b493bfc41a8c828eef857e50",
0011:     "observation0.json": "09a6a59d72852bf349ac7682de81986a86c2941047f2f8bd48090ed9ed38a941",
0012:     "observation1.json": "5a9ff3998c2d8e001186b12c2ee262d117cdbc2e6f22364ef2782f50634e962b",
0013:     "owner.json": "7cccfe88ceea328b5b7a9064057be23dd174239dcdc72b27ad3084d327cb76f0",
0014:     "pipeline-list.json": "63c11c8ca1f38fa90754ad4736308cb020deeffb8c3adca71bdf45c605516934",
0015:     "selected-pipeline.json": "1be8e3735b3f3e55f293e32b3569bd64d0830c03003a4549d73735eff76929d4"
0016:   },
0017:   "gate_step_id": 481,
0018:   "observed_at": "2026-09-20T21:21:16.58121Z",
0019:   "pipeline_id": 383,
0020:   "pipeline_number": 47,
0021:   "pool": "zeo-org-20260920",
0022:   "real_pipeline_observed": true,
0023:   "repository_id": 2,
0024:   "worker_policy_id": "org-runtime-worker-20260920-v3",
0025:   "worker_state": "ENABLED",
0026:   "workflow_id": 118
0027: }
```

## Evidence 30: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/readiness-1707749820/selected-pipeline.json

SHA256 `1be8e3735b3f3e55f293e32b3569bd64d0830c03003a4549d73735eff76929d4`

```text
0001: {"id":383,"number":47,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"success","errors":null,"created":1789913813,"updated":1789933242,"started":1789932877,"finished":1789933242,"deploy_to":"","deploy_task":"","commit":"6f26535b63460b25665f5b4ea17f1dcd72e05b35","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/6f26535b63460b25665f5b4ea17f1dcd72e05b35","reviewed_by":"","reviewed":0,"workflows":[{"id":118,"pipeline_id":383,"pid":1,"name":"runtime-go-v1","state":"success","started":1789932877,"finished":1789933242,"agent_id":4,"children":[{"id":480,"uuid":"01M2ZJTN8KR3HS6N6N93T5NBQ4","pipeline_id":383,"pid":2,"ppid":1,"name":"git","state":"success","exit_code":0,"started":1789932878,"finished":1789932882,"type":"clone"},{"id":481,"uuid":"01M2ZJTN8MMM2CSNX05EQFYVM3","pipeline_id":383,"pid":3,"ppid":1,"name":"runtime-full-go-gate","state":"success","exit_code":0,"started":1789932882,"finished":1789933242,"type":"commands"}]}],"changed_files":[".release/org-pool-r9-20260920.md",".woodpecker/runtime-go-v1.yml","internal/localci/external_storage.go","internal/localci/worker_admission_host.go","internal/localci/worker_control_root_test.go","internal/localci/worker_live_preconditions_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #137 from rodriveracom/principal/org-pool-r9-20260920\n\nAdmit fresh worker venues with isolated pool and pinned control transport","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"}
```

## Evidence 31: /Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller/internal/delivery/server_lifecycle.go

SHA256 `f5f0fab7cde531bef80c7e6e3bcfe4a4b9a2b4ee0f9c3996fc2b2eceefa1d300`

```text
0001: package delivery
0002: 
0003: import (
0004: 	"context"
0005: 	"errors"
0006: 	"fmt"
0007: 	"os"
0008: 	"path/filepath"
0009: 	"strconv"
0010: 	"time"
0011: 
0012: 	"github.com/zeroemployeeorg/zero-employee/internal/localci"
0013: 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
0014: )
0015: 
0016: // ServerLifecyclePolicy is private installed authority. Candidate configuration
0017: // cannot select its own observer, publisher, source bounds or trusted template.
0018: type ServerLifecyclePolicy struct {
0019: 	Schema               string `json:"schema"`
0020: 	ID                   string `json:"id"`
0021: 	TemplatePlanID       string `json:"template_plan_id"`
0022: 	TemplateDigest       string `json:"template_digest"`
0023: 	PublisherPolicyID    string `json:"publisher_policy_id"`
0024: 	PublisherDigest      string `json:"publisher_digest"`
0025: 	FirstPipeline        int64  `json:"first_pipeline"`
0026: 	MaxCandidates        int    `json:"max_candidates"`
0027: 	MaxSourceBytes       int64  `json:"max_source_bytes"`
0028: 	MaxRequests          int    `json:"max_requests"`
0029: 	MaxStoredSourceBytes int64  `json:"max_stored_source_bytes"`
0030: 	FetchTimeoutSeconds  int    `json:"fetch_timeout_seconds"`
0031: }
0032: 
0033: func (p ServerLifecyclePolicy) validate() error {
0034: 	if p.MaxRequests < 1 || p.MaxRequests > 10000 || p.MaxSourceBytes > 256<<20 || p.MaxStoredSourceBytes < p.MaxSourceBytes || p.MaxStoredSourceBytes > 4<<30 {
0035: 		return errors.New("ci.server_lifecycle_storage_bounds_invalid")
0036: 	}
0037: 	if p.Schema != "zeo.server-lifecycle-policy/v1" || !authorityName(p.ID) || !authorityName(p.TemplatePlanID) || !authorityName(p.PublisherPolicyID) || !validDigest("sha256:"+p.TemplateDigest) || !validDigest("sha256:"+p.PublisherDigest) || p.FirstPipeline < 1 || p.MaxCandidates < 1 || p.MaxCandidates > 25 || p.MaxSourceBytes < 1 || p.MaxSourceBytes > 1<<30 || p.FetchTimeoutSeconds < 1 || p.FetchTimeoutSeconds > 600 {
0038: 		return errors.New("ci.server_lifecycle_policy_invalid")
0039: 	}
0040: 	return nil
0041: }
0042: 
0043: func InstallServerLifecycle(root string, p ServerLifecyclePolicy) error {
0044: 	if err := seatprofile.ValidatePrivateDirectory(root); err != nil {
0045: 		return err
0046: 	}
0047: 	if err := p.validate(); err != nil {
0048: 		return err
0049: 	}
0050: 	if _, _, err := serverLifecycleAuthorities(root, p); err != nil {
0051: 		return err
0052: 	}
0053: 	return queueJSON(filepath.Join(root, "server-ci", "policies", p.ID+".json"), p, true)
0054: }
0055: 
0056: func serverLifecycleAuthorities(root string, p ServerLifecyclePolicy) (localci.Plan, DeliveryPolicy, error) {
0057: 	plan, err := (localci.Store{Root: root}).Plan(p.TemplatePlanID)
0058: 	if err != nil {
0059: 		return plan, DeliveryPolicy{}, err
0060: 	}
0061: 	publisher, err := (DeliveryAuthorityStore{Root: root}).Policy(p.PublisherPolicyID)
0062: 	if err != nil {
0063: 		return plan, publisher, err
0064: 	}
0065: 	if plan.Server == nil || plan.Server.Source == nil || localci.Digest(plan) != p.TemplateDigest || localci.Digest(publisher) != p.PublisherDigest || publisher.Repository != plan.Repository || publisher.RepositoryPath != plan.RepositoryPath || publisher.BaseBranch != plan.Server.Source.TargetBranch {
0066: 		return plan, publisher, errors.New("ci.server_lifecycle_authority_mismatch")
0067: 	}
0068: 	return plan, publisher, nil
0069: }
0070: 
0071: type ServerLifecycleResult struct {
0072: 	PullRequest int    `json:"pull_request"`
0073: 	Head        string `json:"head"`
0074: 	Base        string `json:"base"`
0075: 	Pipeline    int64  `json:"pipeline,omitempty"`
0076: 	RequestID   string `json:"request_id,omitempty"`
0077: 	State       string `json:"state"`
0078: 	Reason      string `json:"reason,omitempty"`
0079: }
0080: type ServerLifecycleReport struct {
0081: 	PolicyID   string                  `json:"policy_id"`
0082: 	At         time.Time               `json:"at"`
0083: 	Candidates []ServerLifecycleResult `json:"candidates"`
0084: }
0085: type serverCandidate struct {
0086: 	pull               int
0087: 	head, base, branch string
0088: }
0089: 
0090: func serverPipelineMatches(run localci.ServerPipeline, c serverCandidate, first int64) bool {
0091: 	if run.Number < first || run.Commit != c.head {
0092: 		return false
0093: 	}
0094: 	if run.Event == "push" || run.Event == "manual" {
0095: 		return run.Ref == "refs/heads/"+c.branch
0096: 	}
0097: 	// Woodpecker's GitHub webhook reports the merge ref even when the
0098: 	// pinned clone plugin checks out the exact PR head with merging disabled.
0099: 	// Commit equality above and independent source/log checks still bind head.
0100: 	prefix := "refs/pull/" + strconv.Itoa(c.pull) + "/"
0101: 	return c.pull > 0 && run.Event == "pull_request" && (run.Ref == prefix+"head" || run.Ref == prefix+"merge")
0102: }
0103: 
0104: // TickServerLifecycle is shared by the standing coordinator and the dedicated
0105: // CI service command. Polling reconciles genuine webhook delivery and supported
0106: // manual triggers; no actor acceptance harness participates in normal work.
0107: func TickServerLifecycle(ctx context.Context, root, id string) (ServerLifecycleReport, error) {
0108: 	if !authorityName(id) {
0109: 		return ServerLifecycleReport{}, errors.New("ci.server_lifecycle_policy_invalid")
0110: 	}
0111: 	hold := filepath.Join(root, "server-ci", "held", id+".json")
0112: 	if _, err := os.Stat(hold); err == nil {
0113: 		return ServerLifecycleReport{}, errors.New("ci.server_lifecycle_requires_retry")
0114: 	} else if !os.IsNotExist(err) {
0115: 		return ServerLifecycleReport{}, err
0116: 	}
0117: 	report, err := tickServerLifecycle(ctx, root, id)
0118: 	if err != nil && ctx.Err() == nil {
0119: 		if persistErr := queueJSON(hold, map[string]string{"state": "BLOCKED", "reason": err.Error()}, true); persistErr != nil {
0120: 			return report, errors.Join(err, persistErr)
0121: 		}
0122: 	}
0123: 	return report, err
0124: }
0125: 
0126: func RetryServerLifecycle(root, id string) error {
0127: 	if !authorityName(id) {
0128: 		return errors.New("ci.server_lifecycle_policy_invalid")
0129: 	}
0130: 	var p ServerLifecyclePolicy
0131: 	if err := readEffectJSON(filepath.Join(root, "server-ci", "policies", id+".json"), &p); err != nil {
0132: 		return err
0133: 	}
0134: 	if _, _, err := serverLifecycleAuthorities(root, p); err != nil {
0135: 		return err
0136: 	}
0137: 	err := os.Remove(filepath.Join(root, "server-ci", "held", id+".json"))
0138: 	if os.IsNotExist(err) {
0139: 		return nil
0140: 	}
0141: 	return err
0142: }
0143: 
0144: func ServerLifecycleIDs(root string) ([]string, error) {
0145: 	entries, err := os.ReadDir(filepath.Join(root, "server-ci", "policies"))
0146: 	if os.IsNotExist(err) {
0147: 		return nil, nil
0148: 	}
0149: 	if err != nil {
0150: 		return nil, err
0151: 	}
0152: 	ids := []string{}
0153: 	for _, entry := range entries {
0154: 		if entry.IsDir() || filepath.Ext(entry.Name()) != ".json" {
0155: 			return nil, errors.New("ci.server_lifecycle_inventory_invalid")
0156: 		}
0157: 		ids = append(ids, entry.Name()[:len(entry.Name())-5])
0158: 	}
0159: 	return ids, nil
0160: }
0161: 
0162: func tickServerLifecycle(ctx context.Context, root, id string) (ServerLifecycleReport, error) {
0163: 	report := ServerLifecycleReport{PolicyID: id, At: time.Now().UTC(), Candidates: []ServerLifecycleResult{}}
0164: 	if !authorityName(id) {
0165: 		return report, errors.New("ci.server_lifecycle_policy_invalid")
0166: 	}
0167: 	var policy ServerLifecyclePolicy
0168: 	if err := readEffectJSON(filepath.Join(root, "server-ci", "policies", id+".json"), &policy); err != nil {
0169: 		return report, err
0170: 	}
0171: 	if policy.ID != id || policy.validate() != nil {
0172: 		return report, errors.New("ci.server_lifecycle_policy_invalid")
0173: 	}
0174: 	template, publisher, err := serverLifecycleAuthorities(root, policy)
0175: 	if err != nil {
0176: 		return report, err
0177: 	}
0178: 	store := localci.Store{Root: root}
0179: 	// One admitted root owns discovery and initial publication. Separate roots
0180: 	// must not be installed with competing authority for this repository.
0181: 	unlock, err := store.LockPublication(ctx, template.Repository, stringRepeatZeroSHA(), "server-lifecycle-"+id)
0182: 	if err != nil {
0183: 		return report, err
0184: 	}
0185: 	defer unlock()
0186: 	client, err := OpenServerCIClient(ctx, publisher)
0187: 	if err != nil {
0188: 		return report, err
0189: 	}
0190: 	defer func() { client.Token = "" }()
0191: 	candidates, err := client.serverCandidates(ctx, publisher, policy.MaxCandidates)
0192: 	if err != nil {
0193: 		return report, err
0194: 	}
0195: 	runs, err := localci.ServerPipelines(ctx, template)
0196: 	if err != nil {
0197: 		return report, err
0198: 	}
0199: 	for _, candidate := range candidates {
0200: 		if ctx.Err() != nil {
0201: 			return report, ctx.Err()
0202: 		}
0203: 		result := processServerCandidate(ctx, root, policy, template, publisher, client, candidate, runs)
0204: 		report.Candidates = append(report.Candidates, result)
0205: 	}
0206: 	err = queueJSON(filepath.Join(root, "server-ci", "reports", id+".json"), report, false)
0207: 	return report, err
0208: }
0209: 
0210: func stringRepeatZeroSHA() string { return "0000000000000000000000000000000000000000" }
0211: 
0212: func (c GitHubAppClient) serverCandidates(ctx context.Context, p DeliveryPolicy, limit int) ([]serverCandidate, error) {
0213: 	target, err := c.serverTarget(ctx, p.Repository, p.BaseBranch)
0214: 	if err != nil {
0215: 		return nil, err
0216: 	}
0217: 	ids, code := c.OpenPulls(ctx, p.Repository, p.BaseBranch)
0218: 	if code != "" {
0219: 		return nil, errors.New(code)
0220: 	}
0221: 	candidates := []serverCandidate{}
0222: 	for _, id := range ids {
0223: 		pull, code := c.pull(ctx, p.Repository, id)
0224: 		if code != "" {
0225: 			return nil, errors.New(code)
0226: 		}
0227: 		if pull.Number != id || pull.Merged || pull.Draft || pull.State != "open" || pull.Head.Repo.FullName != p.Repository || pull.Base.Ref != p.BaseBranch || !containsString(p.AuthorLogins, pull.User.Login) || !p.allowsBranch(pull.Head.Ref) {
0228: 			continue
0229: 		}
0230: 		if !validSHA(pull.Head.SHA) || pull.Base.SHA != target {
0231: 			return nil, errors.New("ci.github_source_observation_changed")
0232: 		}
0233: 		if len(candidates) >= limit {
0234: 			return nil, errors.New("ci.server_candidate_limit")
0235: 		}
0236: 		candidates = append(candidates, serverCandidate{id, pull.Head.SHA, target, pull.Head.Ref})
0237: 	}
0238: 	parent, err := c.serverParent(ctx, p.Repository, target)
0239: 	if err != nil {
0240: 		return nil, err
0241: 	}
0242: 	candidates = append(candidates, serverCandidate{0, target, parent, p.BaseBranch})
0243: 	return candidates, nil
0244: }
0245: 
0246: func processServerCandidate(ctx context.Context, root string, policy ServerLifecyclePolicy, template localci.Plan, publisher DeliveryPolicy, client GitHubAppClient, candidate serverCandidate, runs []localci.ServerPipeline) ServerLifecycleResult {
0247: 	result := ServerLifecycleResult{PullRequest: candidate.pull, Head: candidate.head, Base: candidate.base, State: "WAITING"}
0248: 	var admittedPlan localci.Plan
0249: 	var admittedRequest localci.Request
0250: 	fail := func(err error) ServerLifecycleResult {
0251: 		result.State = "BLOCKED"
0252: 		result.Reason = err.Error()
0253: 		if ctx.Err() == nil {
0254: 			pendingPlan, pendingRequest := admittedPlan, admittedRequest
0255: 			if pendingRequest.ID == "" {
0256: 				// A refusal before source storage must also invalidate an old
0257: 				// success. This is pending metadata, never an admitted receipt.
0258: 				pendingPlan = template
0259: 				server, source := *template.Server, *template.Server.Source
0260: 				source.PullRequest = candidate.pull
0261: 				server.Source, server.BaseSHA = &source, candidate.base
0262: 				pendingPlan.Server = &server
0263: 				pendingRequest = localci.Request{HeadSHA: candidate.head, BaseSHA: candidate.base, PlanDigest: localci.Digest(pendingPlan)}
0264: 			}
0265: 			if pendingErr := client.serverPending(ctx, localci.Store{Root: root}, pendingPlan, pendingRequest); pendingErr != nil {
0266: 				result.Reason = errors.Join(err, pendingErr).Error()
0267: 			}
0268: 		}
0269: 		return result
0270: 	}
0271: 	var selected localci.ServerPipeline
0272: 	for _, run := range runs {
0273: 		if serverPipelineMatches(run, candidate, policy.FirstPipeline) && run.Number > selected.Number {
0274: 			selected = run
0275: 		}
0276: 	}
0277: 	changedBase := false
0278: 	if selected.Number > 0 {
0279: 		requests, err := (localci.Store{Root: root}).Requests()
0280: 		if err != nil {
0281: 			return fail(err)
0282: 		}
0283: 		for _, request := range requests {
0284: 			if request.Repository != template.Repository || request.HeadSHA != candidate.head || request.BaseSHA == candidate.base {
0285: 				continue
0286: 			}
0287: 			prior, err := (localci.Store{Root: root}).Plan(request.PlanID)
0288: 			if err != nil {
0289: 				return fail(err)
0290: 			}
0291: 			if prior.Server != nil && prior.Server.Source != nil && prior.Server.Source.PullRequest == candidate.pull && prior.Server.Source.PipelineNumber == selected.Number {
0292: 				changedBase = true
0293: 			}
0294: 		}
0295: 	}
0296: 	if selected.Number == 0 || changedBase {
0297: 		// A normal main push is the admission event for main; absence cannot be
0298: 		// replaced with an invented historical execution at service installation.
0299: 		if candidate.pull == 0 {
0300: 			result.Reason = "ci.server_main_execution_pending"
0301: 			return result
0302: 		}
0303: 		number, err := startServerCandidate(ctx, root, policy, template, client, candidate, "automatic")
0304: 		if err != nil {
0305: 			return fail(err)
0306: 		}
0307: 		result.Pipeline = number
0308: 		result.Reason = "ci.server_execution_pending"
0309: 		return result
0310: 	}
0311: 
0312: 	result.Pipeline = selected.Number
0313: 	plan := template
0314: 	server := *template.Server
0315: 	source := *template.Server.Source
0316: 	server.Source = &source
0317: 	plan.Server = &server
0318: 	source.PullRequest = candidate.pull
0319: 	source.PipelineNumber = selected.Number
0320: 	server.BaseSHA = candidate.base
0321: 	server.Event = selected.Event
0322: 	server.Ref = selected.Ref
0323: 	plan.ID = "server-" + localci.Digest(struct {
0324: 		Policy, Head, Base string
0325: 		Pipeline           int64
0326: 	}{localci.Digest(policy), candidate.head, candidate.base, selected.Number})[:40]
0327: 	store := localci.Store{Root: root}
0328: 	if err := store.Install(plan); err != nil {
0329: 		return fail(err)
0330: 	}
0331: 	// Freeze a source tuple before execution finishes, so a previous receipt
0332: 	// cannot win the publication boundary while a new qualification is pending.
0333: 	key := localci.Request{PlanID: plan.ID, PlanDigest: localci.Digest(plan), Repository: plan.Repository, HeadSHA: candidate.head, BaseSHA: candidate.base, Generation: "server"}
0334: 	request, err := store.Request(key.Key())
0335: 	if err != nil {
0336: 		requests, err := store.Requests()
0337: 		if err != nil {
0338: 			return fail(err)
0339: 		}
0340: 		if len(requests) >= policy.MaxRequests {
0341: 			return fail(errors.New("ci.server_request_capacity_refused"))
0342: 		}
0343: 		var used int64
0344: 		for _, prior := range requests {
0345: 			size, err := store.SourceSize(prior.ID)
0346: 			if err != nil {
0347: 				return fail(err)
0348: 			}
0349: 			used += size
0350: 		}
0351: 		if used > policy.MaxStoredSourceBytes-policy.MaxSourceBytes {
0352: 			return fail(errors.New("ci.server_source_capacity_refused"))
0353: 		}
0354: 		bundle, cleanup, err := FreezeFleetSource(ctx, client, root, plan.Repository, candidate.head, candidate.base, policy.MaxSourceBytes, policy.FetchTimeoutSeconds)
0355: 		if err != nil {
0356: 			return fail(err)
0357: 		}
0358: 		defer cleanup()
0359: 		file, err := os.Open(bundle)
0360: 		if err != nil {
0361: 			return fail(err)
0362: 		}
0363: 		request, err = store.PrepareFrozen(ctx, plan.ID, candidate.head, candidate.base, "server", file, policy.MaxSourceBytes)
0364: 		file.Close()
0365: 		if err != nil {
0366: 			return fail(err)
0367: 		}
0368: 	}
0369: 	result.RequestID = request.ID
0370: 	admittedPlan, admittedRequest = plan, request
0371: 	if err := client.validateServerSource(ctx, plan, request); err != nil {
0372: 		return fail(err)
0373: 	}
0374: 	if selected.Status == "pending" || selected.Status == "running" {
0375: 		if err := client.serverPending(ctx, store, plan, request); err != nil {
0376: 			return fail(err)
0377: 		}
0378: 		result.Reason = "ci.server_execution_pending"
0379: 		return result
0380: 	}
0381: 	if selected.Status != "success" && selected.Status != "failure" {
0382: 		return fail(fmt.Errorf("ci.server_execution_%s", selected.Status))
0383: 	}
0384: 	receipt, err := store.ObserveServer(ctx, request.ID, server.CredentialFile, selected.Number)
0385: 	if err != nil {
0386: 		return fail(err)
0387: 	}
0388: 	// Re-observe even after a known publication: evidence alteration or target
0389: 	// movement is never hidden by a local success marker.
0390: 	publication, err := PublishCIReceipt(ctx, store, publisher, request.ID)
0391: 	if err != nil {
0392: 		return fail(err)
0393: 	}
0394: 	if err := RecordCIPublication(root, request.ID, publication); err != nil {
0395: 		return fail(err)
0396: 	}
0397: 	result.State = receipt.State
0398: 	return result
0399: }
```

## Evidence 32: /Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller/internal/delivery/server_trigger.go

SHA256 `0b5a96a7c7859434facef48cebcac643219feb0e498a5038b834ecdd8c8ebd99`

```text
0001: package delivery
0002: 
0003: import (
0004: 	"context"
0005: 	"errors"
0006: 	"path/filepath"
0007: 
0008: 	"github.com/zeroemployeeorg/zero-employee/internal/localci"
0009: )
0010: 
0011: // RequestServerQualification is the supported manual/retry path. The caller
0012: // selects a current PR and attempt name, never arbitrary source or policy bytes.
0013: func RequestServerQualification(ctx context.Context, root, id string, pull int, generation string) (ServerLifecycleResult, error) {
0014: 	var result ServerLifecycleResult
0015: 	if !authorityName(id) || !authorityName(generation) || len(generation) > 64 || pull < 0 {
0016: 		return result, errors.New("ci.server_manual_request_invalid")
0017: 	}
0018: 	var policy ServerLifecyclePolicy
0019: 	if err := readEffectJSON(filepath.Join(root, "server-ci", "policies", id+".json"), &policy); err != nil {
0020: 		return result, err
0021: 	}
0022: 	if policy.ID != id || policy.validate() != nil {
0023: 		return result, errors.New("ci.server_lifecycle_policy_invalid")
0024: 	}
0025: 	template, publisher, err := serverLifecycleAuthorities(root, policy)
0026: 	if err != nil {
0027: 		return result, err
0028: 	}
0029: 	unlock, err := (localci.Store{Root: root}).LockPublication(ctx, template.Repository, stringRepeatZeroSHA(), "server-lifecycle-"+id)
0030: 	if err != nil {
0031: 		return result, err
0032: 	}
0033: 	defer unlock()
0034: 	client, err := OpenServerCIClient(ctx, publisher)
0035: 	if err != nil {
0036: 		return result, err
0037: 	}
0038: 	defer func() { client.Token = "" }()
0039: 	candidates, err := client.serverCandidates(ctx, publisher, policy.MaxCandidates)
0040: 	if err != nil {
0041: 		return result, err
0042: 	}
0043: 	runs, err := localci.ServerPipelines(ctx, template)
0044: 	if err != nil {
0045: 		return result, err
0046: 	}
0047: 	for _, candidate := range candidates {
0048: 		if candidate.pull != pull {
0049: 			continue
0050: 		}
0051: 		result = ServerLifecycleResult{PullRequest: pull, Head: candidate.head, Base: candidate.base, State: "WAITING"}
0052: 		for _, run := range runs {
0053: 			if serverPipelineMatches(run, candidate, policy.FirstPipeline) && (run.Status == "pending" || run.Status == "running") {
0054: 				return result, errors.New("ci.server_execution_already_pending")
0055: 			}
0056: 		}
0057: 		number, err := startServerCandidate(ctx, root, policy, template, client, candidate, generation)
0058: 		result.Pipeline = number
0059: 		return result, err
0060: 	}
0061: 	return result, errors.New("ci.server_candidate_not_admitted")
0062: }
0063: 
0064: func triggerServerCandidate(ctx context.Context, root string, policy ServerLifecyclePolicy, template localci.Plan, candidate serverCandidate, generation string) (int64, error) {
0065: 	key := localci.Digest(struct{ Policy, Head, Base, Generation string }{localci.Digest(policy), candidate.head, candidate.base, generation})
0066: 	path := filepath.Join(root, "server-ci", "triggers", key+".json")
0067: 	responsePath := filepath.Join(root, "server-ci", "trigger-responses", key+".json")
0068: 	var existing struct {
0069: 		Pipeline int64 `json:"pipeline"`
0070: 	}
0071: 	if err := readEffectJSON(responsePath, &existing); err == nil {
0072: 		return existing.Pipeline, nil
0073: 	}
0074: 	message := "ZEO Runtime qualification " + key
0075: 	prior, err := localci.FindServerTrigger(ctx, template, message)
0076: 	if err != nil {
0077: 		return 0, err
0078: 	}
0079: 	if prior.Number > 0 {
0080: 		if !serverPipelineMatches(prior, candidate, policy.FirstPipeline) {
0081: 			return 0, errors.New("ci.server_trigger_source_changed")
0082: 		}
0083: 		if err := queueJSON(responsePath, map[string]int64{"pipeline": prior.Number}, true); err != nil {
0084: 			return 0, err
0085: 		}
0086: 		return prior.Number, nil
0087: 	}
0088: 	var intent map[string]string
0089: 	if err := readEffectJSON(path, &intent); err == nil {
0090: 		return 0, errors.New("ci.server_trigger_requires_reconciliation")
0091: 	}
0092: 	if err := queueJSON(path, map[string]string{"repository": template.Repository, "check": template.CheckName, "head": candidate.head, "base": candidate.base, "generation": generation, "state": "DISPATCHING"}, true); err != nil {
0093: 		return 0, err
0094: 	}
0095: 	run, err := localci.CreateServerPipeline(ctx, template, candidate.branch, message, candidate.base)
0096: 	if err != nil {
0097: 		return 0, err
0098: 	}
0099: 	if !serverPipelineMatches(run, candidate, policy.FirstPipeline) {
0100: 		return 0, errors.New("ci.server_trigger_source_changed")
0101: 	}
0102: 	if err := queueJSON(responsePath, map[string]int64{"pipeline": run.Number}, true); err != nil {
0103: 		return 0, err
0104: 	}
0105: 	return run.Number, nil
0106: }
0107: 
0108: // Discovery serialization and publication serialization have different readers.
0109: // Hold the latter across blocking metadata, durable intent and provider dispatch,
0110: // so a direct older-receipt publisher cannot reopen the check between them.
0111: func startServerCandidate(ctx context.Context, root string, policy ServerLifecyclePolicy, template localci.Plan, client GitHubAppClient, candidate serverCandidate, generation string) (int64, error) {
0112: 	store := localci.Store{Root: root}
0113: 	unlock, err := store.LockPublication(ctx, template.Repository, candidate.head, template.CheckName)
0114: 	if err != nil {
0115: 		return 0, err
0116: 	}
0117: 	defer unlock()
0118: 	key := localci.Digest(struct{ Policy, Head, Base, Generation string }{localci.Digest(policy), candidate.head, candidate.base, generation})
0119: 	if err := store.RequireResolvedServerTriggers(template.Repository, candidate.head, template.CheckName, key); err != nil {
0120: 		return 0, err
0121: 	}
0122: 	pendingPlan := template
0123: 	server, source := *template.Server, *template.Server.Source
0124: 	source.PullRequest = candidate.pull
0125: 	server.Source, server.BaseSHA = &source, candidate.base
0126: 	pendingPlan.Server = &server
0127: 	pending := localci.Request{HeadSHA: candidate.head, BaseSHA: candidate.base, PlanDigest: localci.Digest(pendingPlan)}
0128: 	if err := client.serverPendingLocked(ctx, pendingPlan, pending); err != nil {
0129: 		return 0, err
0130: 	}
0131: 	return triggerServerCandidate(ctx, root, policy, template, candidate, generation)
0132: }
```

## Evidence 33: /Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller/internal/delivery/server_source.go

SHA256 `45bb21a768df439abc664598dcaad97c5e5201d61972fc199098957dca89b179`

```text
0001: package delivery
0002: 
0003: import (
0004: 	"context"
0005: 	"errors"
0006: 	"net/http"
0007: 	"net/url"
0008: 	"strings"
0009: 	"time"
0010: 
0011: 	"github.com/zeroemployeeorg/zero-employee/internal/localci"
0012: )
0013: 
0014: // Standing CI can read source and publish checks, but its token cannot merge a
0015: // pull request or write repository contents.
0016: func OpenServerCIClient(ctx context.Context, p DeliveryPolicy) (GitHubAppClient, error) {
0017: 	if err := p.Validate(); err != nil {
0018: 		return GitHubAppClient{}, err
0019: 	}
0020: 	if p.IssuedAt.After(time.Now()) || !p.ExpiresAt.After(time.Now()) {
0021: 		return GitHubAppClient{}, errors.New("delivery.policy_expired")
0022: 	}
0023: 	scope := InstallationScope{Repositories: []string{strings.Split(p.Repository, "/")[1]}, Permissions: map[string]string{"checks": "write", "contents": "read", "pull_requests": "read"}}
0024: 	token, err := ExchangeInstallationToken(ctx, p.Identity, KeychainSecretSource{ServiceName: p.KeychainService, AccountName: p.KeychainAccount}, GitHubInstallationTokenExchanger{BaseURL: p.Identity.APIBaseURL}, scope, time.Now().UTC())
0025: 	if err != nil {
0026: 		return GitHubAppClient{}, err
0027: 	}
0028: 	return GitHubAppClient{BaseURL: p.Identity.APIBaseURL, Token: token.Token, AppID: p.Identity.ExpectedIntegrationID, Repository: p.Repository}, nil
0029: }
0030: 
0031: func (c GitHubAppClient) serverTarget(ctx context.Context, repository, branch string) (string, error) {
0032: 	var ref struct {
0033: 		Object struct {
0034: 			SHA string `json:"sha"`
0035: 		} `json:"object"`
0036: 	}
0037: 	if code := c.do(ctx, http.MethodGet, "/repos/"+repository+"/git/ref/heads/"+url.PathEscape(branch), nil, &ref); code != "" {
0038: 		return "", errors.New(code)
0039: 	}
0040: 	if !validSHA(ref.Object.SHA) {
0041: 		return "", errors.New("ci.github_target_invalid")
0042: 	}
0043: 	return ref.Object.SHA, nil
0044: }
0045: 
0046: func (c GitHubAppClient) serverParent(ctx context.Context, repository, head string) (string, error) {
0047: 	var commit struct {
0048: 		SHA     string `json:"sha"`
0049: 		Parents []struct {
0050: 			SHA string `json:"sha"`
0051: 		} `json:"parents"`
0052: 	}
0053: 	if code := c.do(ctx, http.MethodGet, "/repos/"+repository+"/commits/"+head, nil, &commit); code != "" {
0054: 		return "", errors.New(code)
0055: 	}
0056: 	if commit.SHA != head || len(commit.Parents) == 0 || !validSHA(commit.Parents[0].SHA) {
0057: 		return "", errors.New("ci.github_parent_invalid")
0058: 	}
0059: 	return commit.Parents[0].SHA, nil
0060: }
0061: 
0062: func (c GitHubAppClient) validateServerSource(ctx context.Context, plan localci.Plan, request localci.Request) error {
0063: 	source := plan.Server.Source
0064: 	target, err := c.serverTarget(ctx, plan.Repository, source.TargetBranch)
0065: 	if err != nil {
0066: 		return err
0067: 	}
0068: 	if source.PullRequest > 0 {
0069: 		pull, code := c.pull(ctx, plan.Repository, source.PullRequest)
0070: 		if code != "" {
0071: 			return errors.New(code)
0072: 		}
0073: 		if pull.Number != source.PullRequest || pull.Merged || pull.State != "open" || pull.Draft || pull.Head.Repo.FullName != plan.Repository || pull.Head.SHA != request.HeadSHA || pull.Base.SHA != request.BaseSHA || pull.Base.Ref != source.TargetBranch || target != request.BaseSHA {
0074: 			return errors.New("ci.github_source_superseded")
0075: 		}
0076: 	} else {
0077: 		if target != request.HeadSHA {
0078: 			return errors.New("ci.github_source_superseded")
0079: 		}
0080: 		parent, err := c.serverParent(ctx, plan.Repository, target)
0081: 		if err != nil {
0082: 			return err
0083: 		}
0084: 		if parent != request.BaseSHA {
0085: 			return errors.New("ci.github_comparison_base_changed")
0086: 		}
0087: 	}
0088: 	return nil
0089: }
```

## Evidence 34: /Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller/cmd/zeo/ci_server.go

SHA256 `a73c186cace873b557718acff6b800c7d1353c1f4d7ef4b59e9998a7aeb10725`

```text
0001: package main
0002: 
0003: import (
0004: 	"context"
0005: 	"errors"
0006: 	"flag"
0007: 	"os"
0008: 	"os/signal"
0009: 	"syscall"
0010: 	"time"
0011: 
0012: 	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
0013: )
0014: 
0015: func serverCICommand(args []string) error {
0016: 	if len(args) == 0 {
0017: 		return errors.New("usage: zeo ci server <install|tick|serve> --runtime-root ROOT --policy ID")
0018: 	}
0019: 	flags := flag.NewFlagSet("ci server", flag.ContinueOnError)
0020: 	root := flags.String("runtime-root", "", "private CI runtime root")
0021: 	id := flags.String("policy", "", "installed lifecycle policy ID")
0022: 	file := flags.String("file", "", "private lifecycle policy JSON")
0023: 	interval := flags.Int("interval", 15, "seconds between lifecycle reconciliations")
0024: 	pull := flags.Int("pull", -1, "current PR number; zero requests current main")
0025: 	generation := flags.String("generation", "", "explicit manual attempt name")
0026: 	if err := flags.Parse(args[1:]); err != nil {
0027: 		return err
0028: 	}
0029: 	if flags.NArg() != 0 || *root == "" || *interval < 5 || *interval > 300 {
0030: 		return errors.New("ci.server_options_invalid")
0031: 	}
0032: 	if args[0] == "install" {
0033: 		var p delivery.ServerLifecyclePolicy
0034: 		if err := readSingleJSON(*file, &p); err != nil {
0035: 			return err
0036: 		}
0037: 		if err := delivery.InstallServerLifecycle(*root, p); err != nil {
0038: 			return err
0039: 		}
0040: 		return writeBufferedJSON(map[string]string{"id": p.ID, "state": "CONFIGURED"})
0041: 	}
0042: 	if args[0] == "retry" {
0043: 		return delivery.RetryServerLifecycle(*root, *id)
0044: 	}
0045: 	if args[0] == "request" {
0046: 		ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
0047: 		defer cancel()
0048: 		result, err := delivery.RequestServerQualification(ctx, *root, *id, *pull, *generation)
0049: 		if err != nil {
0050: 			return err
0051: 		}
0052: 		return writeBufferedJSON(result)
0053: 	}
0054: 	if args[0] != "tick" && args[0] != "serve" {
0055: 		return errors.New("ci.server_command_invalid")
0056: 	}
0057: 	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
0058: 	defer cancel()
0059: 	for {
0060: 		report, err := delivery.TickServerLifecycle(ctx, *root, *id)
0061: 		if ctx.Err() != nil {
0062: 			return nil
0063: 		}
0064: 		if err != nil {
0065: 			if args[0] == "serve" {
0066: 				return writeBufferedJSON(map[string]string{"state": "BLOCKED", "reason": err.Error(), "policy_id": *id})
0067: 			}
0068: 			return err
0069: 		}
0070: 		if err := writeBufferedJSON(report); err != nil {
0071: 			return err
0072: 		}
0073: 		if args[0] == "tick" {
0074: 			return nil
0075: 		}
0076: 		select {
0077: 		case <-ctx.Done():
0078: 			return nil
0079: 		case <-time.After(time.Duration(*interval) * time.Second):
0080: 		}
0081: 	}
0082: }
```
