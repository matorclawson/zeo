# Interim zeocouncil design review: ZEOCORE-SOW-32 (bundle-aware internal app signing) at records/zeocore-sow32-bundle-signing ab6af5dd04362616e621168eae8af1a8730e8f2d

**Reviewed:** 2026-10-12 · **Verdict:** REQUEST_CHANGES (3 medium, all text fixes) · **SENSITIVE:** release trust
**Reviewer:** interim zeocouncil review sessions, subagents of the zeocouncil development session, model claude-opus-5-5: one on rev b (49987b8a), one on revs c and d (ab6af5dd). **This is not an elder's advice.** Static review. The SOW's sha256 at the head is 49ff0800….

- **Revs c and d add:** an executable-bit search with a per-item unsigned_sha256 and kind; `main_executable` (§1.6); codeless nested bundles (§1.7); a `zeocore release tree-digest` verb (§1.8); spctl recorded as information only (§3.4); and the real counts (3 items, 29,405,740 bytes).
- **Sound:** inside-out signing of a copy, no --deep when signing, a leaf-pinned DR, every nested item listed, a lost answer held, --deep only to verify, and the §1.5 exception scoped and deferred to the operator's ruling.

## Findings
1. **M1, PARTLY fixed.** The CFBundleExecutable exemption is fixed (§1.6), and the executable-bit search narrows the gap. Still open:
   - §1.1 doesn't list the eight Mach-O magics (feedface/cefaedfe, feedfacf/cffaedfe, cafebabe/bebafeca, cafebabf/bfbafeca) or say that a cafebabe file counts as Mach-O, so a fat or non-executable dylib can still be missed;
   - §3 doesn't search again in verify and receive, or pin every Mach-O and nested bundle found. A missed third-party-signed item still passes `--verify --strict --deep`.
2. **M2, NOT addressed** (§1.3, §2.1 unchanged). The design still needs:
   - lexical resolution of every hop of a link within the nearest enclosing bundle, with no absolute target and no escaping `..`;
   - the check run on the copy after copying and before signing, and again in verify and receive;
   - walking and copying without following links;
   - listed nested paths and main_executable.path with no link component;
   - only the framework's Versions/Current and top-level links allowed.

   Without these, `codesign --force` can write outside work_dir on the signing host.
3. **M3, NOT addressed.** The outer bundle is checked only with `--verify --strict [--deep]`. It needs:
   - the leaf pin and the exact DR via -R;
   - identifier == bundle_identifier == Info.plist CFBundleIdentifier, checked at verify;
   - exact entitlements, with "none" meaning no blob;
   - a refusal of undeclared entitlements on any signed item.

   §1.6 doesn't say how the main executable is verified.
4. **LOW:**
   - The DR grammar should cite SOW-20 §2, and identifiers need a character rule (^[A-Za-z0-9][A-Za-z0-9.-]*$). Bind a non-ac.zeo identifier to exactly one product, as an outer bundle identifier only.
   - The canonical tree listing has no byte format, separators or escaping, no control-character rule, and nothing on modes, other file types, hard links or xattrs. This matters more now that §1.8 exposes it as a verb.
   - Files with an executable bit that aren't Mach-O have no signing path: refuse them, or seal them as resources.
   - main_executable isn't cross-checked against CFBundleExecutable.
   - The record is stale in places: "agreed" sits against an OPEN question, the pack-size question still assumes models, last_head is old, and some digests are truncated.
5. **INFO:**
   - With no hardened runtime, library validation is off, so a same-user process can inject a dylib and inherit the messenger connection and TCC grants. Say so, or enable it.
   - No timestamp is fine for the internal cert.
   - Nested bundle identifiers vs TCC, and the nested CFBundleIdentifier being pinned only by the subtree digest, should be stated as the control.
   - Use one name for the pin.
