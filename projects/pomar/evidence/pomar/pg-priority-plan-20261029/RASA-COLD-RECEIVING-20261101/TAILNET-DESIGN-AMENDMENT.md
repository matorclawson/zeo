# Tailnet policy amendment and classifier observation

sow: pomar-SOW-87 rev45. Own-read Architect ans_97444bdab459042b agrees DNS:port and requires explicit tailnet endpoints, every resolved address in100.64/10, other private ranges denied, real mail identity test. CC ans_16d279b148672051 confirms no overlapping writer.

Proposed explicit allowedHosts form `tailnet://messenger.zeo.ac:7743`: exact DNS, mandatory canonical decimal port, no wildcard/IP/path/userinfo; ordinary bareDNS remains443, DNS:port public-only. Exact canonical hostport identifies one policy; duplicate/conflicting public/tailnet entries refused. Resolve at proxy and reject entire answer set unless every address satisfies declared policy; dial same approvedport. Keep postdial revocation, tunnel/connection/time bounds. Request matching never accepts policy syntax as a destination; CONNECT supplies only canonicalhost:port.

Measured actual Go net.IP classification in private local probe:100.105.32.109 and100.64.0.1 are IsGlobalUnicast=true, IsPrivate=false, IsLoopback=false. Therefore current publicAddress DOES NOT deny CGN by its existing IsPrivate check. Ordinary path needs explicit100.64/10 refusal; tailnet path needs explicitprefix inclusion. This is code-classifier evidence only: no actual DNS resolution, Messenger connect or target identity test performed. Existing RFC1918/loopback/linklocal/mixedanswer refusal stays.

Council amendeddesign request msg-pomar-pomar-egress-tailnet-amended-design9744-20261101; Architect/Runtime measuredfinding supplied. Source edits not begun pending required design feedback per CONTRIBUTING2; isolated branch prepared. No runtime/network/credential/actor mutation.

Acceptance tests add allCGN private-mode allow, publicmodeCGNdeny, private-modepublic/RFC1918/loopback/mixedanswerdeny, exactport/host match and revocation. Actual mailbox acceptance separately requires observed Mini tailnetnode plus intendedseat; a successful tunnel or localfake test cannot establish server caller identity. Root/Connect owns that receiving proof within existing singlewriter cutover.
