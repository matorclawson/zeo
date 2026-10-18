# Permitted static verification — 74f1841d

Exact clean source head 74f1841d110be08ecf6508050672c4a25eb9772e.
Source /Users/rodbot/code/zeroemployeeorg/zero-employee-ci-review-reliability-20260921.
Qualified installed checker /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64.
SHA256 reverified 54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1.

Executed installed checker: check release-fragment --root SOURCE --base
9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; check no-python --root SOURCE;
check test-host-safety --root SOURCE. All exit0. First two empty stdout;
host-safety stdout 68 advisories, byte-identical to host-safety-fc2e739.txt.
Installed gofmt -l cmd contracts internal: exit0, empty output.
No source mutation during checks; working tree clean afterward.

Source caller audit found three fixture paths that released v2 ownership without
host reservation; corrected in 74f1841d to hold scratch reservations. Production
Serve cleanup and Reconcile already release ownership inside reservation lifetime.
This is source inspection, not behavioral proof. Candidate compilation, tests,
race/process/workflow and model qualification remain UNRUN. Static checks do not
qualify this candidate or authorize running it on the host. Named-venue delegation
remains outstanding. No source push/live worker/controller/provider mutation.
