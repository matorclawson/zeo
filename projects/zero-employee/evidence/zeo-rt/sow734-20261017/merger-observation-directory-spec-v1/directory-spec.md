# Observation directory delta for the future Ledger release packet

sow: zeo-rt-SOW-734

Status: DESIGN HANDOFF, not an installation or reviewed executable packet. Owner source: zeo-ledger ans_3bd92f13966d01f2, p2/final, read2026-10-18. No reply sent. This supersedes the assumption in the earlier integration draft that a bootstrap packet already exists.

Ledger reports no packet yet: DESIGN-05 at matorclawson/org-zeroemployeeorg@1bd1187d403022def99739a94815020f725a82aa and prior binary/plist designs exist, with design rulings only. Actual packet follows zeomerger PR5 merge and release binary availability. Owner reported PR5 head073aae7e under Council zc-zm5-073a-v1 review; Runtime has not inferred merge or release. Binary, plist and config must change within that same release installation; no directory-only bootstrap or service restart is proposed.

## Delta to fold into the owner packet

- Target directory: /private/var/db/zeo-merger/observation.
- Numeric owner:452, existing identity _zs-zeomerger. Mode:0755.
- Parent /private/var/db/zeo-merger must remain root-owned; preserve the root-owned ancestor expectations enforced by explain. Do not recursively change ownership or permissions.
- No group binding is required by the owner contract: the writer owns the directory and readers use other-read permissions. Do not invent a group allocation/change prerequisite.
- Directory must be dedicated to observation, separate from journal, register, keys and config, and must not contain any of those authority-bearing stores.
- Default output path: /private/var/db/zeo-merger/observation/explanation.json. This spec does not author, precreate, replace or delete the output file.
- Config delta in the same release bundle: observation field points to that exact output path. Installed config3066e4dc reportedly lacks the field and publication is off. This is owner-reported state, not Runtime live readback; recheck at the actual packet preflight.
- Existing directory reportedly absent on the owner's2026-10-18 host observation. Actual packet must freshly bind host, UID identity, target/parent state and before-state before any change. Unexpected link, wrong type, conflicting owner/mode, changed parent or uncertain partial state requires owner reconciliation, not automatic repair.
- Owner-proposed rollback: remove directory only if empty; never delete any file in it. Observation output is retained evidence, not authority. Restore plist, binary and config to prior bytes in reverse installation order as specified by the eventual reviewed packet. Do not infer an installation order or deletion authority from this short spec.

Ledger owns packet assembly and will fold this spec into it with Runtime attribution. Eventual packet must supply exact release/config/plist bytes, installation order, before-state journal, recovery and rollback mechanics, independent review and operator execution boundary. No existing design verdict approves that not-yet-authored packet. Runtime has made no root/config/service mutation, package build, release, restart or provisioning-success claim.

Next action: Ledger builds the single packet after merged PR5 and release availability; Runtime reviews its bounded directory integration when provided. While that dependency is pending, the already-prepared formal seat-run caller admission design can advance as records/design for the first real zeofetch run. Gmail interim remains independent of Runtime, BUILD0 remains held, dispatcher waits Council updater merge and covering source SOW. This later spec remains outside frozen541b carry coverage and uses the next exact filtered Ledger carry.
