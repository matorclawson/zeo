# App requester contribution: pure private-review LaunchDaemon plan

sow: Runtime715rev64 / App34rev13 contribution proposal. Root is architectural/effects owner; App requester implements after exact2 scope confirmation. Base matorclawson/zeoruntime@e1facc3457bb9e2744acb41ab72ba36feae91786, tree4b911c35743bba5f236ca0028fe6a3be06b53eea. Root source worktree clean; only existing pilothost source/index/stage/tests. Root confirms no own writer on proposed NEW internal/pilothost/launchd_plan.go and internal/pilothost/launchd_plan_test.go. Both absent in exact tree. Use own isolated branch/worktree; no Root shared checkout mutation. This hunk does not duplicate archive verification, install native files or create a service.

Proposed exported API in package pilothost:

```go
type PrivateReviewPlan struct {
    RuntimePackageSHA256 string
    PythonExecutableSHA256 string
    ConfigBytes int
    ConfigSHA256 string
}
func RenderPrivateReviewLaunchDaemon(PrivateReviewPlan) ([]byte, error)
```

Input is trusted installer-owned descriptor data, never browser or arbitrary host RPC fields. No actual runtime package/interpreter/config digest issued by this proposal: absent values refuse. All digests strict lower64hex/nonzero; ConfigBytes1..16384. The pure renderer validates lexical form only, NOT file custody/native UID existence/interpreter qualification. Root's eventual installer must verify actual root-owned immutable package + executable/config hashes and dedicated native497 before use. Renderer success is not authority.

Fixed policy, no caller overrides:

* root /private/var/db/zeoapp-web; source release /releases/c178234b02c5a28c84254a0f3badcd8b76c00011; server app/ConversationWeb/server.py within that release; runtime /runtime/RuntimePackageSHA256/bin/python3. PythonExecutableSHA256 remains validation/audit metadata; no invented claim hash verification happened. Root will package and qualify that actual runtime separately.
* Label ac.zeo.zeoapp-web, UserName _zeoappweb, GroupName _zeoappweb; expected native UID/GID497 are install preconditions, NOT plist integer keys. Do not substitute503/504 or grant authority through a plan field.
* ProgramArguments EXACT [fixed Python path, fixed server path, --private-review, decimal ConfigBytes, ConfigSHA256, 4398]. I independently read merged server.py __main__: config argv is integer expected byte COUNT plus SHA, not a config pathname/body. Loopback binding is App server's fixed127.0.0.1; no argument for public bind, shell, Connect, Messenger, model or credentials. Do not add Python -I ad hoc: local module import and qualified interpreter closure are separate acceptance conditions.
* WorkingDirectory fixed ConversationWeb dir. RunAtLoad false; KeepAlive false; explicit operator start is later Root installer responsibility. Nice10, Umask integer63 (octal077), ProcessType Background. No auto retry/restart or implicit sign-in.
* Fixed minimal EnvironmentVariables: PATH=/usr/bin:/bin, PYTHONNOUSERSITE=1, PYTHONDONTWRITEBYTECODE=1. No inherited/dynamic env, licence/provider key, PYTHONPATH, HOME or secret config. Fixed StandardOutPath /private/var/db/zeoapp-web/logs/service.out and StandardErrorPath service.err; native permissions/size handling are unimplemented installer obligations, not proved by plist output.
* Emit deterministic valid launchd plist XML with standard Go library escaping/encoding, no external dependencies, no shell template/eval/sudo/start/OS lookup/file read/write. Unit target /Library/LaunchDaemons/ac.zeo.zeoapp-web.plist is descriptive; renderer does not install it. No Tailscale/Serve/Funnel/account/private-copy effects.

Meaningful tests: parse output as plist XML and assert exact allowed keys/types/arguments/user/group/label/workingdir/env/explicit-start flags; all invalid/missing/uppercase/zero digests and bytecountbounds refuse with no output; hostile strings cannot inject keys/argv/env or alter fixed4398/source/account. Preserve neighboring e1facc verifier/stager untouched. No candidate tests on Mac; proper admitted ENG focused/full exact-head gate + independent review before PR. This is about1–2h source authoring removed from Root queue (estimate, not App accepted ETA); critical native installer/Python/custody/recovery/ACL/consumer acceptance remain Root-owned.
