---
sow: pomar
project: pomar
n: 33
rev: 1
schema_rev: 17
created: 2026-10-11
updated: 2026-10-11
supersedes: 32
requested_by: "operator directive 2026-10-10 support ProfRod go-live and coordinate protected checks with Architect"
status: PROGRESS
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/pomar-product-upgrade-20261010/fix-forward-20261011/source
branch: pomar-codex/registry-path-diagnosis-20261010-v1
last_host: ENG-UK-0006
last_head_sow_repo: cdaf731df826431de2856dc05f6b740ec9a4fc8d
last_head_work_repo: c39c38b86481522f687ddc6068b4fdc8608fe87d
done_when: "Verified product adoption, fresh signed native ProfRod release/artifact and owner activation/migration/public health"
restaufwand: 2
next_three_acts:
  - "Obtain Architect first review and merge of the single current-main fix-forward"
  - "After re-review, sign exact upgrade CLI on matormini, confirm product identifier and bind signed2195 payload"
  - "Adopt through reviewed product verb, verify actual readbacks, then ProfRod signed full build/artifact and owner deployment"
abweichung: DISCOVERED-WORK
ledger:
  - claim: control-socket-symlink-cannot-change-outside-file
    state: FINDING
    commit: pomar@c39c38b86481522f687ddc6068b4fdc8608fe87d
    check: "go test -count=1 ./internal/serviceupgrade -run TestControlFenceNeverChangesSocketSymlinkTarget -> PASS"
  - claim: actual-inline-codesign-check-passes-only-intended-requirement
    state: FINDING
    commit: pomar@c39c38b86481522f687ddc6068b4fdc8608fe87d
    check: "go test -count=1 -v ./internal/serviceupgrade -run TestCodesignInlineRequirementOnRealAdHocBinary -> exits 0,3,3,1 for own identifier, wrong identifier, certificate pin, old bare form"
  - claim: recovery-checks-both-archive-binaries-and-policy-before-effects
    state: FINDING
    commit: pomar@c39c38b86481522f687ddc6068b4fdc8608fe87d
    check: "go test -count=1 ./internal/serviceupgrade -run 'TestRollbackArchiveChecksBothBinariesBeforeRecovery|TestJournalRetainsSigningPolicyAndRollbackRefusesAnotherPolicy' -> PASS"

---

# Architect-blocked117 fixed forward; signing and adoption await re-review

Operator explicitly requested reading the blocking117 mail. The zmsg backend inbox/identity calls timed out8/30/60seconds despite a1ms host ping and HTTP200 static client, whose SHA matches installeda121106a. Outage report POST delivery is unconfirmed; its stable ID must be reused on retry. No mail/service/account/permission/host-key change or takeover of another seat. The proposed /Users/Shared handoff was absent on ENG-UK; operator then forwarded Architect's exact text in an asynchronous reply. That text, not guessed historical evidence, governs this fix. Its source counterexample path on another host was not assumed present here. Both blockers were reproduced/verified through new local behavioral regressions.

Public main and merged117 were011d7325d0cc83cfc34a3b79d293c70499b177c6. An independent no-hardlinks clone was prepared from preserved source and fetched into itself only; clean full fsck passed. Original qualified4c source, frozen2195 payload, original logs/records and backups were not altered. The previous4c packet remains historical, explicitly BLOCKED for deployment by Architect's subsequent findings; its qualification is not installation clearance. No build/sign/run of the upgrade release from uncorrected011 was performed. New testing builds only the corrected fix-forward source, never an operator release CLI.

One fix-forward PR119 https://github.com/zeroemployeeorg/pomar/pull/119 against main, exact sourcec39c38b86481522f687ddc6068b4fdc8608fe87d/tree131a19e928e49ff76f41945a6e68a9b2355d8266, seven files. Root socket chmods are removed at both closeControl and Verify. The manager creates0660; the administrator changes only the fixed directory through O_NOFOLLOW/O_DIRECTORY + fstat owner/mode custody + fchmod. The ctl.sock planted symlink test exercises0700/0750/0700 and retains the outside file's bytes and0600 mode, refuses directory symlink/foreign UID and leaves the directory unchanged on refusal. No real root file is used or changed by the regression.

codesign requirements now have the '=' inline selector. Real codesign on the actual ad-hoc Go test binary: own identifier exit0; wrong identifier exit3; internal certificate pin on ad-hoc exit3; old bare form exit1. No certificate/private key/keychain read or release signing. Optional(a) is also implemented: both archived binaries are hash/size/custody checked at LoadRollback and again before Restore makes any service query/stop. Optional(b): exact signing policy is written in target install record and every durable journal; mismatched recovery policy refused before effects.

Optional(c) persistent drain/reboot start-drained changes the service/payload contract, including frozen2195, and is deferred; current drain remains in memory. Optional(d) crash-temp cleanup also deferred: unknown pending files are retained for reconciliation rather than deleted by filename. Product docs name both remaining limitations. These optional requests are not falsely marked implemented or safe across reboot. Architect must assess the bounded current change at re-review; no extra council or routine operator diagnostic hunt is introduced.

Exact sourcec39c38b86481522f687ddc6068b4fdc8608fe87d passed full native make verify:68 Swift tests, Go suite/vet/gofmt/hygiene, static shim and real codesign controls. Separate serviceupgrade/CLI race tests passed. Wrapper41189 acquired normally without override and released normally; terminal original log and hash receipt are retained. The wrapper's optional global audit-log append was denied because that log belongs to504; stderr supplied actual lock events, and no permission was broadened. No VM, permanent service transaction or site job was admitted. Current source PR has exact independently matching local/GitHub tree/commit; no self-review or merge.

Architect is first requested reviewer through the existing zmsg channel. If mail remains unavailable, operator receives the concrete PR link as Architect requested. After re-review/merge, the intended path is matormini signing of the exact upgrade CLI with independently retained ac.zeo.pomar product identifier/certificate binding, then signed2195 service payload through the product verb and actual installed hash/history/key/caller/class/budget readbacks. No signature or qualification transfers silently from old bytes. New signed bytes require a new sealed manifest; original development-transition packet is retained as historical. ProfRod then owns the fresh signed full build/artifact and deployment/public health. Production success and restored confidence are not claimed.

Prior records823 canonical32/headcdaf731df826431de2856dc05f6b740ec9a4fc8d/tree def20ad32916cd641f0ff0b3f05b6a8c791f2637 remain additions-only. Ledger grade of31 is prior-head evidence;32/current33 grade is pending while mail is unavailable, not transferred. New source/records and exact terminal evidence are preserved with full Git objects and verified independent recovery, excluding caches/images/provider credentials. All decisions/ruling requests this session are filed in the SOW chain: yes. Resume from the exact fix-forward PR and direct Architect review, not original011/4c operator recipe.
