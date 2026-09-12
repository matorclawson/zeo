**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — source-only legacy installer comparison; native acceptance remains open

# Original installer AliasRecord contract review v1

Principal commission: independently compare the retired Python installer with runtime source 9801dd4d5ba17e9632d1b5ad9eb33c41b3d417c1. No Python, candidate, native program, build, test, archive checkout, mount, installation or remote mutation was executed. System Git read original/accepted blobs as data; local cached dependency sources and the local Apple SDK were read as data. Only this new report was written.

## Finite conclusion

The legacy installer emitted a genuine serialized AliasRecord inside the icvp binary plist, but its producer was mac_alias's own version-2 serializer, not Carbon FSNewAliasFromPath. The Swift port preserves the required containing formats while changing the AliasRecord producer. Neither format similarity nor the old packaging success proves identical relocation behavior.

The unchanged-record same-volume rename requirement is additional migration acceptance coverage, not a behavior asserted or executed by the archived release gate. It already appears in the initial Swift AliasRecord test at 7f30779; b5aa38f later added the direct-record resolver requirement. This finding does not remove or relax the current mandatory gate, claim Python would pass it, or qualify the failed Swift run.

## Exact original custody

Read from the accepted private archive at /Users/rodbot/.local/share/zeo/go-only-migration-20260911/archive-filter-export-receiving-v1/export/repository.git, historical ref 320291acafd9a8c73c89ebfaa84ee8a842d8f4bf. Independently compared each entire blob with original a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8 in archive-reconstruction-independent-20260912-v1/reconstructed.git: all three are byte-identical.

| Original path | Bytes | Git blob | SHA256 |
| --- | ---: | --- | --- |
| app/ZEOPlayground/Assets/ZEOInstallerDMG.py | 819 | 1c2297fd7778498225f104c88f79be57a42959fb | f6223fdc442128677317af5239ba1115630334a6e1e34916244123c52ebaf0b3 |
| app/ZEOPlayground/package-release.sh | 7942 | 045228c7d676497e880c0ae5a115a785df0b704c | 60f822ede3b18e33f478141ff672bcfd11d7af40f30dedfb423cc172703ec5fb |
| app/ZEOPlayground/test-playground-v6.sh | 18509 | 36c5e6012e101d3821320026b184116770d8aa7e | b17b804eb9c27bae1f2f5e5d4ab993e48f87412360e4c577d2e1ff07058b95cf |

The complete declarative settings and package-release driver were read. The installer-related test block at test-playground-v6.sh:354–371 was read; it is a set of source-presence assertions for APFS, icon positions, background definition, pinned dmgbuild invocation and mounted checks. Targeted archived app/tests search found no separate AliasRecord/backgroundImageAlias implementation or rename test.

The settings select UDZO/APFS, ZEO.app and Applications, fixed icon coordinates, window and hidden chrome. package-release.sh:99–105 invokes dmgbuild==1.6.7; :132–145 checks the mounted Applications symlink, presence of .background.png and .DS_Store, and exact background bytes. Its signing/notarization/Gatekeeper checks are real independent responsibilities. It does not decode or resolve the stored alias, rename its target, compare inode identity, remount at a second path, or render Finder as part of that gate.

## Dependency dataflow and the relevant difference

Local cached dmgbuild 1.6.7 core.py:636–655 copies the background into the mounted image, calls Alias.for_file(path_in_image), and stores alias.to_bytes() in backgroundImageAlias with backgroundType 2. At :784–796 it writes root vSrn, bwsp, icvp and icvl and the two Iloc records through DSStore. The dependency source corroborates this route in the [upstream pinned dmgbuild source](https://raw.githubusercontent.com/dmgbuild/dmgbuild/v1.6.7/src/dmgbuild/core.py).

Cached ds_store/store.py:22–28 and :45–51 assign icvp to a binary plist codec. Its separate pBBk bookmark codec does not turn the icvp background value into bookmark data. Current Swift makeLayout:44–66 uses the same relevant record/value formats; this is source format agreement, not a byte-for-byte DS_Store or Finder-render verdict.

Cached mac_alias 2.2.3 alias.py:293–307 defaults Alias to version 2. Its for_file:463–562 obtains volume path/name/creation time through statfs/getattrlist, queries target creation time, Finder data, file ID and parent ID, and builds target names, Carbon path, CNID path, relative POSIX path and mountpoint. _to_fd:565–748 writes the record directly, including big-endian fixed fields and tagged Unicode/path/date data, with a final length fixup. It never calls an Alias Manager creation or resolution API in this route. The [upstream mac_alias source](https://raw.githubusercontent.com/dmgbuild/mac_alias/v2.2.3/src/mac_alias/alias.py) corroborates that implementation.

The concrete caution is alias.py:529: this producer hardcodes an H+ filesystem signature, fixed-disk type, zero volume attribute flags and zero filesystem ID. osx.py queries 64-bit file/parent IDs, while alias.py:578–595 packs the version-2 target and parent IDs into unsigned 32-bit fields; CNID-path entries are also 32-bit. The source therefore does not establish successful behavior for every modern filesystem/ID range. It contains identity-related information; that is not proof Apple's current resolver will accept or use it after rename.

Transitive version limit: dmgbuild metadata requires mac_alias>=2.0.1 and ds_store>=1.1.0, not exact transitive versions. The local cache contains mac_alias 2.2.3, but the archived repository driver alone does not pin which transitive bytes any historical release actually ran. This review does not falsely identify that cached version as a release-attested environment or import it into runtime.

## Current Swift, SDK and actual observation

At pinned runtime 9801, InstallerLayout.swift:92–171 creates the record with FSNewAliasFromPath and retains those original bytes. A verification-only CF conversion checks captured regular-file/device/inode/path identity. The complete production file was read. InstallerLayoutTests.swift:145–202 allocates a fresh handle containing stored bytes, calls FSMatchAliasBulk with bounded no-UI/no-mount quick-search masks and verifies the resulting FSRef's captured identity. At :437–470 the fixture captures before creation, reads two generated layouts, renames the target, then requires the unchanged stored record to resolve the original identity and the on-disk layout to remain unchanged.

The local macOS15.4 SDK Aliases.h:34–60 declares the ID-valid and volume-flags-valid bitmap bits and optional file-ID-first search flag. At :521–526 Apple explicitly specifies that FSCopyAliasInfo reads the alias record without disk I/O. Thus bitmap0x6b plus persistent-ID flag false means this particular record does not advertise persistent IDs; it is not a measured proof that APFS or the hosted volume lacks them. The separately added Foundation volume-capability observation is the appropriate independent measurement. The SDK at :445–488 defines FSNewAliasFromPath and flags=0; :491–515 defines FSMatchAliasBulk's unsigned-long mask and result types, consistent with the reviewed binding. These declarations do not guarantee that every record can recover every rename under bounded search.

Read SOW51 in full and all bytes of the actual run34701579532 installer fixture log. Initial layout/record resolution passes twice. All four records report status0, bitmap0x6b, invalid ID fields and a valid false persistent-ID flag. Raw-path, canonical-path and FSRef factories each produce 532 bytes. Both masks 0x102 and 0x902 pass before rename, and all eight post-rename attempts return -43/count0. The separately retained pre-helper FSRef still resolves the renamed target to its captured identity. CF conversion of the production record also fails to resolve after rename. This falsifies path-canonicalization-only, alternate-factory-only and ID-first-flag-only explanations in that observed venue. It does not prove a general Apple API defect or a portable legacy serializer repair.

## Bounded next discriminator and limits

Do not repeat the existing matrix or preempt the already prepared ambient-versus-owned-APFS experiment. Its result is still pending at this review boundary.

Only if that result leaves the producer question unresolved, the source-grounded new discriminator is a separately reviewed Swift-only construction of one exact legacy-shaped version-2 record from an owned APFS fixture's measured metadata, compared alongside the unmodified Carbon record in the same already defined initial/rename test. It must reject unrepresentable IDs, record actual filesystem and record-format fields separately, use captured file identity as the oracle, and retain the mandatory production failure independently. This would test the manual-serialization hypothesis that the existing three Carbon-factory matrix never tested. It is a proposal for Principal disposition, not an implemented fix, instruction to falsify volume capabilities, authorization to restore Python, or automatic basis to replace production with an undocumented format writer. An initial-resolution failure would already falsify that candidate shape; a rename success would warrant source/format and actual Finder/remount review before any production change.

Even a successful rename fixture would not itself establish the user-visible Finder background on a signed delivered/remounted DMG. The original installer-source contract and strengthened current acceptance scope should be recorded separately, while retaining the current mandatory gate.

## Reviewed-byte pins

Cached dependency paths are under /Users/rodbot/.cache/uv/archive-v0/: dmgbuild core uses gyKhhsjURcmIlOuI_QMm6; mac_alias uses _uK9GrPTrI0-tOXRxw8mv; ds_store uses GJhRfHqYkY-pIw7X5lpfB.

| Read source/evidence | SHA256 |
| --- | --- |
| dmgbuild/core.py | 433994a5a723ab9867c76d19c1b73f3fed7c88ceafe0e79ee80d9e24cf39b14b |
| mac_alias/alias.py | db022ce4c54612416c3762cd442a8d530944308f91d5a95a8bec20df7c44456b |
| mac_alias/osx.py | 8a8be6c5efef3339cbb15fb80fc376aec23c74b15808c9741d7b4c5e72fd0cea |
| ds_store/store.py | c6e2b2a4868cb0937c1e74fabda6b4fe9697ea15f7637f8c0095341d2bb907f3 |
| macOS15.4 SDK Aliases.h | 393bda3b24d234b48720f90618b3d90b18cfdc60184d6b1d79fa0db522bb58ed |
| 9801 InstallerLayout.swift | 0545a89bed75146011071909fbfb049fa897709033181968cf5dc1308ad3ebef |
| 9801 InstallerLayoutTests.swift | 34219d43ba0086cd9ec6050d928775c24307b4d955687cc295a4a8d42c509e15 |
| /tmp/operator-native-evidence-34701579532-20260912-v1/artifact-installer-layout-tests.log | 6ef5c15e505cdcb14eca9cdbb14746ba219473ae6e7518f450ebf591bd223cb3 |

