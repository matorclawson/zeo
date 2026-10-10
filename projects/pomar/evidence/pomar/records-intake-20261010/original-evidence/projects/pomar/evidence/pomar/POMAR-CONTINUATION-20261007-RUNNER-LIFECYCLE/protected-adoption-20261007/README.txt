ProfRod protected runner adoption preparation — 2026-10-07

Selected arrangement
The shared protected Pomar manager remains _pomar410, retaining its existing
CI signer. _profrodci65020/GID65020 is a dedicated, hidden, login-disabled
ProfRod caller, distinct from rodbot503, existing zeo-ci and host build/admin.
Its class is ci-profrod-site, fixed reviewed main and fixed hetzner-ci command.
The read-only profrod-site repository deploy key is generated in place under
_pomar's private .ssh; only its public half is exported. No existing key,
account or configuration is replaced. Existing SSH aliases are included.
The canonical mirror origin remains https://github.com/rodriveracom/profrod-site.git.

op-profrod-prep-v1.sh prepare performs only account/key/config preparation.
It DOES NOT add the new caller to pomarctl, stop/upgrade any daemon, launch a
guest or admit CI. Unsealed existing/partial state stops rather than overwrites.
Run as riverar through attended sudo after checking this packet's SHA256SUMS.
Shell syntax and the file checksums have been checked; no root execution has
occurred in this continuation because sudo -n requires a password.

The selected new manager budget is 8CPU/20GiB, including its normal VM overhead.
Class concurrency remains a ceiling. Conservatively reserve 4CPU/~8.6GiB for
CC's held/running ceiling, 2CPU/~4.3GiB for the RT development recipient, and
2CPU/8GiB for the host. This totals16CPU/~40.9GiB on measured16CPU/48GiB.
Any additional unaccounted work holds admission. These are reserved bounds,
not claims of measured full-job capacity or of cc-3 consuming no resources.
The existing manager still has its old12CPU/24GiB budget; selection is not adoption.

After this preparation PASS
ProfRod's source owner registers the exported PUBLIC deploy key read-only on
the exact profrod-site repository. The next protected upgrade packet must
verify the original installed record/binaries/public key and no live attempts;
archive old binaries/plist/record; close admissions and inspect existing
connections/mirror sync; install qualified combined-main artifacts; load/check
the exact image and build/verify the protected base through supported APIs;
install explicit class-scoped caller/source configuration and aggregate budget;
start only the existing shared daemon and verify permitted/refused project
access, unchanged key and protected pins. No new daemon per project.

Combined Pomar source62716ceddc52c1aa09f12d1d7e6fadfcead0d547 passed make verify.
Retained artifact hashes are in ../combined-qualified-artifacts.sha256.
ProfRod reviewed source67d932fb516fe4659e156dc742f201114fa4d8e5 and all5233
source files passed independent verification. Old opportunity samples are
stale: fresh registered acquisitions must bind this source immediately before
one original admission. Inspect an uncertain original, never repeat for metrics.
A second measurement is not a prerequisite to consuming the first valid result.
First full ProfRod CI/result and release acceptance remain pending; ProfRod
owns proof/host assembly/Hetzner/Cloudflare activation.
