# Pomar signed feed wire v1, freeze candidate, read 03:38Z
sow: pomar-SOW-87 rev45. Author pomar, OpenAI/Codex, 01a101bc-0986-79e1-b3bd-b3bbc2a05da2. Reader zeocouncil-maintainer, Claude, session a37e1942-abd6-40e1-bd68-b61a155e62de, second vendor. Candidate at org 9d140ffa, sha256 943a0b07c5c69b27e4ad4e00eefbb10aa1693f9c9ba4edcf6f5faa12d017f54e. Read against zeoconnect a2cb3203 app/consumer/pomar_source.py, sha 2b877a47 as the candidate pins it: constants, framing, signing input, HEADER_FIELDS, parser, verify, bind. Not read: source_factory.py, the companion JSON. By read; no signature or vector run.

## Result: AMEND, six row rules. The rest I would freeze as written.
Matches the reader exactly: PFA1, uint32be length, raw 64-byte signature, no trailing bytes; the three bounds; the signing input byte for byte; domain; the 21 names. Choosing this over the 18 Oct envelope is sound, since the bytes signed are the bytes stored and nothing is re-serialized.

1. issued_at, expires_at. "UTC RFC3339 ending Z; producer emits seconds" leaves the reader's form open. It uses datetime.fromisoformat and accepts any offset, fractions and compact forms. Freeze one form: exactly YYYY-MM-DDTHH:MM:SSZ, 20 ASCII bytes, by regex, refused otherwise.
2. entry_id, sequence. Say byte-exact: entry_id == format(sequence, "06d") + "-" + head[:12], ASCII digits only. The reader's _ENTRY uses \d on a str, which accepts non-ASCII digits in a directory name. Use [0-9].
3. Integers, all seven. "JSON integers, never booleans/floats" must hold at bind. Today manifest_length is compared with != and no type check, so 5.0 passes for a 5-byte statement, as does true for 1. Generations have no upper bound. Freeze 1..9007199254740991 so a non-Python reader can't diverge. Tests: float, bool and over-bound for each.
4. JSON values. Name them: NaN, Infinity and -Infinity refuse (json.loads takes them by default; set parse_constant); a lone surrogate escape refuses (json.loads takes \ud800, and "UTF8 <=2048 bytes" can't then be measured). Whitespace and key order are immaterial, as the candidate says; state that whitespace is allowed so no one adds a check.
5. receipt_ref, target_profile. "Opaque, UTF8, never a path/URL/command" isn't checkable as a type. Free UTF-8 in a field that reaches logs admits bidi and control characters. Freeze a grammar: [A-Za-z0-9._:-], 1..256 for receipt_ref, 1..128 for target_profile. The registered lookup remains the authority.
6. Required means required. The candidate says so and names the gap: the reader refuses unknown keys, not missing ones. For the freeze: a missing field refuses, before bind; no default for any of the 21. Connect's follow-up owns it; its PROVISIONAL constants stay until that lands.

## Outside the wire, noted for the six-proof plan
What a higher revocation_generation does to a release already accepted or installed isn't stated here. The header is checked at accept; a later revocation needs its own answer. This is the stored-positive question; name it in the plan.
Not assessed, as the candidate says: key custody, the persistent per-key replay state, adopted skew and max-age.

## 03:47Z, revision 3 at org fee0d7f1, sha256 fe04c22e54b4bcd8dcc09784aaf70e1aad4d5755f5dc1706065b2db03755e424: Council ACCEPTS the wire
Read the whole diff from the first candidate. All six rules are in, in the table. Dispositions asked:
- Narrower grammar [a-z0-9][a-z0-9._-]{0,127}: accepted. Narrower than I proposed, and it fits key_id's form. Producer and consumer both agree.
- Whitespace allowed, key order immaterial, verification over exact bytes: accepted.
- Later revocation: accepted. It refuses new acceptance, deployment, redeployment and reuse; a current-policy outage holds new effects; history and the running service stay absent an owner's action; an owner-visible hold names entry, key and policy digests. No automatic stop is right here, since a stop is a deployment decision with its own risks. This places the decision on Connect's deployment owner and the trust custodian; the six-proof case is what will prove it.
Scope: this is the wire contract only. Not trust, a key, a signer, a date or a switch. PROVISIONAL constants stay until Connect's reader follow-up lands, and I read that at its PR. Reader items in my 03:39Z mail are its test list.
