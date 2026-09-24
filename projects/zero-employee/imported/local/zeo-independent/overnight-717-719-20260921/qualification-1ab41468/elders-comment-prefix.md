#717/#719 checkpoint: verified completed-ruling provenance and automatic ownership finalization.

Implementation PR: https://github.com/rodriveracom/zero-employee/pull/138
Prepared head 1ab414681bdd256405fa13f5b35789d8f7e762e5, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b.

The completion sweep discovers retained delivery intents after answered questions leave the pending projection. It requires the exact command, accepted completed provider receipt, one injection and unchanged claimed process incarnation under lifecycle admission/run locks. Historical source authorization and local answer provenance are checked independently; dispatch still requires an OPEN question. The answer witness verifies the private v2 intent, exact destination session, both committed ruling/closure records, retained receipt and introducing commit. A readable clone without private provenance cannot manufacture this evidence.

Finalization retains the complete proof and stable timestamp before releasing the original epoch-1 claim. Exact replay accepts only its own retained epoch-2 release. Foreign releases, later ownership, missing private claim bytes, contradictory completion records and changed proof refuse. Journal parent aliases are also refused. No provider is invoked or ownership reacquired by finalization.

The controlled managed fixture now requires pending-completion refusal, actual source ask/provider answer/accepted turn receipt, exact epoch-2 release within the default five-second supervisor budget, and stable replay after coordinator configuration reopen. It retains one command, injection and answer pair plus identical offline history. Separate lifecycle and inventory fixtures exercise changed receipt/run/expiry, aliases, capacity and completed-obligation discovery. Storage interruption fixtures cover exact replay after intent, release and final receipt. These do not establish full daemon restart, real process-death finalization, paid-model judgment, native behavior or power-loss recovery.

The first provenance gate caught a later-message fixture calling the SOW-only API; it was corrected to the guarded message API. The first integration gate caught a fixture variable redeclaration introduced by the historical-reader assertion; it was corrected. Both signed failures/logs are retained. The full primitives-only PASS is historical evidence, not qualification of the newer service wiring.

