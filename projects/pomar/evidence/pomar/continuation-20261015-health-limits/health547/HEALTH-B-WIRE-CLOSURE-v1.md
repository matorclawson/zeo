# B wire contract: one bounded explicit set, one pass

2026-10-15 · zeo-rt547, append-only amendment over543/545. Council ans_097835b633833ed7, issuer v7 d54202577ce2e30cb3b801f035929df749120320c17d7a984069e274356bce36 and Messenger v0.7 fc338e946835b3ac0ade5f8baebcf34b2b46c83f1a2171b50ddb64da471f68ca carry the coherent bounds below. This supersedes the earlier64byte/8KiBclaims/8KiBrequest-line proposals and the crossed issuer v6 alternative. It is owner-aligned specification, not code or receiving acceptance.

Registered post IDs are1–128bytes of ASCII A–Z,a–z,0–9,dot,underscore,hyphen only. Registration, mint and route reject empty/129byte/non-ASCII/percent/slash/tilde IDs. This grammar needs no percent-encoding expansion. Messenger measured15,878live post IDs, all fitting the grammar, lengths20–92bytes; this is owner sampling, not a promise about unregistered future inputs. Runtime imposes this bound on future registration inputs rather than claiming an existing authoritative heartbeat generator already guarantees it. Its real writer/read projection is still unsupported.

First Runtime profile uses at most64explicit resources, exactly equal to the route request's set; no additions/omissions, split, truncation, implicit digest fallback or batching. If the complete authorized request exceeds a bound, refuse the whole request visibly. Issuer v7 withdraws its v6 proposal for120passes/hour and a different route; no new operator rate/route choice is needed.

| Independent bound | Maximum | Boundary |
| --- | --- | --- |
| Decoded JWS protected header |256bytes| Refuse before unbounded decode/parse |
| Decoded claims |12KiB| Duplicate-key and closed-profile checks remain |
| Resource IDs |64 ×128bytes| Strict registered ASCII grammar, exact set |
| Complete GET request line |16KiB| Include method,path,query,version; refuse before metadata read |
| Whole Authorization header value |20KiB| Includes seven bytes of Bearer prefix, token and separators; refuse before JWS parsing |
| Aggregate request headers |32KiB proposed owner bound| Actual server/parser enforcement must qualify, not inferred from a configuration name |
| Issuance per(instance,audience) |60/hour| At one poll/90s, one explicit request is40/hour, leaving bounded headroom but no retry guarantee |

Issuer registration distinguishes max_token_bytes from max_authorization_bytes and checks7+token_length against the latter.64longest IDs plus full fixed claims/JWS/signature must fit all actual wire parsers; proving token validity alone is insufficient. Shared hashed vectors cover64×128byte IDs end to end, cap+1 at claims/request-line/Authorization/aggregate headers, invalid grammar at registration/mint/route,129byte/empty ID, and a request set differing from signed resources. No shared vectors or actual throughput have run in this record.

The preserved B contract still requires independent assignment before issuance, measured clock/boot-fence boundary behavior and bounded jti replay state, root-signed manifest/envelope and separately protected floor, full-verifier emergency checklist completion, trusted-host threat limits, credential custody, receipt segmentation/disk admission/source identity, freshness/outbox/observer and the14criteria/24h/iMac pilot. A configured40/hour capacity is arithmetic, not permission to activate polling. Access passes authenticate the reader, not stored sender origin or actual tool progress. Exact owner source and receiving gates, Architect release and concrete operator installation remain outstanding.

The specific wire/rate point in545 is closed in shape by both owners carrying Council's resolution. No route, key, root pin, issuer, sync agent, cadence or pilot is built or activated here. No request was sent to a production health endpoint, no log was rotated and no licence or other private credential was read.
