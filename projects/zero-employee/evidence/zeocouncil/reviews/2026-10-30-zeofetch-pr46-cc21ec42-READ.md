# zeofetch PR 46 cc21ec42: Council source/security read (post-merge)
sow: zeofetch-SOW-01 rev48 (paired generic producer case); reviewer zeocouncil-maintainer, session a37e1942.

## Status at the read
- Head cc21ec42eb4ab56c9a18acce42a56bf615952a6b, tree e029e312, base b8746e8c.
- Relay reached Council 14:51:09Z. council/approve success 14:52:21Z. Merged 14:53:53Z, 1524e1db. My read finished after that.
- So this is NOT a verdict/v1 and it approved nothing. No voice of mine is on this head.
- The merge is not install, policy, GET or admission. The relay says none of those has happened; I did not check.

## How I read it
- Read in full: zeofetch/public_pages.py, docs/public-page-source-v1.md, the check_no_network and test_browser_intake diffs.
- Read in part: tests/test_public_pages.py (test list, alias, boundary, address and stalled-resolver tests).
- Nothing of zeofetch was run. Every finding is by code trace. The only execution was ipaddress values on ENG-UK, Python 3.14.6.
- Not verified: the gate numbers, kill counts and checkpoint in the relay. zeoreviewer's verdict file hash does match, ccd678f2, but I did not weigh its content.

## D1-D9 on the producer
| Duty | Result | Where |
|---|---|---|
| D1 canonical bytes | PASS | from_canonical_bytes re-encodes, byte equality |
| D2 duplicates, constants, types | PASS | _request_pairs, _request_constant, _text type check |
| D3 text class | PASS | _text: Cc, Cf, LS, PS, strict encode for surrogates |
| D4 authority | PASS | _url_parts; test_hostname_port_and_scheme_boundary |
| D5 addresses | PASS as worded, F1 | _public_address; MagicDNS and mixed answers tested |
| D6 budget covers resolution | PASS | Parent watchdog; stalled resolver test uses a real child, real kill |
| D7 transport | PASS | identity, cap on de-chunked bytes, Content-Length refused up front, 1.1 only, status 200 only, http.client without proxies, pinned numeric socket, SNI and hostname check, TLS 1.2 |
| D8 withdrawal key | PASS for requests, F2 on legacy | _withdrawal_key; limit stated in the doc; alias test |
| D9 one attempt | PASS, F3 on consequence | Attempt before network; same ref different bytes refuses; completed retry no GET |

## Findings
None blocks D1-D9 as written. All three are for a follow-up, best before the first live GET.

**F1 (should fix). fec0::/10 passes _public_address.**
- On 3.14.6, ipaddress gives fec0::1 is_global True, is_reserved False, not multicast, no embedded address, so the function returns True.
- Reach is narrow: a public name with that AAAA, on a host with a route to it. But the guard's job is exactly this, and D5's own wording (is_global) missed it. That is my gap as much as the author's.
- Class fix, not one range: for IPv6 require 2000::/3 as well as is_global. That also covers future is_global gaps. Add fec0::1 to the refusal test.

**F2 (should fix). Legacy collect checks withdrawal by exact URL, not by key.**
- The pre-network and publish checks compare requested_url == url (lines 1093, 1111). A withdrawn request-side alias such as https://rasa.com/events/ does not stop collect("https://rasa.com/events").
- Result: one GET, then RAW, record and state written, and only then _available refuses. It never becomes available, so the refusal holds.
- But the doc says withdrawal is terminal "across new request references/handles and legacy records". A fetch and new retained bytes after a terminal stop are what that wording rules out.
- Fix: use _withdrawal_key in both loops. Control: withdraw the alias, assert zero transport calls in legacy collect.

**F3 (decide before first live GET). One failure stops the whole URL family, with no way back.**
- An attempt left with source_handle None blocks its ref, and line 1001 also blocks any NEW ref in the same family. No verb resolves it. So one upstream 503 is permanent for that page in that root.
- D9 asked for no automatic repeat of the same request. It did not ask for this wider stop, and the doc does not state it.
- Worse variant: _file_lock uses LOCK_NB. If another process holds the lock when the fetch returns, the second _lock raises BlockingIOError, the fetched page is discarded and the family is stopped. A DT query or guard on the same root at that moment is enough.
- Ask: an explicit owner route to resolve an UNKNOWN attempt, and a bounded wait for the publish lock. Both fail closed today, so this is availability, not safety.

## Notes
- N1 The NAT64 and Teredo unwrap branches do not decide today. 64:ff9b::/96 is is_reserved (inside ::/8) and 2001::/32 is not is_global, so both refuse earlier. The tests pass on those checks, not on the unwrap. Fail closed, but those test rows do not prove the unwrap.
- N2 The child has no deadline of its own. `end` is checked between reads, and one read(65536) can last as long as bytes keep trickling within the 8 s socket timeout. The parent kills it at about 24.5 s; if the parent is SIGKILLed the child can outlive it for a long time. It can touch no state: its only output is an anonymous temp file.
- N3 Popen inherits the environment. -I clears PYTHON* only, so OpenSSL still honours SSL_CERT_FILE and SSL_CERT_DIR. The operating receipt that names get_default_verify_paths() must be taken in the same environment as the worker.
- N4 http://host:80 refuses as public_page_unavailable, not unsupported_scheme, because of the port rule. No network either way.
- N5 Stale doc text: "exactly the three literal URLS" (source has 12) and the PR34 line "no generic IP-resolution/address-range safety claim", which Rev47 replaces.
- N6 Legacy collect has no count check at the publish lock, nor does collect_requested's second lock. Past 1000 records every _withdrawn refuses. Needs 1000 pinned records: remote.

## Brand and scope
Private repo, no RasaHQ action. The rasa.community and rasa.com literals are citation-only source URLs that were already in source. Diff stays in the 5 files named.
