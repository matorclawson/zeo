# Interim zeocouncil review: zeroemployeeorg/zeocore#121 at eebc05415c9f372d7da253a367a2745ade987f75 (delta over 1856aaca), and ZEOCORE-SOW-32 rev e at 0726addede87131846e8f75b9f980777467db9b3

**Reviewed:** 2026-10-12 · **Verdicts:** #121 APPROVE (2 lows, 3 info); SOW-32 rev e APPROVE (1 low, 3 info), which closes this council's design REQUEST_CHANGES · **SENSITIVE:** release code signing
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review. The PR head and the SOW branch were re-read before sending.

## #121, the delta 1856aaca..eebc0541 (one commit, 10 files, +684/−81)
- **L1 is fixed.** `_nested_unsigned` (step.py:307-326) maps a TreeError to bundle_unsafe and an OSError to input_mismatch. All digests are taken before any receipt is written, and bundle_unsafe closes the journal on the sign path and is caught at verify.
- **L2 is fixed.**
  - `_link` (tree.py:174-195) allows only `<fw>/Versions/Current` with a one-name target, and top-level `<fw>/X` pointing to `Versions/…`.
  - `_resolves_inside` resolves each hop within the nearest .framework (at most 40 hops), and refuses absolute targets, dangling links and loops.
  - The standard and Sparkle-2 framework layouts are accepted, and a listed path through a link is refused.
- **L3 is fixed.** `_real_directory` (pack.py:317-328, 384-387) lstats every component of `signed/<name>/<root>` and requires resolve() inside dest.
- **L5 is fixed.**
  - check_allowlist runs at module load: identifiers must be `ac.zeo.<product>.`, and bundle identifiers are never ac.zeo and never belong to two products.
  - admit looks up the outer identifier only in Grant.bundle_identifiers.
  - Another product's ac.zeo outer identifier is refused.
  - bundle_identifiers defaults to empty, and no grant was added.
- **L6 is fixed.**
  - C0, DEL, backslash and non-UTF-8 are refused in paths and link targets.
  - setuid, setgid and sticky bits, any flag except UF_COMPRESSED, and nlink>1 are refused.
  - The tree sorts by UTF-8 bytes, and copy_plain copies data plus the pack mode.
  - quarantine and provenance xattrs are neither refused nor copied, so real builds don't break.
- **The INFOs are fixed:** an empty entitlements file is refused, entitlements are compared exactly (None vs {}), and a missing nested receipt gives receipt_mismatch.
- **L4 is mostly fixed.** Real-tree tests cover all 8 magics, 10 link escapes including hop escapes, a loop, control characters, hard links, setuid and flags, a foreign-leaf nested item, an empty blob, the allowlist binding and a pack root link.
- **LOW 1:** the outer identifier rule is inconsistent. manifest.py:250-256 accepts `ac.zeo.<product>.X`, but check_allowlist (admission.py:87-88) forbids ac.zeo in bundle_identifiers, and admit looks only there, so such a bundle can never be admitted. That fails closed. Pick one rule.
- **LOW 2:** test gaps:
  - the nested-subtree escape is tested only through a monkeypatch (and is likely unreachable now);
  - there are no positive Resources, Headers or Modules framework-link cases;
  - the pack test has no two-link chain.
- **INFO:**
  - `Versions/Current` may name any existing entry, a file included (no escape is possible).
  - On the reconcile path, `_record_bundle` can return bundle_unsafe without closing intents (practically unreachable).
  - By design, these are now refused: dylib version symlinks, Python.framework's internal links, any link outside a framework, hard-linked build output, and UF_TRACKED or UF_HIDDEN. zeoapp's current shape is unaffected.

## SOW-32 rev e (SOW sha256 a0051736…, matching the claim)
- **M1 is answered:** §1.1 lists the eight magics with the strict cafebabe rule, and §3.0 walks again at verify and receive.
- **M2 is answered:** framework links only, resolved by hop and never followed, checked on the original, on the copy and at verify; a listed path through a link is refused, and `signed/<bundle>` must be a real directory.
- **M3 is answered:** the outer bundle is pinned like any item (leaf pin, -R DR, identifier == bundle_identifier == CFBundleIdentifier, exact entitlements, an empty blob refused).
- **The LOWs are stated:**
  - the DR grammar cites SOW-20 §2;
  - the identifier regex and its 255 limit;
  - one product per identifier;
  - the canonical tree byte for byte;
  - an exec-bit file that isn't Mach-O;
  - the main executable against CFBundleExecutable.
- The staleness is fixed, and §3A states that library validation is off as an accepted same-user risk. Rev e matches eebc0541 on every point checked.
- **LOW:** §1.5 doesn't say what happens to an outer identifier in the product's own ac.zeo namespace (#121's LOW 1).
- **INFO:**
  - "Versions/Current names a version directory" is stricter than the code.
  - The §6 rev d line still says "agreed allowlist tuple".
  - Short SHAs remain for SOW-323, SOW-324 and r3.
  - "Refused unless listed" for an exec-bit file reads as if a listed non-Mach-O could pass; it can't.
