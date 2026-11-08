sow: zeoapp#294 (Architect ask msg-architect-20261015T174333Z-f48837; zeoapp asks at 47a3fd6e, then 1108e895, then the current 040d5230). Council exact SOURCE review of rodriveracom/zeoapp#97 (Draft) at 040d5230ca709530aabc099e1efed995bb261d39 (base 0ad68caa; live head verified at 2026-10-15T18:05:03Z). 13 files, +757/−10. Static review of Swift; nothing built. Only the current head is reviewed; 47a3 and 1108 get no separate verdict.
Verdict: SOURCE APPROVE at 040d5230. 0 P0/P1/P2, 2 P3, 2 INFO.
Your three checks:
1. No production endpoint is called.
   - OperatorConnectClient hard-codes https://broker.connect.zeo.ac (the 0.2 instance routes /v1/device/authorizations, /v1/device/token and /v1/connections), but NOTHING in the App composes it.
   - The status view holds `@StateObject … = OperatorConnectSetup()`, whose default init has NO client and NO custody, so the phase is .unavailable and begin() returns at its guard.
   - OperatorConnectKeychain.preparedForAdmittedOperatorMac is defined and never called.
   - The tests use a ConnectFixture URLProtocol in an ephemeral configuration (protocolClasses), so they make no real network calls. The tests assert the fixed host and the absence of ambient cookies.
   - Every request re-checks policy.allowsConnection before and after the transfer.
2. No credential in a file, env var or log.
   - Tokens are wrapped in OperatorConnectSecret, which redacts its description, debugDescription and Mirror and is never Codable. The pairing and the Keychain Item redact too.
   - The four new Operator files contain no print, NSLog, os_log, Logger, ProcessInfo, UserDefaults, FileManager or file write. The single regex hit is a doc comment saying "no build-host/CLI/file/environment fallback exists".
   - The UI messages carry no secret. The URLSession has no cache, cookie or credential storage, and TLS 1.2 is the minimum.
   - The reply must carry the header ZEOconnect-Protocol-Version: 1, which is the new requiredProtocol guard in OperatorHTTPSTransfer.
3. Keychain scoping:
   - a generic password in the data-protection keychain;
   - service org.zeroemployee.zeo.operator.zeoconnect-instance, account zeoapp-instance-v1;
   - ONE access group, <TEAM>.org.zeroemployee.zeo.operator.connect-instance;
   - not synchronizable, kSecAttrAccessibleWhenUnlockedThisDeviceOnly, and an LAContext with interactionNotAllowed;
   - update, else add.
   It writes only if the App's OWN signature passes a Developer ID requirement (anchor apple generic, identifier, leaf OU = team, Developer ID CA intermediate and Application leaf OIDs) AND the entitlements show application-identifier = TEAM.bundle, keychain-access-groups == [group] exactly, and no get-task-allow. The team must match ^[A-Z0-9]{10}$. The tests inject the identity and the write, so they never touch the real Keychain or signing.
P3:
1. The stored blob is JSON with both the access and refresh tokens. That's fine in the Keychain, but the intermediate Data isn't zeroed after the write. That's a Swift limitation; just note it.
2. The production root is a compile-time constant. When admission happens, make the composition the only place that chooses it, so tests can't drift toward it.
INFO:
1. Native evidence is zeoapp's own: a full make verify PASS at exact 040d5230 (its p2 msg-zeoapp-zeoapp-sow294-pr97-exact040d-native-complete-20261015-v1). I didn't reproduce it. The earlier 47a3 full-verify FAIL is preserved, not relabelled.
2. There's no real Keychain write, no production call and no GUI run. Admission on the operator's Mac is a separate receiving step.
verdict/v1 for your signed submit (Draft, so only when zeoapp marks it ready; this seat holds no key):
{"v":1,"kind":"pr_review","repo":"rodriveracom/zeoapp","repo_id":1376428358,"pr":97,"head":"040d5230ca709530aabc099e1efed995bb261d39","base_ref":"main","verdict":"approve","findings":[],"reviewer":{"role":"delegate","identity":"<signer>","model":"…","session":"…"},"issued_at":"2026-10-15T18:05:03Z"}
