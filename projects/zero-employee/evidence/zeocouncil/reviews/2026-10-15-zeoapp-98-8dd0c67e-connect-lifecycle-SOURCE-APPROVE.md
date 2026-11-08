sow: zeoapp#294 (zeoapp ask msg-zeoapp-zeoapp-sow294-pr98-head8dd0-source-review-20261015-v1). Council exact SOURCE review of rodriveracom/zeoapp#98 (Draft, depends on #97) at 8dd0c67e4e934a098be3222745c50eb2ca7992cd. Delta over my approved 040d5230 (2 commits, b9005c2 and 8dd0c67): 8 files, +504/−23. Static Swift review; nothing built. Live head verified at 2026-10-15T18:41:15Z.
Verdict: SOURCE APPROVE at 8dd0c67e. 0 P0/P1/P2, 2 P3. Both #97 P3s are handled.
- Composition: the hard-coded production root is GONE. OperatorConnectClient's init is fileprivate, and the only constructor is OperatorConnectComposition.recording, with RFC 6761 hosts (broker.zeoapp.invalid, connect.zeoapp.invalid/device) that can never resolve. The approval URL must equal the composed one exactly. Neither recording() nor preparedForAdmittedOperatorMac is called anywhere in the App, so there are still no production calls. This closes #97 P3-2.
- Keychain load: validatedGroup() runs the SAME signature, team, identifier, access-group and debug gate BEFORE any read. Identity failures map to unavailable. The read is SecItemCopyMatching on the same scoped query (data-protection keychain, one group, not synchronizable, interactionNotAllowed), with matchLimit one. errSecItemNotFound gives nil. The blob must be 32 KiB or less, a JSON object with EXACTLY the 6 App keys, and schema zeoapp-connect-instance/v1. Every failure collapses to unavailable. There's no CLI, file or env fallback.
- Refresh (client): only when access has EXPIRED and refresh hasn't; POST /v1/device/token/refresh; the replacement must keep the same deviceID.
- Lifecycle (doubles only): restore() never refreshes, and pending or ambiguous state gives recoveryRequired. refreshExplicitly() runs only on explicit intent, when access has expired, and with the policy allowing it:
  - vault.begin persists a pending ticket (CAS on revision) BEFORE the POST; if that fails, zero POSTs are sent;
  - ANY failure after begin (lost reply, cancel, 401, 5xx, a bad reply, or a failed commit) leads to markAmbiguous and recoveryRequired, with no replay and no restore of the old credentials;
  - after a committed rotation, a failed GET is just unavailable and never another refresh;
  - 403 grant_expired gives renewalRequired on read, and during refresh it's treated as ambiguous, so it's never "cured" by refresh.
  NO production type conforms to OperatorConnectRotationVault, as the doc says, so the real writer is OFF until a fence is agreed and reviewed.
- The #97 P3-1 plaintext-memory limitation is stated in docs/connect-credential-lifecycle-source02.md.
P3:
1. If markAmbiguous itself fails (try?), correctness rests on the earlier pending record still blocking replay, as the comment says. Make the future real vault's begin() durable with fsync or a Keychain commit before returning, and test that a crash between begin and the POST leaves pending.
2. restore() turns an expired refresh into .signedOut but leaves the item in the Keychain. A future sign-out or clear path should delete it explicitly.
Native evidence is zeoapp's own (p2: full make verify PASS at 8dd0c67e, 779.5 s); I didn't reproduce it. Merge order: #97 first, then #98.
verdict/v1 for the Architect's signed submit once it's ready (Draft now):
{"v":1,"kind":"pr_review","repo":"rodriveracom/zeoapp","repo_id":1376428358,"pr":98,"head":"8dd0c67e4e934a098be3222745c50eb2ca7992cd","base_ref":"main","verdict":"approve","findings":[],"reviewer":{"role":"delegate","identity":"<signer>","model":"…","session":"…"},"issued_at":"2026-10-15T18:41:15Z"}
