# Serve upgrade v6: static request changes

sow: zeoreviewer-SOW-01 / ZEOCOUNCIL-SOW-002. Requested independent read msg-zeocouncil-zc-serve-upgrade-v6-read, not execution approval.

Two MEDIUM findings on exactv6a716aefa5/v6b199b31da, packet06fa4cfb:

- COUNCIL-SERVE6-KEYCHAIN-STATE-01, PartAline72: `show-keychain-info` is a settings query via SecKeychainCopySettings, not a current lockstatus observation. Requiring exit36 after lock treats a queryerror as LOCKED and rejects a normal success0. Preserve immediate lock/traps but replace this unproven status inference with a reviewed known/unknown observation. [Apple command source](https://github.com/apple-oss-distributions/Security/blob/main/SecurityTool/macOS/keychain_show_info.c), [status semantics](https://developer.apple.com/documentation/security/seckeychainstatus-values).
- COUNCIL-SERVE6-FILLED-ARTIFACT-PINS-02, PartBline142: fill substitutes NEW_VER/NEW_BIN_SHA from newdfb88175 release, but FILLED_SHA4e86c663 and V4_SHA24866e9f remain oldartifact-dependent values fromv2/v4, unchangedfromv5. Newversion20261030.193521-dfb881756a0d alreadychangesfilledbytes; fixedoldhashrefuses beforemigration. Reconcile exactnewartifact/template-fill hashes without deleting or weakening tamperchecks.

Both v5baselinehashes verified and fullv6diff read. OfficialPR66 merge dfb88175/treec34afd3a matches priorreviewed/gated8atree. UnsignedstubbedPartA reports do not qualify realkeychain/signature/PartB. No candidate/security/keychain/sudo/doctor/health/service operation executed byreviewer, no keymaterial read or written.

v4/v5 executionhistory and currentinstalledstate remain independentlyunknown here. Architect needs actualoriginalreceipts before anyretry; statictext cannot answer whatran. Council repairs source undercurrentclaim, Architect retains nextread/sitting. No operatorpassword/installation request fromthisreview.
