# HubSpot 0.1.0 canonical release candidate

sow: zeointegrations-SOW-02

Allocated by Architect ans_b98ab2b123335f3f: after observed source merge, two
clean canonical builds, then only releases/hubspot/0.1.0/release.json and the
wheel. Official PR9 merged02:06:48Z at6432173891eca78c673c592a422e37ab9c089578,
tree90876fab29241fd5135f871b73432ccd63b25be1. Qualified source was f9da692;
its gate is not relabelled as a gate on the merge commit.

Two independent fresh public GitHub clones on eng-uk-0006 built offline at
actual6432173, both clean0/0 and EXIT0. Wheel22,004B SHA256
5225a18818d84d48f7d5df94c0d3b7d6c87856bdfb11ad10de20bbe1932e16d8
is byte-identical across both. The original logs bind HEAD/tree, Python/uv
hashes measured within the build, before/after clean state and EXIT:

- canonical-build1.log SHA3352ee43c8d6e2574c445532de0a0e4ac251efe3185462dad2854b0cddbb0cc5.
- canonical-build2.log SHA7be14240bc45a9b9f3a2f7e5e6b23213e3b8206d39767ad7dfd1d0fd29b26078.

Authoring and pushing occurred on Mat. Release candidate
c20b8fabc0419205b005647fdcd72ede81efdcba, tree
33d30877f17e7505f5c94d3072aeaefa0fe1b203 adds exactly the two allocated paths
against6432173; no package/lock/policy/CI or Core/Broker changes.

| Gate/check, on eng-uk-0006 | Result | Clean before/after | EXIT | Log SHA256 |
|---|---|---|---|---|
| Python3.14.3 make setup verify | PASS110: root11/Loops34/Kit32/HubSpot33 | 0/0 | 0 | e86a049376b21ea4aa458a981a1a811a1f272ca6f92bad695655a91647020d7e |
| Exact release wheel installed on clean Python3.12.12 + all33 HubSpot tests and dependency check | PASS | 0/0 | 0 | c8faba2e49411559f3a22bd54326a4abe96fa7a520a0fe7473fa4ec0e2cfaa9b |
| Two-path, source-pin, build-log/wheel bytes, canonical modules/MIT/NOTICE inspection | PASS | 0 | 0 | 39f4a9d0ff9a1b65e85c2b7c0c88cf4bac395e8b991e4e7e288ed7180a6a52e1 |

Initial offline3.12 artifact setup failed on unavailable cached registry data,
not a test or source failure. The original gate-release-wheel-py312.log is
retained (SHAeacf383fc0536a8eaf4a95adb61710d9fb2f18e66b0d4fbf60a89b264399a5a8).
Prepared only the exported, hash-pinned runtime closure from unchanged frozen
lock; original preparation log SHA6345aff786bf47fb8c22451a1848b33da9a4f6f331f778c9c500ba3c0c27313e
is retained. Then installed the actual local release wheel offline without
dependency resolution and ran its tests. End-to-end preparation used network
for approved registry artifacts; wheel tests and both canonical builds are
labelled separately. The passing full3.14 gate was not repeated. No interpreter,
dependency pin, source or provider credentials changed; no live provider calls.

The new build and gate logs record interpreter SHA before and after execution:
3.14 fe027e1504df20b6b93b1c9dbc2695a3dc592cd0dc7916b1a3349c97d9104527;
3.12 53f52d41906f7ce9d371676e43a41a2922f49828508e1aec25c3ecb06c032576.
The original source H5 after-the-fact erratum is separately published and is
not treated as this original-time release measurement.

Review, Architect signing and canonical release merge remain required. The
hash-bound record is not itself a cryptographic signature. Only the observed
release merge can supply the final immutable artifact URL/pin to Core. Core
owns HARDdependency/forwarding/tool/lifecycle/soleentrypoint and same-class-is
acceptance; no consumer installs an extra. Locked Broker/Newsroom checks and
actual provider operation remain separate. Known nonblocking source P3s and
H10 are retained in the execution checkpoint, not folded into these two paths.
