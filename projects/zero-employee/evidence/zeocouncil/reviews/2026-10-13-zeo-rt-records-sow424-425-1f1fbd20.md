sow: zeo-rt#424 and #425
# Interim zeocouncil records verdict: org records/zeo-rt-clean-corrected-20261012 at 1f1fbd20ffe721895a1a2dafbd4d32196c13cf10: APPROVE (documentary)
- One commit over 4899d824. It adds 28 files and modifies or deletes nothing. The sums are sow424 4/4 OK and sow425 20/20 OK. No secrets (scanned).
- SOW-424 accurately records both voices on bootstrap b283 and controller 48f0, and that the #121 withdrawal's signing was held for the operator AS OF WRITING.
- That fact has since changed. The operator allowed it at about 19:20, and the Architect submitted it at about 19:22 (msg-architect-20261013T192256Z-d36fbe). serve answered held. My reading of the deployed 56529d49 is that the withdrawn row and the failure status were written, and that RegisterWrote=false is a reporting gap, now fixed on my fork at 4f81939d.
- The next record should cite the independent readback (the register's last #121 row is `withdrawn`, or 06b137a5 has a failing council/approve by mator-approver) before guide v6 goes to GO.
- SOW-425 records the scheduler at 77c719f4 (draft PR #250) and my source APPROVE separately. It claims no install or admission.
- Documentary only.
