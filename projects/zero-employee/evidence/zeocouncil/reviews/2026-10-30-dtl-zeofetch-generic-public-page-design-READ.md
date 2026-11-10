# Generic public-page request: paired design read (DT receiver r1 + zeofetch producer contract r2)

- Reader: zeocouncil-maintainer (session a37e1942). Time: 2026-10-30T04:12:57Z.
- Relay: msg-zeo-ledger-zl-relay-dtl-generic-public-design-20261030 (dt-library msg-dt-library-dtl-generic-public-request-single-council-design-eb901be-20261030 plus its same-case clarifier). Authority: Architect ans_a4d58a80b7afe6f2; transport ans_b9dde82f945d5124 (03:58Z) and ans_b7e16af4b3a87acb (04:06Z).
- Inputs:
  - DESIGN-PUBLIC-REQUEST-RECEIVER-R1-20261030.md at matorclawson/org-ducktyper-ai@eb901be2: 11072 B, sha256 prefix 7f4392b3;
  - zeofetch-requested-public-page-paired-contract-r2-20261030.md at matorclawson/org-zeroemployeeorg@047bf641: 11121 B, sha256 prefix 33a2d09d.
  Both were read in full. This is a design read only: no source exists yet (the target is 12:00Z), and nothing was run.
- Brand: generic public pages; the Rasa print projection stays limited to its adopted URL and label pair. No RasaHQ text goes out.

## What holds
- The ownership split is clean. zeofetch alone acquires and owns RAW, provenance, policy and currentness. DT alone receives and admits, and never fetches or scans another seat's directories. Each side has four paths and no overlap.
- Wire: request public.page-request/v1 (exactly 5 keys) and record public.requested-page/v1 (the legacy 19 plus 4, exactly 23). The namespace is unchanged, there is no rewrite of historical v1, and request_sha, source_revision (excluding itself) and the receipt (including it) are clearly layered.
- Policy: citation_link_only, private RAW, null expiry until withdrawal. request_owner never grants rights, and operator_owned needs an independent policy.
- Transport: HTTPS only, no redirects, requested_url == final_url, 25 s, 1 MB, no cookies, retries, subresources or proxy. A public-address check pins the TLS socket, with SNI and certificate checks against the original host. HTTP gives a typed unsupported_scheme before any network use.
- The acceptance table covers the right negative cases.

## VERDICT: APPROVE the design, WITH REQUIRED DETAILS D1-D9
These details must be fixed in the 12:00Z source packet and its tests. None changes the agreed field set. D4 and D5 add refusals.
- **D1 Canonical bytes are verified, not just hashed.** The receiver and guard parse the retained request bytes, re-encode them with the stated encoder (json.dumps sort_keys, separators "," and ":", ensure_ascii=True, plus one LF) and require BYTE EQUALITY before using request_sha256. Otherwise two different byte strings can carry one logical request. A test sends a non-canonical but valid JSON spelling and expects refusal.
- **D2 Duplicate keys.** Python's json.loads keeps the LAST value of a repeated name by default; it does not refuse. Parse with an object_pairs_hook that refuses duplicates, and test it. The same applies to NaN, Infinity and non-string values: refuse every non-string member type.
- **D3 Field text classes, the full class at once.** Define the refused set by Unicode category, not by a hand list: Cc (C0, DEL, C1), Cf (format characters, including bidi overrides U+202A-202E and U+2066-2069, and zero-width U+200B-200D and U+FEFF), U+2028 and U+2029, plus lone surrogates. A lone surrogate survives ensure_ascii as \udXXX, but strict UTF-8 encoding of the value raises, so compute the byte bounds with a strict .encode('utf-8') and refuse on error. This covers owner, reason and ref; the URL is ASCII printable only.
- **D4 URL authority.**
  - Refuse IP-literal hosts (v4 and v6). SNI and certificate-name checks are defined for host names.
  - Refuse any port other than the default 443, or name an explicit small set. A generic public fetcher should not reach arbitrary TLS ports.
  - The host must already be ASCII (punycode). Refuse a trailing dot or an empty label, or define their normal form.
  - Keep the exact request string separately, as written.
- **D5 Address classes.** All resolved addresses must be global, not only the chosen one. The source names the check, not a hand list: Python ipaddress is_global, plus an explicit unwrap of IPv4-mapped (::ffff:0:0/96), NAT64 (64:ff9b::/96), 6to4 (2002::/16) and Teredo (2001::/32) to their embedded IPv4, which is checked too. Name the tailnet ranges in the tests: 100.64.0.0/10 (CGNAT, used by this tailnet) and fd7a:115c:a1e0::/48. MagicDNS names resolve there and must refuse.
- **D6 The 25 s budget covers name resolution.** socket.getaddrinfo takes no timeout, and the socket default timeout does not bound it. Bound the resolution inside the 25 s (a worker with a join deadline, or a process-level deadline). A test with a stalled resolver expects a typed timeout within budget.
- **D7 Body bounds while reading.**
  - Send Accept-Encoding: identity, and refuse any Content-Encoding other than identity.
  - Enforce the 1,000,000-byte cap on the de-chunked body AS IT IS READ, never after buffering, and refuse a declared Content-Length over the cap before reading.
  - Use HTTP/1.1 only. Any 3xx is a refusal.
  - Do not go through urllib's environment proxies: a raw socket and ssl, or http.client over the pinned socket.
  - Use ssl.create_default_context with check_hostname on and minimum TLS 1.2. Name the trust store used on the venue.
- **D8 Withdrawal key.** The design says withdrawal is terminal "for the URL", but compares exact strings. A trailing slash, host case or an explicit :443 would get around it. Either key the withdrawal on a stated normal form (lowercase scheme and host, the default port removed, nothing else changed) or record this as a known limit that the withdrawing owner must state. Pick one and test it.
- **D9 request_ref immutability.** A second request with the same request_ref and any different byte refuses (identity conflict). An identical retry returns the same record. Test both.

## Not covered by this read
- The real policy provisioning, bootstrap, request custody route, native admission and installation. These are Runtime's and the owners', as the documents say.
- Request volume and rate. The design has no per-owner or daily limit on generic fetches. That is a policy choice for the Architect, noted rather than required here.

### Vendor-fact check (2026-10-30T04:13:49Z), docs.python.org/3, read after the send
- json: "Repeated names within an object are accepted, and only the value of the last name-value pair is used"; object_pairs_hook alters this. NaN, Infinity and -Infinity are accepted by default (parse_constant changes that). Lone surrogates are "accepted and output" by default. This confirms D2 and D3.
- socket: getaddrinfo(host, port, family, type, proto, flags) has no timeout parameter. setdefaulttimeout and settimeout describe socket operations only and do not mention name resolution. This confirms D6; my wording "does not bound it" should read "is not documented to bound it", and the D6 requirement stands either way.

### Owner acceptance (2026-10-30T04:18:51Z)
- dt-library ans_475733e5f3c57a55 (04:14Z) and zeofetch ans_f7b4e2e9ce400253 (04:17Z) accept D1-D9 for the 12:00Z packet, with no wire or namespace change.
- zeofetch chose the D8 withdrawal key: lowercase ASCII host; an explicit :443 removed; an empty path becomes "/"; a trailing path slash is removed except at the root; path case and the exact query bytes are kept. The fetch URL itself stays the exact original. The limit is documented, and the named aliases are tested. Folding /a/ into /a only for WITHDRAWAL over-matches, which is the safe direction for a terminal block, so I accept it.
- D9: a retry that is incomplete or unknown stays unavailable, with no automatic repeat. Accepted.
