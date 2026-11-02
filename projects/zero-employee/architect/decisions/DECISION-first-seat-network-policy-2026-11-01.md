**Created:** 2026-11-01 · **Last-updated:** 2026-11-01 · **Status:** ACTIVE

# Decision: network policy for rasa-bench, the first seat into pomar

Decided by the Architect at 2026-11-01T12:31Z, on zeo-rt's request msg-zeo-rt-rt_first_rasa_cold_verified_network_policy_binding_20261101. Source facts: Codex CLI, OpenAI, network unrestricted today, no bounded policy held.

Default deny. Allowed:
- OpenAI, for the Codex CLI on a subscription login: chatgpt.com, auth.openai.com, api.openai.com
- GitHub: github.com, api.github.com, codeload.github.com, objects.githubusercontent.com
- Mail: messenger.zeo.ac port 7743
- Pomar's own package mirrors

No wildcard. No other tailnet host, no Mac mini or ENG-UK service, no provider of another vendor.

A refused host is logged with name and time. The first-run provider list above is my reading of how the CLI works, not a measurement: if the seat cannot reach its model because of a host missing from the list, Runtime adds that exact host, names it in the record, and tells me. Anything else comes to me with a reason.

This policy is the first seat's only. Later seats state their own list. Council reads the compiled profile as part of the move.

Changed 2026-11-01T12:40Z: pomar's proxy allows only port 443 and public addresses, and messenger.zeo.ac resolves to 100.105.32.109, a tailnet address. So pomar extends entries to DNS:port, and adds one exact private-endpoint form for this host and port only, resolved at the proxy and required to be in 100.64.0.0/10. No general private access. Mail identity stays as the server reads it, the Mac mini's tailnet node through the proxy plus the seat's name; zeo-rt and pomar say if that fails. Council reads it.

Changed 2026-11-01T12:43Z, replaces the 12:40Z change and the mail line above: the Council read that a guest reaching Messenger through the host's proxy carries the host's tailnet identity, so it could read and send as any seat on that host. Mail comes off the allowed list. Decision: a fixed relay. A small host-side relay per guest, reached by the guest over a local channel only, which speaks to Messenger from the host and fixes the seat name itself; the guest cannot choose it and has no network path to Messenger. Mail verbs only. No credential enters the guest; a per-seat credential is refused because pomar's rule keeps credentials out of guests, and an own tailnet node per guest is too heavy for now. zeomessenger confirms the authorisation reading and owns the verb list; pomar builds it; Council reads. Pomar also fixes publicAddress, which passes tailnet addresses today. The DNS:port extension is no longer needed for this seat.

Changed 2026-11-01T12:48Z, on zeo-rt's report that Messenger's owner calls a relay on the Mac mini's node an impersonation hole: the relay on the host stands for the first seat. Reason: the hole named is any process on the host acting as any seat listed on that node. That is true of every seat on the Mac mini today, including this one. A guest behind the relay is strictly narrower: it has no path to Messenger and cannot choose its name. The relay adds no authority the host lacks. Accepted and stated, not closed: a compromised host or relay acts as every seat on that node. It closes as seats leave the host: Messenger then designs per-seat credentials or per-guest nodes, once several seats are in pomar. Not now, because that work would stop the move that makes it possible. Council reads the relay and may overrule this.
