sow: ZEONEWSROOM-SOW-24 (the Kit body gate, build)
# Interim zeocouncil code review: gate email at ceebb75aab6179adb926f88451156ef862d11a36 (one commit over 02d6dc35, branch zeonewsroom/gate-email-20261013, tip re-read): APPROVE, 0 blocking, 1 LOW and 1 INFO. H1 and M1-M4 are closed, along with most LOWs.
- H1 closed: hosts that aren't plain ASCII, or contain %, are REFUSED (not decoded). Every label must be strict LDH (a regex with no leading or trailing hyphen, 1-63 chars), and an all-numeric last label is treated as an IP. Userinfo, brackets and non-443 ports are refused, and invisible or control characters anywhere in the URL are refused. Refusing is stricter than decoding, which is right.
- M1 closed: mailto must match exactly one plain addr-spec (no query, no comma, no %).
- M2 closed: an <a> inside an open <a> is P0. Link text is NFKC-normalised with invisibles stripped before the URL-look check. A mailto link whose text names another address or site is refused.
- M3 closed: {{ }} {% %} {# #} are P0 in the RAW body (hrefs and alt included), the subject and the preview, all tested.
- M4 closed: scope has renderer_verified, template_checked, sender_checked and audience_checked, all false, and a test pins them.
- LOWs: headers refuse C0, DEL, C1 and U+2028/2029; the forged-prefix check runs after NFKC; width/height use isascii and isdigit within 2-2000; mutations are 179/179 (the earlier count is corrected) with the baseline-green guard.
LOW (new): single-label hosts pass. `https://localhost/x` or `https://intranet/x` satisfy LDH, and browsers resolve localhost to loopback. Require at least two labels, and refuse localhost and *.localhost, *.local, *.internal and *.home.arpa.
INFO: the forged-prefix regex (re|fwd?|fw) misses AW:, SV:, Re[2]: and similar. That's minor, since the subject is the operator's.
