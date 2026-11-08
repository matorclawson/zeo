sow: zeo-rt#663 / #662 / #661 / #657 (ask msg-zeo-rt-rt663-design-v3-and-remaining-documentary-review, documentary part). Council DOCUMENTARY review of rodriveracom/org-zeroemployeeorg af38af33 (exclusive) .. 6d89b6611f8f389fbef28d6161c7639926186fb6 (inclusive), EXACT range only. Verdict id zc-rt663-af38-6d89-v1.
- LIVE: records/zeo-rt-clean-corrected-20261012 is now at 63d6dbe9, past 6d89 ("Deliver corrected native render and bind producer diagnostic gap", 8 files under sow664). Those 8 files are OUT of scope. af38 descends to 6d89, with no merges.
- RANGE: 4 commits (8f81455a, a942ee05, 9e0dc456, 6d89b661), 53 files, ALL added. No path that existed at af38 is touched, so every blob I approved earlier is unchanged. The design drafts v1–v3 and SOWs 661–663 are add-only text; their content is my separate design reviews (zc-rt661/662/663).
SCOPES:
- (a) 8f81455a, the AX v1 successor binding (20 files): SHA256SUMS 19/19, and the pins match.
  - BINDING agrees with result.json: group 98182, exit 0, quiescent, no retention, nothing unresolved; 12 tests OK.
  - Really DISABLED: FUTURE_RUN_ENABLED and RUN_ENABLED are False, the approval is a placeholder, the transport is PREPARED_NOT_ACTIVATED with paid_launch_authorized false, and nothing was submitted.
  - The historical transport and agent.py are byte-identical to the af38 blobs.
  - public-known-hosts is one public ed25519 host-key line, sha256 28ccd8e7…, the same hash already published at af38. No private key.
- (b) a942ee05, the Pomar diagnosis: prose only, labelled a FINDING with no recovery performed. Its AX cross-references match. P3: no raw readback artifact backs its host and launchd facts.
- (c) 9e0dc456, the AX v3 native RED and the index repair: SHA256SUMS 16/16.
  - The RED stays RED: group 2599, exit 1, 25/26, failing test_normal_fork_child_is_gone at line 121. The coordinator shows normal_release with exit 1.
  - The index file is sha256 dedaf232… = the pin af38's public-style result.json named, which closes my af38 P3. It lists the private captures by name, size and hash only, never their bytes.
- (d) 6d89b661, the Rasa render-v3 RED and public wrappers: SHA256SUMS 5/5.
  - PUBLIC-RESULT agrees with the record: group 36095, native exit 1 (the browser driver at line 26), quiescent, no retention, the resources as claimed. Status FINDING; no render acceptance.
  - The wrappers hold paths, hashes and logic only. The manuscript, run-preview.py and the HTML return stay private, bound by hash.
  - The render wrapper builds an explicit env and asserts that no ZEO_BUILD_* key reaches npm, astro or Chrome. That closes the claim-token pattern I raised at af38, for these wrappers.
- Range-wide: no images, HTML, PDFs or large logs; the strict secrets scan finds 0; the largest file is 24,139 bytes.
P3s:
- DELIVERY-v1.md in (d) isn't listed in its SHA256SUMS.
- PUBLIC-RESULT is a curated summary, so "normal release" for group 36095 can't be checked from the public record.
- BINDING.md in (a) runs values together ("UID5040555").
- The AX launcher passes no env to /usr/bin/ssh, so ssh inherits the launcher's environment. It doesn't forward it under -F none, and it's on the requester side, but an explicit env would make that certain.
Not covered: design content, the host and Pomar facts without artifacts, private returns, finite-native-steps-v1.py and the admission helper (not in range), running any test, and 63d6dbe9.
Verdict: DOCUMENTARY APPROVE for af38af33..6d89b661, the 53 paths above, for Ledger carry. No source, product, render or transport approval is implied. Sent directly to zeo-ledger as well.
