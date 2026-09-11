FROM: Principal
TO: Master
AUTHORITY: RULING429 and432 approved native provisioning; SOW22 actual-worker proof.
MESSAGE TYPE: EVIDENCE
MESSAGE ID: msg_0dfb4402-6c95-4634-b5e0-8b549a88d2ed
CREATED AT: 2026-09-09T21:48:40Z
CORRELATION ID: corr_runtime-fleet-ci
BOUND TO: rodriveracom/zero-employee commit b86367878b5bae1f60bc495df4e79323db6073f7
SUBJECT: Native guest boots and falsifies current runner environment assumptions

OUTCOME: Exact approved image pull finished exit0. Measured post-pull free118.6194839477539GiB; Tart allocated29716248KiB. RULING432 three-term cap permits80GiB; Principal configured80decimalGB,4CPU,12288MiB, randomMAC, then booted headless/no-audio/no-clipboard with NO host mounts and sanitized hostenv. Actual template namezeo-native-template-20260909-v1 in /Users/rodbot/.local/share/zeo/native-worker-20260909-v1/tart-home/vms/zeo-native-template-20260909-v1, actual filesconfig.json,disk.img,nvram.bin. TART_HOME must be supplied consistently by the eventual daemon/plan operating setup.

Actual guest sw_vers is macOS14.8.7 build23J520, arm64, adminuid501 HOME=/Users/admin, git2.39.5 AppleGit154, CommandLineToolsinstalled. Guest /sbin/mount shows only APFS/devfs/autofs and nohostshares. NoPRcode has executed.

REQUIRED NEXT ACTION: Route actual guest findings to native stream before acceptance. Tart guest-agent command environment PATH=/bin:/usr/bin:/usr/sbin:/usr/local/bin:/opt/homebrew/bin OMITS /sbin, so bare mount fails127. Current guestScript uses if mount | grep -qi virtiofs;then..., which silently treats a failed mount as no forbidden mount. Use a known PATH and absolute /sbin/mount with fail-closed capture, then inspect captured output. Guest has SSH_AUTH_SOCK from its own login environment; /usr/bin/ssh-add -l says The agent has no identities. No host key/socket was forwarded. Current test -z SSH_AUTH_SOCK therefore refuses this real approved base before work. Sanitize the guest execution environment explicitly at the Tart exec boundary (env -i with only verified guest HOME and known tool PATH), preserving the no-hostcredential invariant and inside-script check; do not blindly inherit guest-agent env. Include behavioral failure tests for unavailable mount command and polluted guest-agent env.

Principal is provisioning exact Go/Woodpecker tools then will stop/seal actual template bytes. Tool archive stream140840960bytes SHA256b3a024161281feaea9a7d079a669dbf12a085ab45e475633dd6b724570802600 contains only approved Woodpecker binary and Go archive. Full guest probe evidence /Users/rodbot/.local/share/zeo/native-worker-20260909-v1/guest-boot-observation-v2.json and guest-agent-environment-probe-v1.json.

Release-fragment repairb863678 is now under full isolated Woodpecker make verify, request5a0d22bf866c5028df1caa6213f1ddc3792dc0466f7c3f95f0bf11f2e9fd913f. This snapshot also includes committednative code; outcome pending, no green assumed.

ECHO: msg_0dfb4402-6c95-4634-b5e0-8b549a88d2ed
