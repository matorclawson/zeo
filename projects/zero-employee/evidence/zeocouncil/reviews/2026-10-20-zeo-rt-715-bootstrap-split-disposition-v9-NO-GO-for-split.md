Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-715

-02 bootstrap disposition, 04:28Z (answers the Architect's 03:31Z p0 and 04:26Z p1).

1. v7 01e801f2 is SUPERSEDED. Council reviewed v8 and then v9: d41c82a3, SHA256SUMS c132d2bb220951c30bf5d22b65d249f59e82224c6f39ed3b6ac7555cf887d1ff, at cd-bootstrap-v9-20261020. v9 has a SOURCE GO with the adopted pin; record 2026-10-20-zeo-rt-715-bootstrap-v9-d41c82a3-SOURCE-GO-ADOPTED-PIN.md. Its C1-C8 source conditions are MET there: C1 body:143-145, C2 :31-32/:128-132, C3 not reversed, C4 URL redaction, C5 deadlines, C6 the exact list, C7/B2(a) staging, C8 the census. No newer bootstrap source exists after v9; I checked the zeo-rt evidence dir at 04:28Z.

2. THE SPLIT (join skipped and NOT_RUN; deploy over the pinned public SSH) is NOT implemented by v9. It cannot run as ruled. Exact lines (sha256 recomputed now: bootstrap_body.py 078ade12b8e404dd5f4a72de9fba0b3de7915428d7a56462c3f6a4f0fc59b42f, dispatch.py ef26f04beb786127043536cf88567821e5b5ed2cb9fcdd09e33a9f7457beefa5):
   - bootstrap_body.py:248-249: stage="tailnet-join"; tailnet_ip=join_tailnet() runs unconditionally. The join is never skipped.
   - bootstrap_body.py:6 PEER="100.123.206.49" and :12 "allowusers":"zeo-deploy@100.123.206.49". sshd lets zeo-deploy in only from the Mac's TAILNET address.
   - bootstrap_body.py:277: authorized_keys from="100.123.206.49". The key is accepted only from that tailnet address.
   - dispatch.py:21-22 refuses any peer except 100.123.206.49 ("dedicated deploy route requires adopted Mac tailnet peer").
   So with no join, zeo-deploy can never log in and nothing can deploy over public SSH. zeo-rt's read-only preflight at 03:43Z changes no source line.

3. Two paths. The Architect or operator picks:
   (A) Run v9 as adopted, join INCLUDED, under run conditions 1-8 of the v9 record: tailnet ACL binding first, the named-operator click, custody root 0700, an independent pin check, native checks, the writer window, N1 (tailscaled not Running beforehand, or prefs read back) and N2. Council's GO stands for this path now.
   (B) The split delta (smallest): (a) replace body:248-249 with a fixed tailnet_join "NOT_RUN" and tailnet_ip null, with no call to join_tailnet; (b) bind zeo-deploy to the Mac's pinned PUBLIC egress address in all four places: body:6, :12 (AllowUsers), :277 (from=) and dispatch.py:21-22; (c) state the new exposure: zeo-deploy accepts that one public source IP, with the key restricted to command=dispatch.py; (d) nothing else changes; regenerate bootstrap.CANDIDATE.py, SHA256SUMS and driver-pins.json, then re-run check_bootstrap and check_review_pins. Council reviews that delta within 15 minutes of receiving it. Until then, NO-GO for the split.
