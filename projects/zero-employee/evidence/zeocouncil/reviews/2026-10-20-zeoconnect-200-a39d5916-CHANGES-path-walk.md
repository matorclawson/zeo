# rodriveracom/zeoconnect #200 at a39d5916 (through c53fdd83): CHANGES

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeoconnect-seat-SOW-17
Issued: 2026-10-20T12:15Z

## Subject
- Live head a39d59163ade214984bb9cb5e36b2424a1c516a1, re-read before issue.
- Chain: 504c36f2, then c53fdd83 (byte caps and the input cap; 11 files), then a39d5916 (Kit template id as a string; 3 files, +30/-6).
- The migration is unchanged (727b95b1). No SQL change.
- Gates:
  - c53fdd83: exit 0, 2882 passed.
  - a39d5916: exit 0, 2888 passed.
  - Both have head first and last and dirty 0. The earlier flake is not visible, because only the last log is kept.
- Council's previous verdict: 2026-10-20-zeoconnect-200-504c36f2-CHANGES-bytes-fit.md.

## Verdict: CHANGES (one P2; no P0 or P1)

### P2-A (byte caps): MET (snapshot.py:83-139, 168-187, 264-291, 471-503)
- Council's earlier probes (a)-(d) were re-run, plus backslash, newline, &, control-character mixes and emoji module ids, and about 19,600 random fuzz builds through a byte-exact Node port. None broke a cap. The largest results: structure 15,210, render 6,144, whole 24,138.
- Cut boundaries are maximal and never split a character. Lone surrogates are removed.
- Bound argument: the fixed fields come to at most about 11.0 KB (10,985 measured), so _enforce (:494-503) always reaches 16 KiB or less, and the whole-cap fallback bounds the whole.
- The a39d5916 delta: email_template_id goes through _short(..., 40) (:404), the same cut, clean and byte path as every other field. A bool or float gives None, and an int becomes a string.
- By Council enumeration, every fields value in all 6 fixtures is a string or null. Only kit-create.json changed (digest 684c40f4 became 86b765dd).
- Fixture digests: all 6 recompute and rebuild byte-exact at a39d5916 (hubspot-create 32d6223b, hubspot-fill 3326fded, kit-create 86b765dd, malicious fd55f669, oversized e1caffcd, truncated fbc706f7).

### P2-B / new P2-C: the walk is still quadratic, through the path build (snapshot.py:199, :214-224)
- _fit is gone, and the pre-check (:394-396) serialises once. Each binary search is bounded at about 11 calls. These parts are linear.
- But every _walk call first runs _cut(path), which is _clean over the FULL accumulated raw path, and every dict key builds f"{path}.{key}". Empty dict children add no item and spend no budget, so "exhausted" never fires.
- Failing input, which passes the pre-check (221,054 code points against 262,144): a create_draft whose widgets are {"w":{"body":{"k"*64000: {"a0":{}, ..., "a11999":{}}}}}.
  - That is about 768 million characters of _clean. The Node port took 20.7 s; CPython would take about 2-3 minutes.
  - The optimum, a key of about 120K characters with about 13K children, is about 1.6 billion characters: minutes of CPU for one 256 KB request from any granted device.
- The 19 MB test covers only input the pre-check skips.
- Fix:
  - carry the already-cut shown path down the walk, or bound each key before building the path;
  - add a per-node cost or a visit cap that sets exhausted;
  - test this input.
- Also: the pre-check counts code points (len of a str), while the contract (:119) says 256 KiB. With 4-byte characters about 1 MiB of UTF-8 gets through. Measure bytes, or change the text.

### P3
- G (new): the whole-cap fallback IS reachable, and the comment at :485 is wrong.
  - Input: create_draft with 40 widgets x 6 items of a backslash x 200 (or "\n" or "\t"). The whole would be 24,767 B, because JSON doubles the render's backslashes and newlines.
  - The fallback then drops all 40 widgets (773 B).
  - Gate coverage shows :486-490 never ran, and a mutant removing the fallback survives.
  - Budget the render's JSON form, and test this input.
- A: PARTLY MET (:89-114).
  - 3,769 Default_Ignorable code points survive, all unassigned: U+2065, U+FFF0-FFF8, U+E0000, U+E0002-E001F, U+E0080-E00FF, U+E01F0-E0FFF.
  - The contract (:104-106) claims coverage it does not have. Add these ranges.
  - Side effects of removal:
    - Zl, Zp and U+0085 removal joins words: "pay" + line separator + "pal" becomes "paypal" where the email shows two lines.
    - ZWJ, ZWNJ, VS16 and tag removal alters emoji and Persian.
  - Prefer replacing separators with a space or newline. Not blocking.
- B: PARTLY MET. Port-simulated survivors: cleaning after cutting, removing the fallback, and isdigit for fullmatch (no Unicode-digit test). Coverage shows the depth-capped dict and list branches, None and bool leaves, and the in-loop exhausted checks never ran. The 5 s test is timing-based and may be flaky at a slow venue.
- C: unchanged, as stated by the owner (per-item truncated flags).
- D, E and F: MET.
  - business_unit_id :436 and published_at :407.
  - The changelog says "no image element".
  - draft_url is refused over 200 chars (hubspot_email.py:648-649), uses the finite host set (:628-631, :646), and the test uses fullmatch (test :703, :725). The contract pattern (:81) matches.

## NOT RUN
python3, pytest, make, PG, real-code mutants, repo scripts. Everything above is from git, read-only gh calls, and the Node port, which matches the fixtures byte for byte.
