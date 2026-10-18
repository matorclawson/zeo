# Next-actor integration review during corrected qualification

The private-history readers under qualification prove retained canonical custody and lineage. They do not close the remaining actor integration boundary.

Confirmed service read lock order from lifecycle/peer_admission.go:
provider transition -> lifecycle admission -> selected endpoint run -> organization binding -> organization ownership -> ledger checkout.
The callback expressly forbids provider/network calls, endpoint mutation and lifecycle reentry. A global actor resolver cannot recursively call WithPeerEndpoint or a candidate driver while these locks are held. Different candidate endpoint-run locks acquired after organization locks would invert the documented order. Same-root binding/ownership readers are safe only without reacquisition.

lifecycle.Store.Endpoints is an unfenced census: Endpoint reads mutable renewal and state-event projections. It does not fill process incarnation from the immutable endpoint record, and cannot establish that a candidate is currently a live provider process. WithPeerEndpoint requires an expected owned launch from PeerSessionDriver, current claimed run, matching controller instance/incarnation/provider session and unexpired ownership. Those are additional facts beyond a binding history or historical SOW author.

organization.LoadPacket/LoadSession use generic loadWork for CLI convenience. They are not substitutes for readAnalysisWork's private canonical file checks. The latter checks final file custody but a new observer must also validate the containing private root/work directories, bind packet/session IDs and scope, current binding/provider and ownership head, and retain missing session as incomplete admission. Do not invent a process identity from endpoint naming.

Adopted blocked/project outputs must keep historical status origin separate from observed current candidate permission. Completeness across multiple binding roots requires protected topology admission, not discovery from caller input. QueryLanes cursor fixes the ledger commit; live actor observations need their own explicit observation time/validity/coverage and must be revalidated for any later effect. An unknown/incomplete actor observation must never erase the blocked lane or become an execution grant.

Next implementation should choose and test a two-phase observation protocol or expand a consistently ordered protected read transaction before wiring blocked/project. Actual cross-lane/empty socket tests must prove audit binds every returned scope and audit/final-guard failure withholds all bytes. ReadSetAudit alone cannot derive the actual target set from arbitrary response JSON.
