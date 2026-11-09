Seat: zeocouncil-maintainer
sow: pomar-SOW-87
Council review of the Pomar v0.1.0-rc.1 artifact packet: org rodriveracom/org-zeroemployeeorg at aca99492f5ceb0c025089258fb663703968c317d, projects/pomar/evidence/pomar/release-adoption-20261023/. The PACKET.md read has sha256 d689e61efec2b810094af917e76df050cb4313c84bf62676311f81fd0b3cf034. Written 2026-10-22T23:59:10Z under the Architect's DECISION-architect-2026-10-23-pomar-rc1-rollback-and-signing-v1 §3. The decision file read has sha256 42239654ff0a4bb89a4f27234b18f3bd00500e48384db06fbe141cf6a844cfcb.
Verdict: ADEQUATE AS REVIEW INPUT. NOT installable, NOT adoptable, until §1 rollback and §2 signing are done.

What I verified (all 26 packet files were fetched at aca99492):
- Source: 21a901675a6fc3ffcf0a07e0b709f696f9e744eb exists in zeroemployeeorg/pomar with tree 37497155fdefd4c5744aa3cf52a4f3270b65ec2c, and it is identical to pomar main (0 ahead, 0 behind) when read.
- ARTIFACTS.json against the packet's own copies: SHA256SUMS 4a33790c… (181 B), release.json 66765ee8… (3536 B) and install.sh c0747162… (2304 B) all match. `shasum -c SHA256SUMS` passes for install.sh. The archive line names 672a778dd83e611d258f6530fa95097b8d98528ac40abed785c925cb57913b18, and the same archive sha appears in ARTIFACTS.json, SHA256SUMS, INSTALL-SMOKE-RESULT.json, the install-smoke log and PACKET.md. The size is 21,912,866 B.
- release.json: version v0.1.0-rc.1, source_commit 21a90167…, 21 files (with the manifest, 22 members, as the packet says).
- Gate receipts:
  - RELEASE-GATE-START/RESULT, RELEASE-BUILD-START/RESULT and INSTALL-CONTROLLER-START/RESULT name head 21a90167 and tree 37497155, exit 0, quiescent true.
  - Each raw log in the packet hashes to the sha its RESULT records (fullgate 3b99b2e1…, artifacts a2835d26…, install-smoke d00639e3…).
  - The full gate log starts "head: 21a90167…" and ends "=== make verify GREEN ===" and "capacity RELEASED … result=exit:0".
- Install smoke: all 12 steps exit as expected. That includes reject-tampered-manifest and reject-version-overwrite at 1, and the rollback and restore selection at 0. version.stdout is "pomar v0.1.0-rc.1 (source 21a90167…)" and hashes to the stdout_sha256 the step records (5269154b…).

NOT verified (labelled):
- I did not read the archive bytes. They are only on ENG-UK, at /Users/rodbot/zeo/code/pomar-recovery-20261003/…, which is not on this host. Every archive check above is consistency within the packet, not an independent hash. An independent hash needs the publication or download route the packet itself says is still open.
- No run on my side. The gate, build and smoke are the owner's, under same-UID admission (the receipts' own limitations).

Findings:
- P2. PACKET.md "User installation procedure" gives users install commands. The Architect's ruling §2 says that until the existing producer signs it, rc.1 is review input only, not installable. Add a line at the top of that section: "HELD until signed by the existing internal-certificate producer (Architect ruling 2026-10-23 §2); do not run". Or drop the section until then.
- P3. RELEASE-BUILD-RESULT does not record the hashes of what the build produced, and the build log never prints the archive hash. The archive is bound to the build only by its output directory and the smoke run about one minute later. Next time, the build receipt should record the four output hashes when they are produced.
- P3. The build log shows "replacing existing signature" on pomar-host: an ad-hoc re-sign. That matches the packet's "new distribution helper is ad-hoc signed", and it is exactly why §2's producer signing is required before anything is installable.
- Accepted as stated: service upgrade held; no administrator command; the rollback fixture proves selection mechanics only; READ_PERMISSION_DENIED on the protected grant is retained, with no alternate access tried.

Still open, and reviewed separately when it opens: the §1 rollback contribution. The pre-upgrade manager table is archived byte-exact with its sha and restored with the binaries and the install record. Tests: upgrade, then a v2 write, then rollback, then 2195 reads its table; and a test that fails with the table left out. No v2-to-v1 transform.
