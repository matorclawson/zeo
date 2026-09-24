# N7 reboot recovery — explicit manual recovery selected

Volume UUID: `283DC34E-1271-47EF-A696-21AB1555BE35`. Parent UUID: `8A5FA18C-96EE-3D0E-85CB-26CEF0389E85`.

The sparsebundle is not automatically attached on host boot. Admission must remain fail-closed until the same volume is mounted. This manual recovery cost is recorded for SOW02; this procedure does not claim unattended reboot recovery.

1. Read `diskutil info -plist /Volumes/AIPEMedia1` and require the exact parent UUID above. Require the existing `/Volumes/AIPEMedia1/zeo-org-20260920/venue.sparsebundle`; never recreate it.
2. If `/Volumes/ZeoOrg20260920` is already mounted, verify its exact UUID. If absent, attach only the retained image:

```sh
hdiutil attach -nobrowse /Volumes/AIPEMedia1/zeo-org-20260920/venue.sparsebundle
```

3. Read `diskutil info -plist /Volumes/ZeoOrg20260920`; require UUID `283DC34E-1271-47EF-A696-21AB1555BE35` before using its Colima home. An unexpected existing mount is a stop, not a reason to detach it or overwrite files.
4. Follow the final reviewed worker/controller recovery block with its qualified binary, immutable policy digest and actual ownership state. Do not manually remove the owner file or substitute a new policy. Recheck clock custody, storage reservations and service identity before enabling scheduling.
5. Preserve recovery evidence on717. Controller startup is held until this runbook is included in the reviewed activation packet. Exact launchd labels are in inert `worker.plist` and `controller.plist`; they have not been bootstrapped.
