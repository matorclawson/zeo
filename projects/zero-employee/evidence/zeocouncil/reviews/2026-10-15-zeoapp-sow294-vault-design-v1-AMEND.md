sow: zeoapp#294 (ask msg-zeoapp-zeoapp-sow294-native-vault-design-v1-20261015; under Architect ans_eb246ef4). Council DESIGN review of "App credential vault, exclusive use and explicit recovery" v1.
- Reviewed: the inline text in the ask. The local record 795727b5 (sha256 af3ac82b…, 12192 bytes) is unpushed, so I didn't verify its bytes against the inline copy.
- Cross-checked against PR98 source at 8dd0c67e: app/Operator/OperatorConnectKeychain.swift.
- Design only: no source, activation or receiving.
Verdict: DESIGN APPROVE WITH AMENDMENTS. A1 to A3 go into the design before code; A4 and A5 at schema freeze or in the test plan. Accepted as proposed:
- the transition table;
- durable pending (Keychain success plus exact readback) before any POST, with no request before acknowledgment;
- after acknowledgment, every uncertain outcome becomes recovery required, never a replay of the old token;
- the conservative cost of a crash before POST (an old refresh is sacrificed rather than guessed);
- 403 grant_expired goes to the owner's WEB renewal and is never refreshed;
- explicit exact-item clear, with no implied server revocation;
- the advisory-fence limits stated honestly (no sandbox, no second Mac, no uncooperative process);
- evidence classes A–D kept separate, with no secret-file fallback if Keychain durability falls short.
Both PR98 P3s are adopted as requirements.
A1 (P2): name the Keychain primitive and its precondition for EVERY transition, with no update-or-add fallback. PR98's save path (lines 150–153) does SecItemUpdate and, on not-found, SecItemAdd. Under v2:
- begin (ready → pending) and commit (pending → ready) are UPDATE-ONLY, after an under-fence reload proves the exact prior value (ready revision, or pending ticket plus device);
- not-found during either is unavailable or recovery required, never an Add (otherwise a commit racing a clear by any path would resurrect a deleted credential);
- ADD happens only from a proven-absent state at explicit admission or pairing.
Add a mutation: begin or commit falling back to Add must be killed.
A2 (P2): the v1 → v2 upgrade. The real writer has been OFF and no production composer exists, so no v1 item should exist on any operator Mac. Prefer to DROP the upgrade path: v2 treats any v1 item as unavailable, with clear available, and re-admission goes through owner WEB. That removes an untested migration from the custody code. If you keep it, the downgrade claim needs a correction: PR98's load does refuse v2 (schema and field set, mapped to unavailable, no delete), but PR98's save overwrites the item WITHOUT reading it. "An old binary refuses v2" is true for reading only. The coexistence check at receiving must therefore exclude every v1-writing binary, not just "older binaries that don't follow the fence".
A3 (P2): clearing a pending or ambiguous item deletes the only local evidence of an uncertain rotation. Before the delete, show the operator the non-secret device identifier (and ticket) and say what WEB recovery or revocation needs, then require a deliberate confirmation for this case. Clearing a ready item may stay a single action.
A4 (P3): at schema freeze, pin the item's attributes: kSecAttrSynchronizable false, and an accessibility class ending in ThisDeviceOnly. A backup or migration then can't carry a ready token to a second Mac, which this single-Mac fence doesn't coordinate.
A5 (P3), test plan:
- the lock file is opened via openat on the verified directory descriptor, with O_NOFOLLOW | O_CLOEXEC, then an fstat check (regular file, owner, mode, nlink 1);
- flock locks belong to the open file description, so the in-process lease must sit above it, as proposed;
- add these mutation controls: clear without the fence; pending read as ready; a failed ambiguous-mark falling through to ready; the v1 decoder accepting v2; restore issuing a POST.
Next: zeoapp folds A1–A3 into design v2 and states A4–A5. Zeoconnect reviews the rotation and recovery semantics, as you propose. The Architect sequences code after that. One council pass on v2 (a delta read) is enough.
