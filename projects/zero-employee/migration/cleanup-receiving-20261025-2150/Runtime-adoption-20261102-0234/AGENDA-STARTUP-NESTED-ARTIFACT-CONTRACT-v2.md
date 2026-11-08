# Agenda startup nested artifact contract v2

sow Runtime715 / Agenda18 SAME startup/bridge contribution. Response to ans_12a10065c7b4ed12. Completes nested schemas in partition fe06962f; no source operation, new live grant or actual receipt is issued. Runtime owns bridge/auth/provider/profile installation; Agenda owns agreed startup reader and sender adapter. Exact schema names and fields below replace semantic-only descriptions. Do not add optional/unknown keys or a Boolean that asserts adoption.

## Common wire and trust rules

All objects use exact case-sensitive keys, reject duplicates/folded aliases, unknown/missing keys, null, nonfinite, trailing data and wrong JSON types through authorityjson. Integers are actual JSON integers decoded to the specified Go unsigned width; negative, fractional, exponent-to-float coercion and overflow refuse. Timestamps are strings parsed RFC3339Nano, UTC normalized, not zero; require valid_from <= observed_at < valid_until where applicable and trusted now inside the validity window (no caller clock). All SHA256 are64lowerhex; all config/binding/profile IDs match [a-z0-9][a-z0-9-]{0,95} and must exactly equal corresponding trusted startup value. Artifact paths and root paths are canonical absolute paths, no symlink component; no glob, URL, relative path or guessed production default.

**Artifact** is exactly {"path":string,"sha256":string}. No schema/owner/approved/status fields on this reference. Its authority is not the hash: the owning Root-provisioned startup config itself must be verified as protected, and each referenced document is independently read by the SAME <=1MiB bounded stableFD/rootUID0/singlelink/nosymlink/nonwriteable-ancestor reader, with exact digest checked. Every ancestor is root-owned and not group/other writable. Recheck path inode/digest before accepting startup snapshot. An owner-writable sameUID file cannot substitute. Enforce an aggregate <=1MiB budget over startup plus all referenced receipt/designation documents, max64 owners, not one unlimited budget per recursion. This graph is one level of typed references below startup except rootprofile/transport references described below; reject cycles/duplicate conflicting artifact paths and any document not consumed for its declared role. No credential contents in logs. The <=1MiB/closed-JSON aggregate applies to JSON configuration/receipt/designation/grant documents, not installed executable bytes or unit source. Typed executable Artifact validation hashes a stable protected regular fd in bounded chunks with a hard64MiB byte ceiling, without executing/importing it; unit_fragment is hash-only protected text <=1MiB, not JSON. Neither binary nor unit bytes count as recursive receipt documents. Artifact hash-only versus document parsing is selected by its fixed schema field, never by caller media-type/extension.

Startup **root_receipts**: required array of Artifact, length3 or4. Each document below has a unique role; require exactly organization, notification, socket_parent, with optional legacy_notification. Missing legacy evidence never means permission to migrate/delete it: installation remains held until Root explicitly reconciles legacy placement. Startup **profile_receipt**: one Artifact of profile/v1. Startup **transport_binding**: one Artifact of mailbox-binding/v1. These are reference objects, never inline caller assertions. Keep other already-agreed outer startup fields unchanged.

## Root-binding document

Discriminator `zeo.agenda-root-binding/v1`, exact keys/types:

| Key | Type / rule |
| --- | --- |
| schema | string exactly zeo.agenda-root-binding/v1 |
| configuration_id | string equal startup configuration_id |
| role | string enum organization, notification, socket_parent, legacy_notification |
| host | string equal actual local os.Hostname() and profile.host |
| path | canonical absolute string |
| device | uint64 |
| inode | uint64, nonzero |
| owner_uid | uint32 |
| owner_gid | uint32 |
| mode | uint32 numeric permission bits only, <=511 (0777) |
| read_only | bool; true exactly for legacy_notification, false otherwise |
| controller_executable_sha256 | string equal startup controller_executable_sha256 |
| profile_sha256 | string equal startup.profile_receipt.sha256 |
| observed_at | UTC timestamp string |
| valid_until | UTC timestamp string, no later than startup.expires_at |

For organization and notification, path must equal the corresponding outer startup *_root. socket_parent must equal filepath.Dir(startup.socket_path), not the socket file itself. legacy_notification names preserved original storage only and never becomes a writable current root. Root independently provisions receipt after reading actual existing directory identity/mode; loader opens actual directory O_DIRECTORY|O_NOFOLLOW, fstats and compares device/inode/UID/GID/mode to the receipt, plus canonical path. Current writable roots/socket parent must be owner-private0700 and UID match actual dedicated Runtime process UID; do not chmod/create/repair them in the reader. Require safe canonical ancestors and fail on replacement or changed metadata. Receipt host/time/digest matching without live filesystem equality is insufficient. Reading metadata of legacy path does not authorize opening/deleting/migrating contents. Existing Store root anchors remain authoritative on every operation; startup receipt does not bypass them.

## Enforced profile document

Discriminator `zeo.agenda-profile/v1`, exact keys/types:

| Key | Type / rule |
| --- | --- |
| schema | string exactly zeo.agenda-profile/v1 |
| configuration_id | string equal startup.configuration_id |
| profile_id | stable ID string |
| host | string equal actual local os.Hostname() |
| boot_id | Linux kernel boot UUID string |
| runtime_uid | uint32, nonzero and equal actual controller UID |
| runtime_gid | uint32, equal actual controller GID |
| controller_executable | Artifact, root-protected installed regular executable |
| service_unit | string exactly zeo-agenda-runtime.service for this proposed first profile |
| unit_fragment | Artifact of root-protected service unit bytes |
| cgroup_path | canonical absolute string below /sys/fs/cgroup, no escape |
| cgroup_device | uint64 |
| cgroup_inode | uint64, nonzero |
| memory_max_bytes | uint64 exactly2147483648 |
| memory_swap_max_bytes | uint64 exactly0 |
| tasks_max | uint32 exactly128 |
| state_disk_max_bytes | uint64 exactly268435456 |
| log_max_bytes | uint64 exactly16777216 |
| observed_at | UTC timestamp string |
| valid_until | UTC timestamp string, <= startup.expires_at |

This is the proposed Linux cgroup-v2 deployment contract; no host/unit/account/cgroup has been adopted or created by this document. Root must bind actual co-located Agenda daemon/Runtime listener before install. Profile host/boot and cgroup directory identity must match kernel facts; current process membership from /proc/self/cgroup must resolve to the exact observed cgroup. Read actual memory.max, memory.swap.max and pids.max and require the literal numeric limits above (not max). Verify executable digest equals startup.controller_executable_sha256 and actual kernel executable identity; unit fragment digest must match actual protected installed unit. Unit file claims alone do not prove applied limits. If actual service membership/limits cannot be observed, reject profile qualification. State/log caps require actual adopted enforcement/quota/rotation evidence during Root profile qualification; **the loader must not infer enforced disk/log bounds merely from these numeric declarations**. Activation remains held until that independent evidence is received; source parser tests are not the profile receipt issuer. Unsupported Darwin or missing Linux primitive returns profile unavailable; sampled RSS/RLIMIT_RSS/launchd metadata is not substituted. The fixed unit/path class here is planned source contract, not authorization to edit systemd/live host files.

## Mailbox transport-binding document

Discriminator `zeo.agenda-mailbox-binding/v1`, exact keys/types:

| Key | Type / rule |
| --- | --- |
| schema | string exactly zeo.agenda-mailbox-binding/v1 |
| configuration_id | string equal startup.configuration_id |
| binding_id | stable ID string |
| service | string exactly service:zeoagenda |
| backend | string exactly zeomessenger-mailbox/v1 |
| endpoint | canonical absolute http/https origin string; no userinfo/query/fragment/path except /, no redirects/proxy override; actual value supplied by Root after backend identity receiving |
| backend_host | string exactly zeo-internal-production-02 |
| backend_node_id | nonempty actual tailnet stable-node ID from independent owner receiving, never a request seat label |
| backend_sender_seat | string exactly zeoagenda-maintainer for the first service mapping, requires actual registry/node admission receiving |
| send_result_schema | string exactly zeomessenger.send/v1 |
| lookup_mode | string exactly sender-owned-sent |
| service_grant | Artifact of zeo.agenda-service-grant/v1; consumed only by Root bridge |
| profile_sha256 | string equal startup.profile_receipt.sha256 |
| controller_executable_sha256 | string equal startup.controller_executable_sha256 |
| observed_at | UTC timestamp string |
| valid_until | UTC timestamp string, <= startup.expires_at |

Agenda loader validates this closed shape, protection, digest and cross-bindings, but **does not construct a verified service grant or authenticate from its service/backend fields**. Pass the immutable binding to the Root-owned bridge constructor; missing/unavailable constructor/verified grant means nil/unconfigured sender. Root bridge must read the independently provisioned service_grant with its own strict schema/kernel/current-binding checks every SendNotification and LookupNotification, not cache an allow decision from startup. Agenda adapter never reads/forwards secret contents or manufactures grant state. Root owns grant nested schema/parser and actual provisioning as bridge implementation; it is deliberately opaque to Agenda startup reader. No service_grant file currently exists or is issued by this contract.

Backend node/seat/endpoint are transport routing facts only. They do not replace service authentication: Architect ans_b840 requires exact service/currentgrant/kernelcaller/purpose/recipient each call in Runtime bridge. Same-key replay/recipient/payload correlation and STORED/REFUSED/UNKNOWN semantics stay as decided. Sender-owned sent lookup is selected; unverified foreign GET scope is excluded. Root must verify selected backend request framing and actual sent result before qualification, not guess a lookup schema. Endpoint/network identity/registry admission cannot be self-certified by JSON; actual independent receiving is required before activation.

## Validation/ownership and next source step

Agenda may implement these exact closed types/parsers and cross-binding negative tests in its existing startup pair; no new file/path grant, no coordinator changes without preimage claim. Root-owned live validators/bridge provide actual protected designation, service auth, current profile and deployment facts; no test-only ownership skip or always-allow callback in production. Test fixtures may prove parsing/refusal and private mock IO only; label those separately from root/native observation controls. Cross-field mismatches, missing roles, duplicate/conflicting artifacts, stale times, root symlink/FD replacement, mode/UID/inode mismatch, unsupported profile, changed endpoint/seat/service and unavailable Root bridge must be falsifiable zero-early-effect controls. This supplement completes nested schema semantics, not a production receipt or operating grant.
