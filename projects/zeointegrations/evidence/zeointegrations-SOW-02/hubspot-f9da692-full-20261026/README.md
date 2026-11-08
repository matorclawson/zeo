# HubSpot source qualification at f9da692

sow: zeointegrations-SOW-02 rev13

Actual fresh public GitHub clone on ENG-UK-0006, HEAD
f9da692a558d05f24a3d275d23e17163249f742f, tree
90876fab29241fd5135f871b73432ccd63b25be1. Authoring and pushing stay on Mat;
only gates ran on eng-uk-0006. No GitHub key enrollment or provider credential
was needed to fetch this public source. No source bytes changed during gates.

| Gate | Result | Tests | Clean before/after | EXIT | Log SHA256 |
|---|---|---|---|---|---|
| Python3.14.3 make setup verify | PASS | 110: root11, Loops34, Kit32, HubSpot33 | 0/0 | 0 | 4d31bb86024e817e70a1bcafd4d8026e058086b5707a8d45348a7155f49c5415 |
| Python3.12.12 HubSpot make verify | PASS | 33 | 0/0 | 0 | 3a8beccc8a3e84edc4207d96282f5c4154ca53976747400e985f5106954117e1 |
| Built wheel and sdist inspection | PASS | source/license/NOTICE/namespace/metadata contents | 0 | 0 | 938b5efe23a9a1851dc2d135cda93eb31fd70c31c14024dab0cf90c19172f55f |

The original offline3.12 gate failed EXIT2 because the exact locked cp312
pydantic-core2.50.1 wheel was absent from cache. gate-py312.log preserves that
failure (SHAb3bcfdd8c0a094a6b55077d8b17d1622ef894f645625899ac97f3138c3da6146).
Filled the already-frozen approved closure via uv sync --frozen, without
changing dependencies, lock, interpreter or source. cache-prepare-py312.log
SHA7203dab93d1320c7d919ec2135cbb1bb93b49b8bdc13d274ff4ed545e2d12a01
records the preparation. Only the failed3.12 gate was rerun; the passing root
gate was not repeated. No interpreter download or provider network call.

Installed noneditable source identity, inert imports, implicit namespace,
private helper exports, guarded workflow/refusal cases and both peer findings
are included in the passing tests. Inspection independently matched every
provider module, MIT and NOTICE bytes in wheel/sdist to current source; checked
Python>=3.12, the two existing provider dependency families and absence of Core
service/entrypoint/namespace shadowing. Complete artifact hashes are in JSON.

These builds are qualification artifacts, not a publication or release. A
separate grant and canonical vendored-wheel record are still needed. Core owns
its hard dependency and forwarding modules; old Core submodule and new package
must be the same class object, with shims merging only after the pinned wheel
is installable. Actual locked Broker/Newsroom receiving is separate.

## Installed namespace coexistence

One additional acceptance check installed the actual Loops, Kit and HubSpot
wheels together in a separate clean Python3.14 environment. `uv pip check`
passed; all three modules coexist in the implicit namespace with disjoint paths,
HubSpot installed bytes equal source, root/submodule EmailDraft is the same
class, no Core imports or lifecycle entrypoints appear, and imports run with
network connections denied and credential environment cleared. Source remains
exact f9da692/tree90876fab, clean0. This checks the explicit namespace boundary,
not a second execution of the passing source suite or old Core compatibility.

Initial offline installation stopped on missing cached registry wheels; the
original namespace-coexist.log is retained. Exported the unchanged frozen
HubSpot lock with hashes, prepared those exact approved dependencies, then
installed all three local wheels offline with no dependency resolution and
checked installed compatibility. No dependency, lock or source changed.
Final namespace-coexist.json SHA256
326b7a8b18e86a9fabdb0e1633ca8ab1f0547067b07dbb54a5b5b9c03a2956eb;
complete install/check log SHA256
5f4a6049b4797ed5588ecb7d3a30cce83eef33dde44eac2f519f5bdd22bc9078.
This is synthetic installed coexistence, not a released artifact, Core forwarding
or actual Broker receiving.

## H5 erratum: interpreter hashes measured after the fact

Council item215 requested this after-the-fact supplement. At2026-10-26T02:10:02Z
on ENG-UK-0006, measured the exact binaries at the paths recorded for the gates,
and verified their corresponding gate environment symlinks resolve to those
same files. Original logs remain byte-for-byte unchanged:

- Python3.14.3 lane binary SHA256 fe027e1504df20b6b93b1c9dbc2695a3dc592cd0dc7916b1a3349c97d9104527.
- uv-managed Python3.12.12 binary SHA256 53f52d41906f7ce9d371676e43a41a2922f49828508e1aec25c3ecb06c032576.

Full recorded/resolved paths, sizes, versions, measurement time and original
log digests are in interpreter-sha256-after-the-fact-erratum.json. These are
current measurements after gate completion, not original-time attestations or
proof that a binary could never have changed. No gate or source head was rerun
or altered to manufacture those historical measurements.
