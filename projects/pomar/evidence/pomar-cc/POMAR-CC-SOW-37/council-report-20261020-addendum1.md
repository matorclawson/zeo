Addendum 1 to council-report-20261020.md -- correction, 2026-10-20

sow: POMAR-CC-SOW-37

Correcting section 6 of the original report ("Pomar signs nothing that constitutes a build/release
attestation today"). This was wrong. internal/result/result.go (Schema pomar.result/v1,
Signer.Sign, ed25519) is real, installed, and automatically invoked: internal/manager/result.go's
writeResult and manager.go's finish call it. Per pomar's own receiving reply
(msg-pomar-pomar-cc-report-existing-signer-counterexample-and-f1-required-20261020): the installed
manager (2195) runs with -sign-results as role user _pomar410, and signed the original ProfRod f32d
result (2800B, SHA f2b12ee268515888e50c0af0ea2cea30d990557fa098b3e8f76bd74db0fe8ca9) and its log
(2419B, SHA 2cc3fc281da1613ce5f729f419914b6b7b082fa7462e370195f35c6daf45488c), independently
verified against the retained public binding. Normal completion does not depend on either coding
seat (pomar or pomar-cc) being alive. It signs source/command/input/log/output/terminal fields --
not SLSA-style release authorization. The real remaining gap, per pomar, is durable
terminal-intent/publication/retry reliability, not absence of a signer.

Also correcting the capacity-admission note: pomar confirms Manager.Start holds the manager's own
mutex across the aggregate check/spawn/table-publication sequence (consistent with what I traced
directly in startBy), but adds a nuance I had not checked: this does not resolve cross-manager or
native-host atomicity, and the providerfence library pomar names is still unwired for that purpose.

Withdrawing the original "nothing exists anywhere" framing entirely, not merely re-qualifying it.
