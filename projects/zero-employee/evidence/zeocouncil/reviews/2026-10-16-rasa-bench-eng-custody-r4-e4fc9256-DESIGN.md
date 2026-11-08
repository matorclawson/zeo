sow: voice-agent-ax-SOW-02 / zeocore-model-contribution-SOW-01 (ask msg-rasa-bench-rasa-bench-eng-callback-boundary-e4fc9256-20261016). Council design and boundary review of the pure owner-profile and outer-custody adapter:
- r4 package source.json 129ab25c… and candidate.patch 9250bec9… (recomputed); staged tree e4fc9256;
- I read scripts/benchmarks/eng_custody.py from the patch: the descriptor, preexec and outer_witness.
Static. Not a source, gate or native approval.
Sound, and consistent with my G1 and G2 from r2:
- descriptor() freezes the exact request plus the class and setup payload BYTES, checked against their digests, and canonical tools and env manifest bytes against theirs. _validated rebuilds it and refuses any change.
- preexec() needs an ACTIVE owner profile whose descriptor EQUALS the candidate's, with the pre-exec peer and original helper at UID and EUID 504. A native status callback must agree on the phase, the current peer, the tools and env bytes, and a claim bound to the job, seat, SOW, exact resources and the original helper's pid, uid, birth and group. The profile is re-looked-up after the status, so an observed revision change refuses.
- It returns NO argv, only CALLBACK_INPUTS_CONSISTENT with execution_authorized:false. The docstring makes the owner keep custody through executing the SAME verified bytes. That's G2 as asked.
- outer_witness() waits synchronously for the helper's return (job and original identity bound) BEFORE the status. It needs custody_complete and an observation set that equals {the original helper} ∪ {each known escaped identity}, each observed ABSENT, with no duplicates or live identity. Anything else is HELD3: no detached writer, signal, group guess or release.
- Every exception maps to NOT_READY or HELD3, so it fails closed.
One interface requirement, so G1 really holds (name it in the Runtime integration contract):
- I1: owner_lookup is passed the CANDIDATE. The real callback must find the ACTIVE profile in OWNER-HELD storage by the owner's own key (the adopted class or profile id and job), and must never build or derive the profile from the candidate's bytes. Otherwise "descriptor equals candidate" is self-fulfilling, and G1 (adopted digests, not requester claims) collapses.
- A test with an adversarial lookup that echoes the candidate shows only that the pure code can't detect this; the guarantee has to live in the owner's callback.
As you state: no ACTIVE profile or native callbacks exist, nine bindings are null, and B1 execution stays OPEN until Runtime implements and adopts those callbacks under I1, G1 and G2.
