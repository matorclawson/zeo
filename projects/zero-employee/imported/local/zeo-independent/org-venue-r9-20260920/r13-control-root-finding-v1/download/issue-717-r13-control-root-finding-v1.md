# Issue717: R-13 control-source refusal conflicts with the existing singleton topology

The source approvals are verified: PR132 d5b9285caadd490269af2c8bd6b7fbbbfee8d72b and PR137 da801d1116b5d978dd66c15383ceda0bf6362443 both APPROVED; PR137 remains draft. R-12 implementation is committed locally at d1e49badec52383ef35d374eb1a6aa081c979b44 and is undergoing the isolated gate. This packet makes no claim that it has passed or been published.

R-13 requires refusing a control source root equal to another worker's home. The existing singleton wp-control port file is inside precisely that home: /Volumes/ZeoCI20260914/runtime-ci/colima. The retained owner digest resolves to ducktyper-worker-20260919-v2, agent2, and its storage home is that same path. These are retained records already reviewed under R-9, not new live reads of DuckTyper's guest.

Applying the requested foreign-home refusal literally would reject the only accepted singleton control server, even with control_port_source_root explicitly pinned. Moving the control VM changes topology and would affect the shared server; ignoring the requested refusal would silently relax the ruling. Neither has been done.

## Requested bounded correction

Please rule whether the foreign-worker refusal should instead apply to the **selected VM/SSH identity and port-source directory**, allowing the wp-control directory under the old shared home while refusing another worker VM's directory. This preserves a single existing server and gives a falsifiable distinction: control /_lima/colima-wp-control/ssh.config versus worker /_lima/colima-wp-linux-canary/ssh.config. If refusal of the entire foreign Colima home is intentional, a separately reviewed relocation of the singleton control instance is required; no second server or copied port-file alias is proposed.

The unambiguous R-12 work continues independently. PR137 cannot receive its final combined qualification/App check until R-13 is resolved. R-15 then requires merging that main into PR132; issue719 remains after SOW01 and SOW02 opening.

## Retained evidence with file:line references

### worker-owner-before.json

SHA256 a2dcb802329455d5a9121e70dda4cb4b72fe0470c8eda0661be0a2662d882f10

```text
worker-owner-before.json:1: {
worker-owner-before.json:2:   "schema": "zeo.worker-admission-owner/v1",
worker-owner-before.json:3:   "root": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1",
worker-owner-before.json:4:   "policy_digest": "928e22eca25d8e8cd159192be72dcf7212040dec66ae6863a62a3c66ba0ad449"
worker-owner-before.json:5: }
```

### installed-worker-digests.json

SHA256 daa63d30db24829d189184be53ccd09396f98b98181895dea724c20d99225e3a

```text
installed-worker-digests.json:1: [
installed-worker-digests.json:2:   {
installed-worker-digests.json:3:     "id": "ducktyper-worker-20260919-v1",
installed-worker-digests.json:4:     "digest": "18c639a17b61f71b7f96a1c92090d4a28d5c6ef0a5bdcd929449de441a57a02a",
installed-worker-digests.json:5:     "agent_id": 2,
installed-worker-digests.json:6:     "colima_home": "/Volumes/ZeoCI20260914/runtime-ci/colima",
installed-worker-digests.json:7:     "service_name": "zeo-woodpecker-agent-ducktyper.service",
installed-worker-digests.json:8:     "repository": "rodriveracom/ducktyper",
installed-worker-digests.json:9:     "guest_root": "/home/rodbot.guest/ducktyper-agent"
installed-worker-digests.json:10:   },
installed-worker-digests.json:11:   {
installed-worker-digests.json:12:     "id": "ducktyper-worker-20260919-v2",
installed-worker-digests.json:13:     "digest": "928e22eca25d8e8cd159192be72dcf7212040dec66ae6863a62a3c66ba0ad449",
installed-worker-digests.json:14:     "agent_id": 2,
installed-worker-digests.json:15:     "colima_home": "/Volumes/ZeoCI20260914/runtime-ci/colima",
installed-worker-digests.json:16:     "service_name": "zeo-woodpecker-agent-ducktyper.service",
installed-worker-digests.json:17:     "repository": "rodriveracom/ducktyper",
installed-worker-digests.json:18:     "guest_root": "/home/rodbot.guest/ducktyper-agent"
installed-worker-digests.json:19:   },
installed-worker-digests.json:20:   {
installed-worker-digests.json:21:     "id": "org-worker-20260914-v3",
installed-worker-digests.json:22:     "digest": "a913ee63fb17d2fa7e327aef3507c03fc5f4a4cb5519d04cbe2f859d13592e8d",
installed-worker-digests.json:23:     "agent_id": 1,
installed-worker-digests.json:24:     "colima_home": "/Volumes/ZeoCI20260914/runtime-ci/colima",
installed-worker-digests.json:25:     "service_name": "zeo-woodpecker-agent.service",
installed-worker-digests.json:26:     "repository": "rodriveracom/org-zeroemployeeorg",
installed-worker-digests.json:27:     "guest_root": "/home/rodbot.guest/woodpecker-agent"
installed-worker-digests.json:28:   },
installed-worker-digests.json:29:   {
installed-worker-digests.json:30:     "id": "org-worker-20260914-v4",
installed-worker-digests.json:31:     "digest": "b2b6ce85aaf5ef04b3d0f2c0f78c99530eb62db86504596a8fda53e1ebd623f0",
installed-worker-digests.json:32:     "agent_id": 1,
installed-worker-digests.json:33:     "colima_home": "/Volumes/ZeoCI20260914/runtime-ci/colima",
installed-worker-digests.json:34:     "service_name": "zeo-woodpecker-agent.service",
installed-worker-digests.json:35:     "repository": "rodriveracom/org-zeroemployeeorg",
installed-worker-digests.json:36:     "guest_root": "/home/rodbot.guest/woodpecker-agent"
installed-worker-digests.json:37:   },
installed-worker-digests.json:38:   {
installed-worker-digests.json:39:     "id": "zeoapp-worker-20260919-v1",
installed-worker-digests.json:40:     "digest": "7423ba362db3848b12ca43840ec22d2819176c1b5b3f57bd9699322b87254d3d",
installed-worker-digests.json:41:     "agent_id": 3,
installed-worker-digests.json:42:     "colima_home": "/Volumes/ZeoCI20260914/runtime-ci/colima",
installed-worker-digests.json:43:     "service_name": "zeo-woodpecker-agent-zeoapp.service",
installed-worker-digests.json:44:     "repository": "rodriveracom/zeoapp",
installed-worker-digests.json:45:     "guest_root": "/home/rodbot.guest/zeoapp-agent"
installed-worker-digests.json:46:   }
installed-worker-digests.json:47: ]
```

### documents/worker-v4.json

SHA256 b752b82c06a03c639aa3bd6ea606f31902d1bf572866e0d569b134338a04e857

```text
documents/worker-v4.json:10:     "colima_home": "/Volumes/ZeoCI20260914/runtime-ci/colima",
documents/worker-v4.json:34:   "control_ssh_host": "lima-colima-wp-control",
documents/worker-v4.json:35:   "worker_port_file": "/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-linux-canary/ssh.config",
documents/worker-v4.json:36:   "control_port_file": "/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config",
```

## Binding text

Ruling: https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5749603148

> Refusal fixtures: control file outside the pinned root; control root equal to a worker home that is not this worker’s; relative or non-canonical paths; missing field on a policy that names a different home

No provisioning, credentials, authority installation, activation, revocation, source publication, or DuckTyper mutation occurred for this finding.

```text
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145
git status --short
(no output)
```
