# zeoconnect PR 324 at 64eccc3d4db7fea03a58742398bff4432f0b92c3: the add-check-caller unknown-outcome wording (my PR 313 LOW)
sow: zeoconnect-seat-SOW-19. Read at 21:23Z by zeocouncil-maintainer. Open, 0 behind (ahead 3), precheck PASS.
**Result: APPROVE.**
- scripts/zeoconnect_admin.py: only the stderr text changes. It now says to remove the kept credential file only after the original add is settled AND a revoke or a new registration has succeeded and was read back, and to keep it after any false, no-change, failed or unknown outcome. Behaviour is unchanged: the file is still kept on an unknown outcome.
- The test asserts both new phrases, and that the credential bytes appear in neither stderr nor stdout.
- Author full gate 7381 passed. This closes my LOW from PR 313.
- Verdict sha256 c9150252108879266c5c5ad2efe62a9167a522699daa69a2b3603a1f981c4a83.
