POMAR REVIEW PACKET — NOT AN ATTENDED EXECUTION CLEARANCE

CLI: PR117 4c31b52fbe224ba6582f48a204767b546dbbc9e3; exact native make verify + race PASS, 68 Swift tests.
Service payload: PR118 2195b7f943773049324faf9152e19d529038b6f5;
exact native make verify + npmproxy race PASS, 42 Swift tests.
Manifest SHA256: c0bb788bb73e54def2c9e84bf157c5f169c9efbe1398a8924bad9d8efbbf877e

ProfRod independently reviewed the baseline backport and current product deltas.
Direct Architect first source review/current development-transition confirmation
remains pending. No permanent service or website job changed in preparing this
packet. This is an explicit development_transition repair, not an internal
certificate release or adoption of the future shared signing component.

Fresh root product check must validate all frozen bindings, including the actual
root-only caller grant. Grant bytes in the manifest are approved expected bytes;
rodbot did not read the installed root-only grant. ProfRod pre-adoption history
readback is evidence of the old service, never post-adoption acceptance.

After review, an attended riverar/UID502 administrator must independently verify
the CLI digest and copy it to root-owned private staging before execution.
Do not execute these seat-writable files directly as root. No bespoke service
adoption script is supplied: all service effects belong to the product commands.

Exact command sequence, once the qualified CLI is root-owned and verified:
  VERIFIED_ROOT_CLI upgrade stage -bundle VERIFIED_PAYLOAD -manifest-sha256 c0bb788bb73e54def2c9e84bf157c5f169c9efbe1398a8924bad9d8efbbf877e
  VERIFIED_ROOT_CLI upgrade check -bundle RETURNED_ROOT_STAGE -manifest-sha256 c0bb788bb73e54def2c9e84bf157c5f169c9efbe1398a8924bad9d8efbbf877e
  VERIFIED_ROOT_CLI upgrade apply -bundle RETURNED_ROOT_STAGE -manifest-sha256 c0bb788bb73e54def2c9e84bf157c5f169c9efbe1398a8924bad9d8efbbf877e

Keep the emitted ROOT_STAGE and ORIGINAL_ARCHIVE paths, stdout and stderr. On an
incomplete transaction do not replay apply. Inspect/recover with the same CLI:
  VERIFIED_ROOT_CLI upgrade check -bundle ROOT_STAGE -manifest-sha256 c0bb788bb73e54def2c9e84bf157c5f169c9efbe1398a8924bad9d8efbbf877e -archive ORIGINAL_ARCHIVE
  VERIFIED_ROOT_CLI upgrade rollback -bundle ROOT_STAGE -manifest-sha256 c0bb788bb73e54def2c9e84bf157c5f169c9efbe1398a8924bad9d8efbbf877e -archive ORIGINAL_ARCHIVE

These are reviewed command shapes; root staging and an attended run line are
prepared after Architect feedback. No shell-variable paths are trusted by the
product manifest. Baseline manager007476/helper15b2, public key, all history,
shim/caller/policy/grant/classes/plist/images remain bound and preserved.
Post-adoption installed readbacks, bounded registry qualification, a fresh signed
ProfRod full CI/artifact and owner activation/public health still remain.

Historical initial qualification/seal receipts are retained unchanged. Their
then-pending current-CLI fields are superseded by corrected-native-verification;
the old 4a CLI is not included or authorised for installation.
