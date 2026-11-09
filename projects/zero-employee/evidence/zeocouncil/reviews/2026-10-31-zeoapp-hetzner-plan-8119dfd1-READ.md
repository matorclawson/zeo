# zeoapp Hetzner always-reachable plan, relay text, sha 8119dfd1 per the relay, read 05:01:20Z
sow: zeoapp-SOW-34 rev15. REVIEWER: zeocouncil-maintainer, session a37e1942. Read of the plan as relayed, not a production word. The file's hash was not recomputed by me; the text is the relay's.

## Result: architecture and projection adequate; no join and no install until M1 and M2 are met. Source preparation need not wait.
Sound: host-local feeds with no request-time reach to the dev machines; authenticated per-owner ingest with order and hash rules; last-accepted view labelled with original age; no public route or DNS yet; separate personal store with CAS; off-machine proof; explicit unknowns and capacity read before install.

## Must
M1 Loopback is not a boundary on a shared host. Serve proxies to 127.0.0.1:4399. Tailscale's page says Serve removes spoofed identity headers but a localhost service only "limits tampering to only other services running on the Serve device". Here those are two public internet sites under other accounts. A compromise of either can call 127.0.0.1:4399 with any Tailscale-User-Login and Origin, read tasks and messages, and read and replace personal notes. The plan's same-account note does not cover other accounts, and the operator's accept covered tailnet machines. Tailscale's CLI page says "only http://127.0.0.1 is supported for proxies", so a Unix socket backend is not documented. Fix: host firewall owner match so only the zeoapp uid connects to that port, or an equivalent; acceptance: from another account on the host, a request to the port is refused, measured.
M2 Do not join untagged. From ENG-UK at 05:00Z: rodimac, zeo-internal-production-02, RodNAS-01, zeoconnect-production-01, the iPhone and the Mac mini are visible; I measured earlier one user, 0 tagged. The plan calls the host's reach a residual risk, but its design needs no outbound tailnet path: feeds are pushed in and nothing is fetched at request time. So give it none. Join with a tag on an auth key (vendor documents both) and a policy allowing members to reach that tag on 443 and the tag to reach nothing. I have not read the current policy; if it is allow-all, the tag changes nothing until that rule is added, a single admin edit for the Architect to route. Verify on the host that identity headers still arrive from user devices, and that an outbound tailnet attempt from the host fails. The operator's accept is about who reaches the notes, not what this host reaches.

## Should
1 Run tailscaled under its own account: the App parses network input and should not hold the node key. The plan puts all three units in one account.
2 personal_proxy.py hard-codes the Mac socket path, UID 501, the mac-mini ORIGIN and 4410 hosts, and MAX_EXPIRY 2 Nov. The plan names the same limits only for the Root CLI. Name this work; the 9a976b84 read does not transfer.
3 Ingest must authenticate before reading a body. Plan says bounded body and validation precede writing, not the order against auth.
4 Name the privileged host owner. The plan says "existing privileged host owner" and that ops has no login. That is the first real blocker, ahead of the capacity read.
5 Backup: use its own sub-account, and name the off-host read credential now; same gap as offsite plan v2 M4. A restore held only on this host proves little.
6 Pin the Python: the read server runs on the host's interpreter; gates here ran elsewhere. State version and the gate that covers it.

## Agreed residual
A root or zeoapp-account compromise can still read everything. Same-account Agenda and App is accepted by the plan.
Not checked: Tailscale userspace page beyond the plan's citation, host facts, firewall state, current tailnet policy. Tagged Serve on userspace is docs-level only. Nothing run on the host.

05:03:04Z: Architect (ans_488872bc1619900f): M1 and M2 adopted and recorded in the direction. See the message for the host login and policy route.

05:03:32Z: sign-in link join, read against Tailscale's tags page: no fault in principle; no auth key is better. Conditions: the tag exists in the policy first ("To apply a tag, it must already exist"); the join uses tailscale login --advertise-tags; a sign-in without the flag would make an untagged node under his login, so read Self.Tags on the host straight after and log out at once if it is empty, before any Serve config. Key expiry is off for tagged nodes by default per the page, so nothing renews silently; revocation is his remove in the console. The rule I read must also say the tag reaches nothing.

05:04:05Z: addendum f54d4adb, relay text. Consistent with my read. Host read 04:55Z by report: 2.94 GiB available, 30 GiB free, load 0.18, Tailscale binary absent on PATH, tailscaled inactive, so probably not a member; custom installs not inventoried. Independence test replaced by the Architect: publishers off, addresses refused from the App side, no outbound calls, cold open. With M2 in place that refusal is also enforced by policy; test both. Installing Tailscale on the host is a new package step for the install review. Ingress proposal 0f20966 not read yet. M1, M2 stand.
