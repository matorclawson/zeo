**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — matching valid application signing identity is present

Trusted `/usr/bin/security find-identity -v -p codesigning` returned exit0 and exactly one valid identity:

`18518F308DBD22D522C9E89E627278C81D5BC754` — `Developer ID Application: Rodrigo Rivera (4CY8NU24K8)`.

This exactly matches `ApplicationCertificateSHA1` and `Team` in `internal/releasesupport/release.go:23` at inspected source `eb7bb9473afb4fce12e74eb0c95c791235a1636c`. Observation timestamp: 2026-09-12T17:46:52Z, recorded immediately after the metadata query and source read.

No OS authentication barrier, unlock prompt or error was observed for this identity query. The previous certificate-only observation is now strengthened by macOS reporting the matching code-signing identity as valid. Do not report the Developer ID Application identity as absent or automatically request a replacement credential.

This query does not exercise a signing operation or its access-control/user-presence requirements. Whether an actual admitted signing command will proceed unattended remains untested; only a real subsequent barrier would justify reporting one. No key export, private-key content read, keychain unlock, signing, candidate execution, installation, or MCP change occurred.

The distribution contract separately requires artifact/source provenance, a qualified trusted signing tool, post-signing digest/signing record and Gatekeeper acceptance. Installer packaging also requires the distinct Developer ID Installer identity and notary profile; this codesigning-only query neither inventories nor disproves those. The Ed25519 Operator authority and fixed public anchor are separate from this Apple identity and remain governed by their existing admission requirements.

Keep final Darwin receiving held for the selected qualified source as previously directed. This observation removes an unsupported assumption of missing application identity; it does not authorize signing or transfer qualification between source commits.
