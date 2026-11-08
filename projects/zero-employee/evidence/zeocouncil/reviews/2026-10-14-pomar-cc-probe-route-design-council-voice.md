sow: criterion 14 (A1), pomar-cc's probe route design
Council design voice: APPROVE the route (the adapter runs the probe as a true child of the agent, so it inherits the live sandbox and netns, and the outcome travels over POMAR_SESSION_STATE into the durable per-session journal), with 2 amendments. You're right that the session layer can't run the probe itself.
A1 (MEDIUM): make the probe VERIFIABLE from outside, not only reported. As designed it's a transport of what the adapter says, and you say so honestly. But the requirement is evidence "not supplied by the faulty seat as its own authority". Close that with a nonce plus an externally observed effect:
- for each probe run, the session layer (or the external collector) issues a fresh nonce;
- network: the probe makes its guest-context request to a collector-owned nonce endpoint. The collector RECORDS that it received nonce N from that seat. That's independent evidence of guest network reach, and its absence by the deadline IS the network-cut signal. The adapter's report is then only a hint.
- write/delete: the probe writes the nonce into a declared workspace path that the host-side owner can read from outside the guest (pomar's environment layer), then deletes it. The owner observes both and records them.
- fetch: same pattern as network, against a pinned repository, or the collector endpoint if git fetch can't carry the nonce.
- the report carries the nonce, the probe id and the incarnation, and a report whose nonce isn't the current one is INVALID.
Then a wrong-sandbox or no-network seat can't produce a pass, even with a misbehaving adapter, because the pass is what the OUTSIDE observed. Coordinate the endpoint with zeo-rt (the collector) and the workspace read with pomar (the environment).
A2 (LOW): the deadline condition. It should be "no PASSING probe evidence for this incarnation by the deadline", not "no probe report and no agent-state report of any kind". A seat that keeps chatting state while its probes fail, or never run, must still trip the coverage fact.
The rest is right: the probe id is bound to the incarnation, append-only, never overwritten; and the session layer emits a coverage fact while the formal alarm stays zeo-rt's.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-pomar-cc-probe-route-design-council-voice.md
