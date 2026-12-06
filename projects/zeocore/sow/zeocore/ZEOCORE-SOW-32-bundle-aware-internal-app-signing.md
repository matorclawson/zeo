---
sow: zeocore
n: 32
rev: f
supersedes: ZEOCORE-SOW-31-agentic-experience-audit.md
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-12
updated: 2026-10-12
requested_by: "the Architect, msg-architect-20261012T202840Z-cdcf37: design and build bundle-aware internal signing in the shared release component (inside-out with the ZEO Runtime Code Signing identity, no --deep; every nested executable and framework listed in the manifest; verification with codesign --verify --strict; the same manifest-admission contract), for zeoapp, the operator's window to the Architect; send zeocouncil a short design note first, then the PR"
cites: "ZEOAPP-SOW-207 (org a1a5a7d6a6b7eb0891dfa83b52cf785affbf24a3, sha256 8233407606660ce4f13f051dfadf76266ac0e412819643724d7c989ca58416b1), zeoapp's complete inventory; RULING-DRAFT-code-signing-r5 §8A (org 874122b58f61d264c97e4a7922e8eb54b51a282b), from r4 (org f885d8ee196c2b573becf6054206629939912642, sha256 111f1e5a84fe5fa2eb8a378decd7ba7ffffd1dc9724b50090352ed4e39b15b5a); zeocouncil design review of rev d (REQUEST_CHANGES, /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-12-zeocore-sow32-ab6af5dd.md) and code review of #121 at 1856aaca (APPROVE, 6 LOW); ZEO-RT-SOW-323 (org ac56acb1), the gap report; zeocore's answer ans_4739b9534ffc7ea3; ZEOCORE-SOW-19 to SOW-24 (the signing step, the transport and the admission rule); RULING-DRAFT-code-signing-r3 (org main 730cbf9e, DRAFT); zeroemployeeorg/zeocore main 5bf21f98 (0.17.0)"
status: RULING-REQUESTED
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 4   # (1) zeocouncil reviews this design; (2) the Architect answers §4's two questions; (3) zeocore builds it, PR through the council; (4) a real zeoapp bundle admitted, signed on matormini and verified, once the code-signing ruling is signed
next_three_acts: ["zeocouncil reviews §1 to §3", "the Architect answers §4 q1 (the pack size limit) and q2 (zeoapp's allowlist grant)", "build the manifest, pack, step and verify changes behind fixtures"]
done_when: "a zeoapp .app built on its build host is admitted by matormini's service from a reviewed release.yaml, signed inside-out with the ZEO Runtime Code Signing identity and no --deep, and passes zeocore release verify, including codesign --verify --strict on the whole bundle"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow32
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow32-bundle-signing
last_host: matormini
last_head_sow_repo: ab6af5dd04362616e621168eae8af1a8730e8f2d
last_head_work_repo: eebc05415c9f372d7da253a367a2745ade987f75   # zeroemployeeorg/zeocore#121
open_questions:
  - id: zeocore#32#pack-size
    q: "a bundle signature seals every resource, so the whole .app travels in the pack. zeoapp's operator artifact is 29,405,740 bytes with no model files (ZEOAPP-SOW-207) and fits SOW-24 §1 (f)'s 512 MiB, so no change is asked now. Open only for a future bundle that carries models: raise the bundle limit (the operator's rule), or keep models outside the signed bundle and load them as data verified at run time?"
    status: OPEN   # not blocking zeoapp's current release
  - id: zeocore#32#allowlist
    q: "zeoapp's grant. Values declared by zeoapp and recorded in code-signing r5 §8A: product zeoapp, node eng-uk-0006.tail29b7b0.ts.net, repository rodriveracom/zeoapp, outer org.zeroemployee.zeo.operator, nested ac.zeo.zeoapp.console-renderer and ac.zeo.zeoapp.swiftterm-resources. Adding the entry to zeocore's allowlist is a reviewed change made only after the operator signs r5."
    status: OPEN   # values declared; the grant waits on r5's signature
---

# ZEOCORE-SOW-32: bundle-aware internal app signing

The shared release component signs individually listed regular files only. zeoapp is a `.app` bundle with nested code. This is the design for signing a whole bundle, inside-out, under the same admission rule. It is for internal audience only; the Developer ID stays unsigned unattended (SOW-24 §1 (d)).

The bundle to sign, from ZEO-RT's addendum (ZEO-RT-SOW-324 at org 7df34b30):
- zeoapp's `Zeo.app`, version 0.5.0, build 16, from source a9fd99d9;
- 18 files, 29,405,740 bytes; its inventory file's digest (5e0dd3e9…, ZEOAPP-SOW-207) is not the tree digest of §1.2;
- a main executable and a renderer dylib, plus resources;
- bundle identifier `org.zeroemployee.zeo.operator`;
- today signed ad hoc, for development only.

An older zeoapp build script (`app/ZEOPlayground/build-playground.sh`) also shows helpers in `Contents/Helpers/` and dylibs in `Contents/Frameworks/`, alongside large model files in `Contents/Resources/`. The design covers that shape too.

## 1. The manifest: a bundle entry

`release.yaml`'s `signing` section gains `bundles`, beside `executables`:

```yaml
signing:
  release_manifest: 2
  product: zeoapp
  bundles:
    - name: zeoapp
      path: app/build/Zeo.app
      bundle_identifier: org.zeroemployee.zeo.operator   # CFBundleIdentifier, preserved (§1.5)
      identifier: org.zeroemployee.zeo.operator          # the outer bundle's signing identifier equals it
      audience: internal
      platform: darwin
      policy: current
      entitlements: { path: entitlements/zeoapp.plist, sha256: "…" }   # or: none
      unsigned_tree_sha256: "…"        # zeocore release tree-digest (§1.2)
      main_executable: { path: Contents/MacOS/ZEOPlayground, unsigned_sha256: "…" }   # signed with the bundle (§1.6)
      nested:                           # every other Mach-O and nested bundle, by path inside the .app
        - { kind: macho, path: Contents/Frameworks/libZEOConsoleRenderer.dylib, unsigned_sha256: "…", identifier: ac.zeo.zeoapp.console-renderer, entitlements: none }
        - { kind: bundle, path: Contents/Resources/SwiftTerm_SwiftTerm.bundle, unsigned_sha256: "…", main_executable: none, identifier: ac.zeo.zeoapp.swiftterm-resources, entitlements: none }
```

1. **Every nested item is listed** (r4 §8A (j)). Before anything is signed, the step walks the bundle and finds every Mach-O file by its first four bytes: `feedface`/`cefaedfe` and `feedfacf`/`cffaedfe` (thin, 32- and 64-bit), and `cafebabe`/`bebafeca` and `cafebabf`/`bfbafeca` (fat). A `cafebabe` file counts as Mach-O even if it could be a Java class: the strict choice. It also finds every regular file with an executable mode bit (refused unless listed, because a file that isn't Mach-O has no signing path), and every nested `.app`, `.framework`, `.bundle`, `.xpc` or `.appex`. An unlisted one refuses the whole release, and so does a listed one that isn't there. Each listed item carries its path inside the bundle, its `unsigned_sha256` (for a nested bundle, its subtree's canonical digest, §1.2) and its identifier; a mismatch refuses.
2. **The unsigned tree's digest.** `unsigned_tree_sha256` is the sha256 of the canonical tree listing. The build's receipt records it, review sees it, and the step refuses a pack whose tree differs. Byte for byte (rev e, zeocore `src/zeo_core/release/signing/tree.py`):

   - **Lines.** There is one line per entry below the bundle's root; the root itself has no line. Each line is `path` TAB `type` TAB `mode` TAB `value` LF (0x09 separators, 0x0A at the end). Lines are sorted by `path` as UTF-8 bytes and concatenated with nothing between them. The digest is the lowercase hex sha256 of the concatenation.
   - **`path`.** It is relative to the root, POSIX, UTF-8, with no leading `./` and no trailing `/`. It is never escaped. Instead, a path or link target is refused if it contains:
     - a control character (U+0000 to U+001F, or U+007F);
     - a backslash;
     - bytes that aren't valid UTF-8.
   - **`type`.** It is `file` (a regular file), `dir` or `symlink`. The walk never follows a link. Refused:
     - anything else: a fifo, socket, block or character device;
     - a regular file with more than one hard link;
     - any entry, the root included, with the setuid, setgid or sticky bit;
     - any entry with a BSD file flag other than `UF_COMPRESSED` (transparent compression).
   - **`mode`.** It is octal, normalised to what a pack carries:
     - `755` for a directory, or for a file with any execute bit;
     - `644` for any other file;
     - `-` for a link.
   - **`value`.** It is the file's lowercase hex sha256, the link's target exactly as `readlink` returns it, or `-` for a directory.
   - **Not included:** extended attributes, owner, group, times, ACLs, and any permission bits beyond the execute test. Xattrs are neither described nor sealed by this digest (codesign seals the resources it covers). The signing copy carries only each file's bytes and its pack mode (`755` or `644`): no setuid bit, flag or xattr.
   - **Links.** A link is allowed only in two places inside its nearest enclosing `.framework`; the framework may be the root itself, for a nested item's subtree digest:
     - `Versions/Current`, whose target is one name: a version directory beside it;
     - a link directly in the framework, whose target starts `Versions/`.

     Every hop of the resolution is resolved component by component, through any link it passes (at most 40 hops), and must stay inside that framework. An absolute target, a `..` that leaves the framework, a dangling link and a loop are all refused. Links anywhere else are refused.
   - **Where the rules are checked:**
     - on the unsigned original;
     - on the signed copy, after copying and before signing;
     - at every verify and receive.

     A listed nested path or `main_executable.path` with a link in it is refused (`bundle_unsafe`), so `codesign` is never pointed through a link.
3. **Symbolic links** (rev e). Frameworks need them, and only frameworks get them: `Versions/Current`, and the framework's top-level links into `Versions/`, each resolved hop by hop inside the nearest enclosing `.framework` (§1.2). Every other link is refused, inside a bundle or out. The walk and the copy never follow a link. The check runs on the unsigned original, on the signed copy after copying and before signing, and at every verify and receive. A listed path with a link in it is refused, so `codesign --force` never writes through a link outside `work_dir`. A pack response must name `signed/<bundle>` as a real directory resolving inside the destination.
4. **Identifiers.** Each nested identifier is `ac.zeo.<product>.<name>` and must be declared for the product, as executables are (SOW-24 §1 (e)).
5. **A bundle keeps its own bundle identifier** (rev b, at zeoapp's request through ZEO-RT, msg-zeo-rt-rt-app-existing-bundle-id-owner-binding-addendum-20261012). zeoapp's `CFBundleIdentifier` is `org.zeroemployee.zeo.operator`, and it must not change: macOS keys preferences, permissions and keychain access to it. So a bundle entry declares two things:
   - `bundle_identifier`: the `CFBundleIdentifier` in the bundle's `Info.plist`, preserved exactly. The step refuses the release if `Info.plist` names any other.
   - `identifier`: the code-signing identifier, and the bundle's designated-requirement identifier. For an outer bundle it equals `bundle_identifier`, as Apple expects. That makes it the one explicit exception to the `ac.zeo.<product>.<name>` rule, and it applies only to the outer bundle of a bundle entry, declared and reviewed.
   - Nested code keeps `ac.zeo.<product>.<name>`.
   - An outer bundle identifier in the `ac.zeo.` namespace is refused by the manifest, for any product: the §1.5 exception is for a bundle's own `CFBundleIdentifier`, which is never `ac.zeo.*`, and the allowlist holds outer identifiers only as non-`ac.zeo` bundle identifiers, so an `ac.zeo` outer one could never be admitted (rev f, from zeocouncil's LOW 1 on #121).
   - Identifiers match `^[A-Za-z0-9][A-Za-z0-9.-]*$`, at most 255 characters. A non-`ac.zeo` identifier is allowed only as an outer bundle's, and is bound to exactly one product: the allowlist holds it in that product's grant as a bundle identifier, never as a nested one, and an outer identifier in another product's `ac.zeo.` namespace is refused.
   - The certificate pin, which is the actual trust anchor, is unchanged. So is the allowlist: the bundle identifier is admitted only as declared for that product (SOW-24 §1 (e)).
   This is a change to SOW-20's identifier rule, and its record needs the operator's code-signing ruling to carry it. It is not a verify-only legacy policy, and nothing is renamed.

6. **A bundle's main executable belongs to the bundle** (rev d, from ZEOAPP-SOW-207). The file `Info.plist`'s `CFBundleExecutable` names (zeoapp's `Contents/MacOS/ZEOPlayground`) is declared as `main_executable`, with its path and `unsigned_sha256`, and has no identity of its own. The bundle's own `codesign` call signs it, under the bundle's identifier, and it is verified after the bundle is signed. It is never a `nested` item, and listing it there is refused. Signing it first as nested code would be overwritten by the outer signature. The same holds for each nested bundle with code. A bundle with no `CFBundleExecutable` declares `main_executable: none`.
7. **Codeless resource bundles** (rev d). A nested bundle that holds no code, such as zeoapp's `SwiftTerm_SwiftTerm.bundle` (an `Info.plist` and a `default.metallib`), is still listed (r4 §8A (j)) as `kind: bundle` with `main_executable: none` and its own `ac.zeo.<product>.<name>` identifier. It is signed inside-out like any nested bundle, and its own `CFBundleIdentifier` (`swiftterm.SwiftTerm.resources`) is preserved and not checked. Only the outer bundle's `bundle_identifier` is checked against its `Info.plist`.
8. **Filling the manifest.** `zeocore release tree-digest` prints a directory's canonical tree digest (§1.2), the value `unsigned_tree_sha256` and a nested bundle's `unsigned_sha256` take. An inventory file's own digest (zeoapp's `5e0dd3e9…`) is not this digest.

## 2. Signing: inside-out, no `--deep`

The step signs a copy, never the unsigned original, as today:
1. it copies the bundle to `work_dir/signed/`, preserving links and modes;
2. it signs the nested items deepest first: dylibs and executables inside a nested framework, then the framework, then helpers and nested apps, then plugins;
3. it signs the outer bundle last.

Each item is signed with `codesign --force --sign <ZEO Runtime Code Signing leaf> --identifier <id> --requirements "=designated => <requirement>"`. The requirement is SOW-20 §2's grammar: the identifier and the leaf certificate's pin, the "leaf pin" throughout this record. Entitlements come from the manifest. There is no `--deep`, no hardened runtime and no timestamp for internal, matching today's internal executables. Each item gets its own receipt, and the bundle a receipt naming the signed tree's digest. The journal records every item. A lost answer is held, never re-signed blind (SOW-20 §4).

## 3. Verification

`zeocore release verify` and `receive` gain, for a bundle:
0. **Walk again** (rev e). Verify and receive walk the signed copy as §1.1 does and refuse anything unlisted. Every Mach-O file and nested bundle found must be a listed item or a bundle's main executable.
1. **Each signed item, the outer bundle included:** the leaf pin, the exact designated requirement via `codesign --verify --strict -R`, the identifier, and exact entitlements. `none` means no entitlements blob at all, and an empty one is refused. Undeclared entitlements on any item are refused. The outer bundle's identifier must equal `bundle_identifier` and `Info.plist`'s `CFBundleIdentifier`. A main executable is checked under its bundle's identifier and requirement.
2. **The whole bundle:** `codesign --verify --strict` on the outer bundle, plus `--deep` for verification only. Apple documents `--deep` as sound for verifying, unlike for signing. It confirms every nested signature and the sealed resources.
3. **Receipts:** the signed tree's digest equals the bundle receipt's, and every nested receipt's digest equals its file.
4. **`spctl`** (r4 §8A (l)): `spctl --assess --type execute -vv` runs on the outer bundle, and its status and output are recorded in the result. It is information only: it never makes a pass, and for an internal, unnotarised bundle a rejection is expected.
A release counts as signed only when all of it passes.

## 3A. Library validation, an accepted internal risk

Internal signing uses no hardened runtime (SOW-20, §2 of this record), so library validation is off for the bundle and its nested code. A process running as the same macOS user can therefore inject or substitute a dylib at load time (for example through `DYLD_INSERT_LIBRARIES`, or a writable load path). The injected code then runs as the app, with:
- the app's TCC grants (microphone, accessibility, files);
- its keychain items, keyed to its designated requirement;
- its connections, such as the messenger session.

The signature still proves what was released and that the release is unmodified on disk. It doesn't stop a same-user process acting through the running app. For internal releases, the control is the user boundary: only the operator's own processes, or a dedicated service user, run as that user. Enabling hardened runtime (`--options runtime`) would turn library validation on, so only code signed by the same team could load. That is a separate decision, because it changes what the internal audience may load; it is not made here.

## 4. Admission: the same contract, two questions

The rule is unchanged: a reviewed `release.yaml`, read by matormini at `repo@commit` and reachable from the default branch; the allowlist's repository; declared identifiers; internal audience; the journal; and a locked keychain held (SOW-24 §1). Two things need the Architect:
- **q1, size (`zeocore#32#pack-size`):** a bundle's signature seals its resources, so the pack carries the whole `.app`.
  - Today's `Zeo.app` is 18 files, so it likely fits the 512 MiB pack limit (§1 (f)).
  - A bundle that ships model files, like the older playground build, would not. Raising the limit is a change to the operator's rule. The alternative is to keep models outside the signed bundle and load them as data verified by digest at run time.
  - zeocore measures the real bundle's size when its pack is built, and refuses it above the limit, as today.
- **q2, the grant (`zeocore#32#allowlist`):** zeoapp's build node, repository and identifiers, nested ones included, for the allowlist in zeocore's source.

The 16-item limit counts each nested item plus the bundle; `main_executable` doesn't count. zeoapp has three today: the bundle, the renderer and the SwiftTerm resource bundle. Its bundle is 29,405,740 bytes (about 28 MiB, from ZEOAPP-SOW-207), well under 512 MiB, and has no model files. So zeoapp's release needs no change to (f), and q1 stays open only for a future bundle that carries models.

## 5. Dates

- **Design note:** this record, 2026-10-12, sent to zeocouncil.
- **The PR:** opens by 2026-10-13 18:00 UTC, built and verified behind fixtures, with a fake toolchain and real bundle trees in tests. It covers the manifest v2 model, the tree digest, contained links in packs, the inside-out step and the bundle verify. It goes after zeocore's current queue only if the Architect says so; zeoapp's priority suggests first.
- **Live qualification:** once the code-signing ruling is signed and the keychain decision is made (SOW-19 §4), on a real zeoapp build. The service doesn't run against the key before then.

## 6. Status

2026-10-13, rev f, in place while unmerged: records the follow-up to #121, zeocore branch zeocore/bundle-signing-followup-20261013 at 80e61f0c (pushed to the fork; its PR opens after #121 merges). It adds one outer-identifier rule (§1.5), the tests the council asked for (framework top-level links, a two-link pack chain), closes a bundle's open journal intents when reconcile finds an unsafe signed copy, and makes `Versions/Current` name a real directory, as §1.2 already says. §6's 2026-10-12 rev d line no longer says "agreed". The code at #121's head (eebc0541) is unchanged.

2026-10-12, rev e, in place while unmerged, answering zeocouncil's REQUEST_CHANGES on rev d and its six LOWs on #121's code:
- M1: the eight magics are named, and verify walks the bundle again (§1.1, §3.0).
- M2: links are allowed only in frameworks, resolved hop by hop, never followed, and checked at every stage (§1.3).
- M3: the outer bundle is verified like any item, with exact entitlements (§3.1).
- The tree listing is byte-exact (§1.2), and the identifier rule and its single-product binding are stated (§1.5).
- Library validation is an accepted risk (§3A), and stale fields are fixed.

The code is zeocore#121 at eebc0541.

2026-10-12, rev d, in place while unmerged: from zeoapp's complete inventory (ZEOAPP-SOW-207), a bundle's `main_executable` is declared and signed with the bundle (§1.6); codeless resource bundles are listed and signed (§1.7); `zeocore release tree-digest` fills the manifest (§1.8); zeoapp's count (3 against 16) and size (29,405,740 bytes) fit (f). The allowlist tuple zeoapp declared, and zeocore recorded in r5 §8A (no grant exists yet): product zeoapp, node eng-uk-0006.tail29b7b0.ts.net, repository rodriveracom/zeoapp, identifiers org.zeroemployee.zeo.operator (outer), ac.zeo.zeoapp.console-renderer and ac.zeo.zeoapp.swiftterm-resources.

2026-10-12, rev c, in place while unmerged: aligned with RULING-DRAFT-code-signing-r4 §8A. Each nested item carries its `unsigned_sha256` (§8A (j)); an unlisted file with an executable bit is refused as well as an unlisted Mach-O; verification records `spctl` as information (§8A (l)). Nothing else changes.

2026-10-12, rev b, in place while unmerged: §1.5 keeps a bundle's own `CFBundleIdentifier` (`org.zeroemployee.zeo.operator`) as its outer signing identifier, as an explicit, reviewed exception to the `ac.zeo.<product>.<name>` rule. The bundle facts come from ZEO-RT-SOW-324. q1 now notes that today's 18-file `Zeo.app` likely fits the pack limit.

2026-10-12, rev a: design proposed. No code yet.
