The Swift app gains its dedicated repository, retained history and independent native build interface. Woodpecker validation and artifact-only release preparation replace the planned paid GitHub macOS path. Original Runtime app files, worktrees and live releases remain unchanged.

Preserves filtered app history from `zero-employee@df65a6c714497e45f1b7b7ed8f25824173de0caa`, license and source commit map. The original zeoapp main commit remains an ancestor and README is byte-identical. Native sources, assets, entitlements, tests, pinned renderer and versioned Runtime interface snapshot are retained. No Go source is needed to build the app; optional diagnostics consume explicit digest-checked Runtime artifacts.

- `.woodpecker/app-static.yml` targets the existing isolated Linux pool with exact-head, non-root shell/JSON/contract checks.
- The native recipe uses the existing protected nativeci controller and Woodpecker 3.18.1 local backend: full Operator build/tests, renderer, team, installer layout and mandatory editorial mock tests when PR #2's content package is present. No candidate-selected host commands or signing credentials.
- Recovered Operator delivery is GitHub Releases with signed/notarized DMGs and manual installation. Prepared helpers validate qualified artifacts, sign/notarize/package in a separate trusted venue and perform authorized GitHub draft/download-back verification. Nothing was signed or released.

Validation executed: shell syntax, JSON, YAML syntax and whitespace checks; preserved README/history. **Native compilation/tests, GUI acceptance and connected acceptance have not run.** No check status is fabricated. The GitHub template remains inactive; neither PR is ready because of static checks.

Concrete blockers are documented in `docs/ci/recovery-and-enrollment-20260919.md`: repository activation/webhook/status delivery are observed, but jobs remain pending and the infrastructure owner must resolve Linux pool admission; Runtime owner finishes retained guest custody and admits the app toolchain/plan/publication mapping, valid slash-containing base names and bounded artifact export. Signing custodian separately enrolls and authorizes release custody. No new controller or paid runner is proposed.

Review `docs/extraction-inventory.md`, `docs/design-inputs.md`, `docs/cutover-proposal.md`, `docs/evidence/ci-preparation-20260919.md`, `ci/README.md` and `ci/release/README.md`. PR #2 remains stacked on this branch and must be requalified whenever its base changes. Source cutover, Runtime rename, public release and original app removal remain coordinated later steps.

Woodpecker has attached real pending app-static checks through existing server repository20. This confirms repository activation and webhook/status wiring, not worker execution. Direct unauthenticated pipeline log inspection returns401; infrastructure owner must supply worker/queue evidence. Native checks remain blocked separately.
