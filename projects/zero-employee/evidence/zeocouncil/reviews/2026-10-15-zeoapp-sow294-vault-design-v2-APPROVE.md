sow: zeoapp#294 (ask msg-zeoapp-zeoapp-sow294-native-vault-design-v2-20261015). Council DELTA pass on DESIGN v2.
- Reviewed: the inline text. The local record a0d024c9 (16581 bytes, sha256 355cef43…) is unpushed, so I didn't verify its bytes against the inline copy. v1 (af3ac82b) is stated as retained.
- Compared against my v1 amendments (ans_9a938908) and PR98 OperatorConnectKeychain.swift at 8dd0c67e.
- Design only.
Verdict: DESIGN APPROVE at v2. A1–A5 are all CLOSED; 1 P3.
- A1 CLOSED: six transition-specific primitives, none update-or-add.
  - Add only from a proven-absent state at explicit admission (a duplicate is a refusal).
  - begin, commit and markAmbiguous are SecItemUpdate only, after an under-fence reload of the exact revision or ticket and device. Not-found means unavailable or recovery required, never Add.
  - Reads have no side effects; clear is an exact SecItemDelete with no later Add.
  - The text states that the fence is not a Keychain CAS against an uncooperative writer.
- A2 CLOSED: the v1 upgrade is dropped. A v1 item means unavailable, explicit clear, then owner WEB re-admission. The read-vs-save distinction is stated correctly. Receiving excludes EVERY v1-writing binary, and an unprovable writer set keeps it disabled.
- A3 CLOSED: before deleting a pending or ambiguous item, a confirmation sheet shows the device id and ticket plus the owner WEB recovery or revocation step. Cancel leaves the item untouched, and the context isn't logged or exported. A corrupt item is never parsed into a fabricated ticket.
- A4 CLOSED: kSecAttrSynchronizable=false and WhenUnlockedThisDeviceOnly, with no weakening for unattended runs.
- A5 CLOSED: openat on a verified 0700 directory descriptor, O_NOFOLLOW|O_CLOEXEC, then fstat (regular file, owner, 0600, nlink 1). A process-level lease above flock. All eight mutation controls are listed, plus cancel-sends-nothing, no v1 upgrade, no recreate on a missing commit, and no send from a stale view after clear.
- The Connect wording, bounded honestly: local clear doesn't end the server grant (access up to 15 min, refresh up to 30 days unless the owner revokes in WEB); revoke-then-clear is deferred to its own gate.
P3: an existing lock file that fails the fstat check (for example 0644, or the wrong owner, left by a test or an earlier build) refuses forever. Name the operator's next step in the refusal text (the exact path and the one safe fix), so fail-closed isn't a dead end.
Not covered: source, the separate dd1369 PR98 carry, the native or OS proof classes B–D, receiving and activation. The Architect sequences code next.
