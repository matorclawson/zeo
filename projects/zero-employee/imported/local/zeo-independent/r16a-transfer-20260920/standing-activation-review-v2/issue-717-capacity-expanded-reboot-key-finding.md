# Issue717 — approved192GiB expansion complete; reboot host-key recovery blocked

Expanded the existing sparsebundle128→192GiB using hdiutil resize after proving guest quiescence, stopping only wp-linux-org and detaching its independently mapped image. Reattached and restarted the same venue. Volume UUID283DC34E-1271-47EF-A696-21AB1555BE35 unchanged, APFSContainerSize206158430208bytes. Existing96GiB reserve and20% floor unchanged; remaining margin approximately51GiB. Parent capacity passes. Settled clock readback passes with guestagent clock-setting capability absent.

Pipeline45 was independently read and canceled through the version3.18.1 documented POST /api/repos/2/pipelines/45/cancel route; readback terminal killed. Original pipeline/step evidence retained. This is reconciliation of the interrupted job, not a successful gate.

Qualified ci worker reconcile refused ci.worker_guest_observation_failed. Exact SSH diagnostic identified changed host key. Cloud-init log proves old host keys deleted and regenerated during restart; no speculation of a changed volume or new venue. Prior ED25519 fingerprint SHA256:duDG31DF1wteFyA5mG6quU76upJ9wQdEU/SPH+UCpQU; current SHA256:ANhtEieLFMIhNc8vYt0I7vh4pLLDolwuVX5XrrEKGmU. Current public key observed through existing provisioning transport, not yet accepted by runtime.

Runtime deliberately keeps strict host checking and hash-pinned known_hosts. Installed policy is immutable, ownership names its exact digest74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7. Reconcile fences through the old SSH pin before releasing ownership (worker_admission.go:164); transition also checks old pinned inputs (worker_transition_host.go:86). Therefore merely installing a new key/policy cannot safely recover this existing claim through current qualified entry points. No known_hosts replacement, claim deletion, weakened SSH check, or further service start performed.

Next engineering action: establish persistent guest host keys across cloud-init reruns and provide a reviewed, qualified recovery path binding old ownership to independently attested new guest key, with provider/guest quiescence and exact-volume checks before any owner transition. Keep existing worker paused and controller inactive meanwhile. Capacity approval is fully executed; this is now a runtime recovery limitation, not a capacity or permission wait.

## RESULT.md

SHA256 `e78265ecb6821cd0eb4d9eff641b2fb253258cd44e5a60e1b33f48c221d0d4b1`

```text
1: # Issue717 — approved192GiB expansion complete; reboot host-key recovery blocked
2: 
3: Expanded the existing sparsebundle128→192GiB using hdiutil resize after proving guest quiescence, stopping only wp-linux-org and detaching its independently mapped image. Reattached and restarted the same venue. Volume UUID283DC34E-1271-47EF-A696-21AB1555BE35 unchanged, APFSContainerSize206158430208bytes. Existing96GiB reserve and20% floor unchanged; remaining margin approximately51GiB. Parent capacity passes. Settled clock readback passes with guestagent clock-setting capability absent.
4: 
5: Pipeline45 was independently read and canceled through the version3.18.1 documented POST /api/repos/2/pipelines/45/cancel route; readback terminal killed. Original pipeline/step evidence retained. This is reconciliation of the interrupted job, not a successful gate.
6: 
7: Qualified ci worker reconcile refused ci.worker_guest_observation_failed. Exact SSH diagnostic identified changed host key. Cloud-init log proves old host keys deleted and regenerated during restart; no speculation of a changed volume or new venue. Prior ED25519 fingerprint SHA256:duDG31DF1wteFyA5mG6quU76upJ9wQdEU/SPH+UCpQU; current SHA256:ANhtEieLFMIhNc8vYt0I7vh4pLLDolwuVX5XrrEKGmU. Current public key observed through existing provisioning transport, not yet accepted by runtime.
8: 
9: Runtime deliberately keeps strict host checking and hash-pinned known_hosts. Installed policy is immutable, ownership names its exact digest74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7. Reconcile fences through the old SSH pin before releasing ownership (worker_admission.go:164); transition also checks old pinned inputs (worker_transition_host.go:86). Therefore merely installing a new key/policy cannot safely recover this existing claim through current qualified entry points. No known_hosts replacement, claim deletion, weakened SSH check, or further service start performed.
10: 
11: Next engineering action: establish persistent guest host keys across cloud-init reruns and provide a reviewed, qualified recovery path binding old ownership to independently attested new guest key, with provider/guest quiescence and exact-volume checks before any owner transition. Keep existing worker paused and controller inactive meanwhile. Capacity approval is fully executed; this is now a runtime recovery limitation, not a capacity or permission wait.
```

## attach.plist

SHA256 `54a1297afa62afbfcbd4308ae70a2d0eb773720ae8c8c2bc82da8ba7ab4d2b5b`

```text
1: <?xml version="1.0" encoding="UTF-8"?>
2: <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
3: <plist version="1.0">
4: <dict>
5: 	<key>system-entities</key>
6: 	<array>
7: 		<dict>
8: 			<key>content-hint</key>
9: 			<string>GUID_partition_scheme</string>
10: 			<key>dev-entry</key>
11: 			<string>/dev/disk11</string>
12: 			<key>potentially-mountable</key>
13: 			<false/>
14: 			<key>unmapped-content-hint</key>
15: 			<string>GUID_partition_scheme</string>
16: 		</dict>
17: 		<dict>
18: 			<key>content-hint</key>
19: 			<string>Apple_APFS</string>
20: 			<key>dev-entry</key>
21: 			<string>/dev/disk11s2</string>
22: 			<key>potentially-mountable</key>
23: 			<false/>
24: 			<key>unmapped-content-hint</key>
25: 			<string>7C3457EF-0000-11AA-AA11-00306543ECAC</string>
26: 		</dict>
27: 		<dict>
28: 			<key>content-hint</key>
29: 			<string>EFI</string>
30: 			<key>dev-entry</key>
31: 			<string>/dev/disk11s1</string>
32: 			<key>potentially-mountable</key>
33: 			<true/>
34: 			<key>unmapped-content-hint</key>
35: 			<string>C12A7328-F81F-11D2-BA4B-00A0C93EC93B</string>
36: 			<key>volume-kind</key>
37: 			<string>msdos</string>
38: 		</dict>
39: 		<dict>
40: 			<key>content-hint</key>
41: 			<string>41504653-0000-11AA-AA11-00306543ECAC</string>
42: 			<key>dev-entry</key>
43: 			<string>/dev/disk12s1</string>
44: 			<key>mount-point</key>
45: 			<string>/Volumes/ZeoOrg20260920</string>
46: 			<key>potentially-mountable</key>
47: 			<true/>
48: 			<key>unmapped-content-hint</key>
49: 			<string>41504653-0000-11AA-AA11-00306543ECAC</string>
50: 			<key>volume-kind</key>
51: 			<string>apfs</string>
52: 		</dict>
53: 		<dict>
54: 			<key>content-hint</key>
55: 			<string>EF57347C-0000-11AA-AA11-00306543ECAC</string>
56: 			<key>dev-entry</key>
57: 			<string>/dev/disk12</string>
58: 			<key>potentially-mountable</key>
59: 			<false/>
60: 			<key>unmapped-content-hint</key>
61: 			<string>EF57347C-0000-11AA-AA11-00306543ECAC</string>
62: 		</dict>
63: 	</array>
64: </dict>
65: </plist>
```

## cancel-response.json

SHA256 `adb95d098a2b6f8eec3ce1fd00dda8b9f41892c1ea98a93d6c6d59b78ad26fba`

```text
1: {"status": 204, "body": ""}
```

## capacity-after.json

SHA256 `46eb48a9313d430e527c36355cbf4b237975973f7bcd5013691e72cb35e9b2e7`

```text
1: [
2:   {
3:     "path": "/Volumes/ZeoOrg20260920",
4:     "total_bytes": 206158430208,
5:     "free_bytes": 199121240064,
6:     "reserve_bytes": 103079215104,
7:     "floor_bytes": 41231686042,
8:     "margin_bytes": 54810338918
9:   },
10:   {
11:     "path": "/Volumes/AIPEMedia1",
12:     "total_bytes": 1000202272768,
13:     "free_bytes": 646961381376,
14:     "reserve_bytes": 171798691840,
15:     "floor_bytes": 200040454554,
16:     "margin_bytes": 275122234982
17:   }
18: ]
```

## clock-readback.txt

SHA256 `363d1a7a3616d7075ef2dd1f68b8e622014d8cb1d934b6804f0e01d0b9e374c8`

```text
1: Clock-setting capability remains absent from lima-guestagent
2:        Server: 185.125.190.56 (ntp.ubuntu.com)
3: Poll interval: 2min 8s (min: 32s; max 34min 8s)
4:          Leap: normal
5:       Version: 4
6:       Stratum: 2
7:     Reference: 1D586304
8:     Precision: 1us (-25)
9: Root distance: 3.486ms (max: 5s)
10:        Offset: +6.004ms
11:         Delay: 97.992ms
12:        Jitter: 32.576ms
13:  Packet count: 3
14:     Frequency: +284.130ppm
```

## detach.json

SHA256 `4a13a96be8f53a0635b5e3fcc09e30c52b8b66763b8bed3fb7d5c530232a6668`

```text
1: {"exit_code": 0, "stdout": "\"disk11\" ejected.\n", "stderr": ""}
```

## image-before.json

SHA256 `95007694ff8cd440b15bd586ea9f5f94d88a34d7c2d80c45781db15466853a27`

```text
1: {
2:   "autodiskmount": true,
3:   "blockcount": 268435456,
4:   "blocksize": 512,
5:   "diskimages2": false,
6:   "hdid-pid": 27557,
7:   "icon-path": "/System/Library/PrivateFrameworks/DiskImages.framework/Resources/CDiskImage.icns",
8:   "image-encrypted": false,
9:   "image-path": "/Volumes/AIPEMedia1/zeo-org-20260920/venue.sparsebundle",
10:   "image-type": "sparse bundle disk image",
11:   "owner-uid": 501,
12:   "removable": true,
13:   "system-entities": [
14:     {
15:       "content-hint": "GUID_partition_scheme",
16:       "dev-entry": "/dev/disk11"
17:     },
18:     {
19:       "content-hint": "C12A7328-F81F-11D2-BA4B-00A0C93EC93B",
20:       "dev-entry": "/dev/disk11s1"
21:     },
22:     {
23:       "content-hint": "7C3457EF-0000-11AA-AA11-00306543ECAC",
24:       "dev-entry": "/dev/disk11s2"
25:     },
26:     {
27:       "content-hint": "EF57347C-0000-11AA-AA11-00306543ECAC",
28:       "dev-entry": "/dev/disk12"
29:     },
30:     {
31:       "content-hint": "41504653-0000-11AA-AA11-00306543ECAC",
32:       "dev-entry": "/dev/disk12s1",
33:       "mount-point": "/Volumes/ZeoOrg20260920"
34:     }
35:   ],
36:   "writeable": true
37: }
```

## pipeline45-after.json

SHA256 `2fe6f1b72f0159ee1d44cc1234255b7273f57cf96c4a579e58631be5d3012405`

```text
1: {
2:   "id": 370,
3:   "number": 45,
4:   "author": "matorclawson",
5:   "parent": 0,
6:   "event": "pull_request",
7:   "event_reason": [
8:     ""
9:   ],
10:   "status": "killed",
11:   "errors": null,
12:   "created": 1789908846,
13:   "updated": 1789922446,
14:   "started": 1789922046,
15:   "finished": 1789922446,
16:   "deploy_to": "",
17:   "deploy_task": "",
18:   "commit": "3ce22ae73ad5207f599b7a7284351188c9877416",
19:   "branch": "main",
20:   "rerun_count": 0,
21:   "ref": "refs/pull/137/merge",
22:   "refspec": "principal/org-pool-r9-20260920:main",
23:   "author_avatar": "https://avatars.githubusercontent.com/u/261499607?v=4",
24:   "forge_url": "https://github.com/rodriveracom/zero-employee/pull/137",
25:   "reviewed_by": "",
26:   "reviewed": 0,
27:   "cancel_info": {
28:     "canceled_by_user": "profrod-principal"
29:   },
30:   "workflows": [
31:     {
32:       "id": 115,
33:       "pipeline_id": 370,
34:       "pid": 1,
35:       "name": "runtime-go-v1",
36:       "state": "running",
37:       "started": 1789922046,
38:       "agent_id": 4,
39:       "children": [
40:         {
41:           "id": 460,
42:           "uuid": "01M2ZE324TB4ME2KMTE41H72K1",
43:           "pipeline_id": 370,
44:           "pid": 2,
45:           "ppid": 1,
46:           "name": "git",
47:           "state": "success",
48:           "exit_code": 0,
49:           "started": 1789922047,
50:           "finished": 1789922059,
51:           "type": "clone"
52:         },
53:         {
54:           "id": 461,
55:           "uuid": "01M2ZE324TB4ME2KMTE4R699V8",
56:           "pipeline_id": 370,
57:           "pid": 3,
58:           "ppid": 1,
59:           "name": "runtime-full-go-gate",
60:           "state": "running",
61:           "exit_code": 0,
62:           "started": 1789922059,
63:           "type": "commands"
64:         }
65:       ]
66:     }
67:   ],
68:   "changed_files": [
69:     ".release/org-pool-r9-20260920.md",
70:     ".woodpecker/runtime-go-v1.yml",
71:     "internal/localci/external_storage.go",
72:     "internal/localci/worker_admission_host.go",
73:     "internal/localci/worker_control_root_test.go",
74:     "internal/localci/worker_live_preconditions_test.go"
75:   ],
76:   "pr_draft": true,
77:   "version": "3.18.1",
78:   "title": "Route runtime CI to the dedicated org pool and verify admission preconditions",
79:   "message": "Route runtime CI to the dedicated org pool and verify admission preconditions",
80:   "timestamp": 0,
81:   "sender": "matorclawson",
82:   "author_email": ""
83: }
```

## pipeline45-before.json

SHA256 `f139f942e84937205448721eabb55848796b04fdaf1466aa546b66c6bdc899c4`

```text
1: {
2:   "id": 370,
3:   "number": 45,
4:   "author": "matorclawson",
5:   "parent": 0,
6:   "event": "pull_request",
7:   "event_reason": [
8:     ""
9:   ],
10:   "status": "running",
11:   "errors": null,
12:   "created": 1789908846,
13:   "updated": 1789922046,
14:   "started": 1789922046,
15:   "finished": 0,
16:   "deploy_to": "",
17:   "deploy_task": "",
18:   "commit": "3ce22ae73ad5207f599b7a7284351188c9877416",
19:   "branch": "main",
20:   "rerun_count": 0,
21:   "ref": "refs/pull/137/merge",
22:   "refspec": "principal/org-pool-r9-20260920:main",
23:   "author_avatar": "https://avatars.githubusercontent.com/u/261499607?v=4",
24:   "forge_url": "https://github.com/rodriveracom/zero-employee/pull/137",
25:   "reviewed_by": "",
26:   "reviewed": 0,
27:   "workflows": [
28:     {
29:       "id": 115,
30:       "pipeline_id": 370,
31:       "pid": 1,
32:       "name": "runtime-go-v1",
33:       "state": "running",
34:       "started": 1789922046,
35:       "agent_id": 4,
36:       "children": [
37:         {
38:           "id": 460,
39:           "uuid": "01M2ZE324TB4ME2KMTE41H72K1",
40:           "pipeline_id": 370,
41:           "pid": 2,
42:           "ppid": 1,
43:           "name": "git",
44:           "state": "success",
45:           "exit_code": 0,
46:           "started": 1789922047,
47:           "finished": 1789922059,
48:           "type": "clone"
49:         },
50:         {
51:           "id": 461,
52:           "uuid": "01M2ZE324TB4ME2KMTE4R699V8",
53:           "pipeline_id": 370,
54:           "pid": 3,
55:           "ppid": 1,
56:           "name": "runtime-full-go-gate",
57:           "state": "running",
58:           "exit_code": 0,
59:           "started": 1789922059,
60:           "type": "commands"
61:         }
62:       ]
63:     }
64:   ],
65:   "changed_files": [
66:     ".release/org-pool-r9-20260920.md",
67:     ".woodpecker/runtime-go-v1.yml",
68:     "internal/localci/external_storage.go",
69:     "internal/localci/worker_admission_host.go",
70:     "internal/localci/worker_control_root_test.go",
71:     "internal/localci/worker_live_preconditions_test.go"
72:   ],
73:   "pr_draft": true,
74:   "version": "3.18.1",
75:   "title": "Route runtime CI to the dedicated org pool and verify admission preconditions",
76:   "message": "Route runtime CI to the dedicated org pool and verify admission preconditions",
77:   "timestamp": 0,
78:   "sender": "matorclawson",
79:   "author_email": ""
80: }
```

## reboot-host-key-and-quiescence.txt

SHA256 `e3244935803e8999d4318755b2f24a9bcd74471d441690d90d14bc18e28758cb`

```text
1: colima-wp-linux-org
2: 256 SHA256:ANhtEieLFMIhNc8vYt0I7vh4pLLDolwuVX5XrrEKGmU root@colima-wp-linux-org (ED25519)
3: ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICLErEHIreEqKhfkLzQCNaBHZTG4MUIl7QSRphI7fbBO root@colima-wp-linux-org
4: 1151:2026-09-20 15:13:31,731 - subp.py[DEBUG]: Running command ['ssh-keygen', '-t', 'rsa', '-N', '', '-f', '/etc/ssh/ssh_host_rsa_key'] with allowed return codes [0] (shell=False, capture=True)
5: 1153:2026-09-20 15:13:32,291 - subp.py[DEBUG]: Running command ['ssh-keygen', '-t', 'ecdsa', '-N', '', '-f', '/etc/ssh/ssh_host_ecdsa_key'] with allowed return codes [0] (shell=False, capture=True)
6: 1154:2026-09-20 15:13:32,294 - subp.py[DEBUG]: Running command ['ssh-keygen', '-t', 'ed25519', '-N', '', '-f', '/etc/ssh/ssh_host_ed25519_key'] with allowed return codes [0] (shell=False, capture=True)
7: 1806:2026-09-20 16:39:42,571 - util.py[DEBUG]: Attempting to remove /etc/ssh/ssh_host_ecdsa_key.pub
8: 1807:2026-09-20 16:39:42,571 - util.py[DEBUG]: Attempting to remove /etc/ssh/ssh_host_rsa_key.pub
9: 1808:2026-09-20 16:39:42,571 - util.py[DEBUG]: Attempting to remove /etc/ssh/ssh_host_ed25519_key
10: 1809:2026-09-20 16:39:42,571 - util.py[DEBUG]: Attempting to remove /etc/ssh/ssh_host_rsa_key
11: 1810:2026-09-20 16:39:42,571 - util.py[DEBUG]: Attempting to remove /etc/ssh/ssh_host_ecdsa_key
12: 1811:2026-09-20 16:39:42,571 - util.py[DEBUG]: Attempting to remove /etc/ssh/ssh_host_ed25519_key.pub
13: 1813:2026-09-20 16:39:42,571 - subp.py[DEBUG]: Running command ['ssh-keygen', '-t', 'rsa', '-N', '', '-f', '/etc/ssh/ssh_host_rsa_key'] with allowed return codes [0] (shell=False, capture=True)
14: 1815:2026-09-20 16:39:43,003 - subp.py[DEBUG]: Running command ['ssh-keygen', '-t', 'ecdsa', '-N', '', '-f', '/etc/ssh/ssh_host_ecdsa_key'] with allowed return codes [0] (shell=False, capture=True)
15: 1816:2026-09-20 16:39:43,007 - subp.py[DEBUG]: Running command ['ssh-keygen', '-t', 'ed25519', '-N', '', '-f', '/etc/ssh/ssh_host_ed25519_key'] with allowed return codes [0] (shell=False, capture=True)
16: MainPID=0
```

## reconcile.json

SHA256 `cfe62fa09d5444f8c2c8622ba8590180492d0d983a1dee410238271027ca9664`

```text
1: {"exit_code": 1, "stdout": "", "stderr": "zeo: ci.worker_guest_observation_failed\n"}
```

## resize.json

SHA256 `cbf7d5bdaa935ea8317e011a950c330a9c7b8cde84911df400376137cb2a992d`

```text
1: {"exit_code": 0, "stdout": "", "stderr": ""}
```

## retained-owner.json

SHA256 `5467da3e95d6ebd7ecbae0542b5d352630f8e1f520d6e9cfbea8a8fbebf985e6`

```text
1: {"schema":"zeo.worker-admission-owner/v1","root":"/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920","policy_digest":"74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7"}
```

## vm-start.json

SHA256 `2a71698fcedd688a1f4b96890a301ffa9b39f14344ad23d7bc07a6fd5dc15392`

```text
1: {"exit_code": 0, "stdout": "time=\"2026-09-20T17:39:37+01:00\" level=info msg=\"Using the existing instance `colima-wp-linux-org`\"\ntime=\"2026-09-20T17:39:38+01:00\" level=info msg=\"Starting the instance `colima-wp-linux-org` with internal VM driver `vz`\"\ntime=\"2026-09-20T17:39:38+01:00\" level=info msg=\"[hostagent] hostagent socket created at /Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/colima-wp-linux-org/ha.sock\"\ntime=\"2026-09-20T17:39:38+01:00\" level=info msg=\"[hostagent] Starting VZ (hint: to watch the boot progress, see `/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/colima-wp-linux-org/serial*.log`)\"\ntime=\"2026-09-20T17:39:38+01:00\" level=info msg=\"[hostagent] Mounting disk `colima-wp-linux-org` on `/mnt/lima-colima-wp-linux-org`\"\ntime=\"2026-09-20T17:39:38+01:00\" level=info msg=\"[hostagent] Converting `/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/_disks/colima-wp-linux-org/datadisk` (raw) to a raw disk `/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/_disks/colima-wp-linux-org/datadisk`\"\ntime=\"2026-09-20T17:39:38+01:00\" level=info msg=\"[hostagent] [VZ] - vm state change: running\"\ntime=\"2026-09-20T17:39:44+01:00\" level=info msg=\"[hostagent] SSH server does not seem to be running on vsock port, using usernet forwarder\"\ntime=\"2026-09-20T17:39:44+01:00\" level=info msg=\"SSH Local Port: 50874\"\ntime=\"2026-09-20T17:39:44+01:00\" level=info msg=\"[hostagent] Waiting for the essential requirement 1 of 3: `ssh`\"\ntime=\"2026-09-20T17:39:44+01:00\" level=info msg=\"[hostagent] The essential requirement 1 of 3 is satisfied\"\ntime=\"2026-09-20T17:39:44+01:00\" level=info msg=\"[hostagent] Waiting for the essential requirement 2 of 3: `user session is ready for ssh`\"\ntime=\"2026-09-20T17:39:44+01:00\" level=info msg=\"[hostagent] The essential requirement 2 of 3 is satisfied\"\ntime=\"2026-09-20T17:39:44+01:00\" level=info msg=\"[hostagent] Waiting for the essential requirement 3 of 3: `Explicitly start ssh ControlMaster`\"\ntime=\"2026-09-20T17:39:44+01:00\" level=info msg=\"[hostagent] The essential requirement 3 of 3 is satisfied\"\ntime=\"2026-09-20T17:39:45+01:00\" level=info msg=\"[hostagent] Waiting for the guest agent to be running\"\ntime=\"2026-09-20T17:39:45+01:00\" level=info msg=\"[hostagent] Forwarding `/var/run/docker.sock` (guest) to `/Volumes/ZeoOrg20260920/runtime-ci/colima/wp-linux-org/docker.sock` (host)\"\ntime=\"2026-09-20T17:39:45+01:00\" level=info msg=\"[hostagent] Forwarding `/var/run/containerd/containerd.sock` (guest) to `/Volumes/ZeoOrg20260920/runtime-ci/colima/wp-linux-org/containerd.sock` (host)\"\ntime=\"2026-09-20T17:39:45+01:00\" level=warning msg=\"[hostagent] guest agent events closed unexpectedly\" error=\"rpc error: code = Unavailable desc = connection error: desc = \\\"transport: Error while dialing: Error Domain=NSPOSIXErrorDomain Code=54 Description=\\\\\\\"The operation couldn\u2019t be completed. Connection reset by peer\\\\\\\" UserInfo={\\\\n}\\\"\"\ntime=\"2026-09-20T17:39:55+01:00\" level=info msg=\"[hostagent] Guest agent is running\"\ntime=\"2026-09-20T17:39:55+01:00\" level=info msg=\"[hostagent] Waiting for the final requirement 1 of 1: `boot scripts must have finished`\"\ntime=\"2026-09-20T17:39:55+01:00\" level=info msg=\"[hostagent] Time sync: guest agent is alive, starting time synchronization\"\ntime=\"2026-09-20T17:39:55+01:00\" level=info msg=\"[hostagent] Not forwarding TCP 0.0.0.0:22\"\ntime=\"2026-09-20T17:39:55+01:00\" level=info msg=\"[hostagent] Forwarding TCP from 127.0.0.1:53 to 127.0.0.1:53\"\ntime=\"2026-09-20T17:39:55+01:00\" level=info msg=\"[hostagent] The final requirement 1 of 1 is satisfied\"\ntime=\"2026-09-20T17:39:55+01:00\" level=info msg=\"READY. Run `limactl shell colima-wp-linux-org` to open the shell.\"\ninstalling: 386 OK\ninstalling: amd64 OK\n{\n  \"supported\": [\n    \"linux/arm64\",\n    \"linux/amd64\",\n    \"linux/386\"\n  ],\n  \"emulators\": [\n    \"python3.12\",\n    \"qemu-i386\",\n    \"qemu-x86_64\"\n  ]\n}\ncolima-wp-linux-org\nSuccessfully created context \"colima-wp-linux-org\"\n", "stderr": "time=\"2026-09-20T17:39:37+01:00\" level=info msg=\"starting colima [profile=wp-linux-org]\"\ntime=\"2026-09-20T17:39:37+01:00\" level=info msg=\"runtime: docker\"\ntime=\"2026-09-20T17:39:37+01:00\" level=info msg=\"starting ...\" context=vm\ntime=\"2026-09-20T17:39:56+01:00\" level=info msg=\"provisioning ...\" context=docker\ntime=\"2026-09-20T17:39:57+01:00\" level=info msg=\"starting ...\" context=docker\ntime=\"2026-09-20T17:39:58+01:00\" level=info msg=done\n"}
```

## vm-stop.json

SHA256 `3dbb040eb6470f612ce4f252df29ecc00f316fa77b3f01212b048ea55d911db9`

```text
1: {"exit_code": 0, "stdout": "Stopping 'docker.service', but its triggering units are still active:\ndocker.socket\ncolima-wp-linux-org\ntime=\"2026-09-20T17:39:06+01:00\" level=info msg=\"Sending SIGINT to hostagent process 42481\"\ntime=\"2026-09-20T17:39:06+01:00\" level=info msg=\"Waiting for the host agent and the driver processes to shut down\"\ntime=\"2026-09-20T17:39:06+01:00\" level=info msg=\"[hostagent] Received SIGINT, shutting down the host agent\"\ntime=\"2026-09-20T17:39:06+01:00\" level=info msg=\"[hostagent] Shutting down the host agent\"\ntime=\"2026-09-20T17:39:06+01:00\" level=info msg=\"[hostagent] Stopping forwarding `/var/run/docker.sock` (guest) to `/Volumes/ZeoOrg20260920/runtime-ci/colima/wp-linux-org/docker.sock` (host)\"\ntime=\"2026-09-20T17:39:06+01:00\" level=info msg=\"[hostagent] Stopping forwarding `/var/run/containerd/containerd.sock` (guest) to `/Volumes/ZeoOrg20260920/runtime-ci/colima/wp-linux-org/containerd.sock` (host)\"\ntime=\"2026-09-20T17:39:06+01:00\" level=info msg=\"[hostagent] Unmounting disk `colima-wp-linux-org`\"\ntime=\"2026-09-20T17:39:06+01:00\" level=info msg=\"[hostagent] Shutting down VZ\"\ntime=\"2026-09-20T17:39:07+01:00\" level=info msg=\"[hostagent] [VZ] - vm state change: stopped\"\ntime=\"2026-09-20T17:39:07+01:00\" level=info msg=\"Waiting for the instance to shut down\"\ntime=\"2026-09-20T17:39:08+01:00\" level=info msg=\"The instance colima-wp-linux-org has shut down\"\n", "stderr": "time=\"2026-09-20T17:39:06+01:00\" level=info msg=\"stopping colima [profile=wp-linux-org]\"\ntime=\"2026-09-20T17:39:06+01:00\" level=info msg=\"stopping ...\" context=docker\ntime=\"2026-09-20T17:39:06+01:00\" level=info msg=\"stopping ...\" context=vm\ntime=\"2026-09-20T17:39:08+01:00\" level=info msg=done\n"}
```

## volume-after.json

SHA256 `dcb7ec9584bbfc503bf90d5a63516995108213f52fe0c9fc23f1daf81f861c5f`

```text
1: {
2:   "APFSContainerFree": 199115870208,
3:   "APFSContainerReference": "disk12",
4:   "APFSContainerSize": 206158430208,
5:   "APFSPhysicalStores": [
6:     {
7:       "APFSPhysicalStore": "disk11s2"
8:     }
9:   ],
10:   "APFSSnapshot": false,
11:   "Bootable": true,
12:   "BusProtocol": "Disk Image",
13:   "CanBeMadeBootable": false,
14:   "CanBeMadeBootableRequiresDestroy": false,
15:   "CapacityInUse": 6908919808,
16:   "Content": "41504653-0000-11AA-AA11-00306543ECAC",
17:   "DeviceBlockSize": 4096,
18:   "DeviceIdentifier": "disk12s1",
19:   "DeviceNode": "/dev/disk12s1",
20:   "DeviceTreePath": "IODeviceTree:/",
21:   "DiskUUID": "283DC34E-1271-47EF-A696-21AB1555BE35",
22:   "Ejectable": true,
23:   "EjectableMediaAutomaticUnderSoftwareControl": true,
24:   "EjectableOnly": true,
25:   "Encryption": false,
26:   "EncryptionThisVolumeProper": false,
27:   "FileVault": false,
28:   "FilesystemName": "APFS",
29:   "FilesystemType": "apfs",
30:   "FilesystemUserVisibleName": "APFS",
31:   "FreeSpace": 0,
32:   "GlobalPermissionsEnabled": false,
33:   "IOKitSize": 206158430208,
34:   "IORegistryEntryName": "ZeoOrg20260920",
35:   "Internal": false,
36:   "Locked": false,
37:   "MediaName": "",
38:   "MediaType": "Generic",
39:   "MountPoint": "/Volumes/ZeoOrg20260920",
40:   "OSInternalMedia": false,
41:   "ParentWholeDisk": "disk12",
42:   "PartitionMapPartition": false,
43:   "RAIDMaster": false,
44:   "RAIDSlice": false,
45:   "Removable": true,
46:   "RemovableMedia": true,
47:   "RemovableMediaOrExternalDevice": true,
48:   "SMARTDeviceSpecificKeysMayVaryNotGuaranteed": {},
49:   "SMARTStatus": "Not Supported",
50:   "Sealed": "No",
51:   "Size": 206158430208,
52:   "SupportsGlobalPermissionsDisable": true,
53:   "SystemImage": false,
54:   "TotalSize": 206158430208,
55:   "VolumeAllocationBlockSize": 4096,
56:   "VolumeName": "ZeoOrg20260920",
57:   "VolumeSize": 0,
58:   "VolumeUUID": "283DC34E-1271-47EF-A696-21AB1555BE35",
59:   "WholeDisk": false,
60:   "Writable": true,
61:   "WritableMedia": true,
62:   "WritableVolume": true
63: }
```

## volume-before.json

SHA256 `813e74d1adccab752591c74390d1df36d92efa25513536664542e77f1dd354a2`

```text
1: {
2:   "APFSContainerFree": 130193149952,
3:   "APFSContainerReference": "disk12",
4:   "APFSContainerSize": 137229197312,
5:   "APFSPhysicalStores": [
6:     {
7:       "APFSPhysicalStore": "disk11s2"
8:     }
9:   ],
10:   "APFSSnapshot": false,
11:   "Bootable": true,
12:   "BusProtocol": "Disk Image",
13:   "CanBeMadeBootable": false,
14:   "CanBeMadeBootableRequiresDestroy": false,
15:   "CapacityInUse": 6908788736,
16:   "Content": "41504653-0000-11AA-AA11-00306543ECAC",
17:   "DeviceBlockSize": 4096,
18:   "DeviceIdentifier": "disk12s1",
19:   "DeviceNode": "/dev/disk12s1",
20:   "DeviceTreePath": "IODeviceTree:/",
21:   "DiskUUID": "283DC34E-1271-47EF-A696-21AB1555BE35",
22:   "Ejectable": true,
23:   "EjectableMediaAutomaticUnderSoftwareControl": true,
24:   "EjectableOnly": true,
25:   "Encryption": false,
26:   "EncryptionThisVolumeProper": false,
27:   "FileVault": false,
28:   "FilesystemName": "APFS",
29:   "FilesystemType": "apfs",
30:   "FilesystemUserVisibleName": "APFS",
31:   "FreeSpace": 0,
32:   "GlobalPermissionsEnabled": false,
33:   "IOKitSize": 137229197312,
34:   "IORegistryEntryName": "ZeoOrg20260920",
35:   "Internal": false,
36:   "Locked": false,
37:   "MediaName": "",
38:   "MediaType": "Generic",
39:   "MountPoint": "/Volumes/ZeoOrg20260920",
40:   "OSInternalMedia": false,
41:   "ParentWholeDisk": "disk12",
42:   "PartitionMapPartition": false,
43:   "RAIDMaster": false,
44:   "RAIDSlice": false,
45:   "Removable": true,
46:   "RemovableMedia": true,
47:   "RemovableMediaOrExternalDevice": true,
48:   "SMARTDeviceSpecificKeysMayVaryNotGuaranteed": {},
49:   "SMARTStatus": "Not Supported",
50:   "Sealed": "No",
51:   "Size": 137229197312,
52:   "SupportsGlobalPermissionsDisable": true,
53:   "SystemImage": false,
54:   "TotalSize": 137229197312,
55:   "VolumeAllocationBlockSize": 4096,
56:   "VolumeName": "ZeoOrg20260920",
57:   "VolumeSize": 0,
58:   "VolumeUUID": "283DC34E-1271-47EF-A696-21AB1555BE35",
59:   "WholeDisk": false,
60:   "Writable": true,
61:   "WritableMedia": true,
62:   "WritableVolume": true
63: }
```
