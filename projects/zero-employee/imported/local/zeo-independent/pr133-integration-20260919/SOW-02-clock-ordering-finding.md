# SOW-02 finding: wall-clock regression can cause false authority holds

Status: DESIGN FINDING ONLY. No production change authorized or made here.

At c76c985e, internal/lifecycle/evidence_ownership.go:182 rejects an execution observation before its persisted admission; internal/lifecycle/codex_terminal.go:32 rejects terminal observations before dispatch. A backward controller-host wall-clock step can therefore cause fail-closed refusals despite correct event order. This is a liveness/availability concern, not evidence that authorization should be relaxed.

Durable timestamps cross process restarts and potentially clock domains; replacing them wholesale with process-local monotonic time is not sufficient. Future design should distinguish same-process elapsed-time measurements, durable event sequence/cause references, clock-domain provenance and explicit clock uncertainty. Preserve expiry, revocation and replay boundaries. Tests should cover backward/forward steps, restart, distinct hosts, expired grants and missing observations. No implementation proposed as a prerequisite to PR133.

Observed executor evidence: zeoci wall-clock regression221517878ns in a bounded read-only sample. Original full-gate authority refusal and subsequent terminal timestamp refusal are consistent with this mechanism but lack exact timestamp evidence proving attribution. The same issue on the controller is a design risk, not an observed controller clock regression.

Journal follow-up: guest systemd-timesyncd query18:09:50–18:23:00UTC returned no entries; kernel log in that interval contained network/container transitions but no clock-adjustment messages. Silence neither establishes a steady clock nor attributes the observed step to timesyncd or the hypervisor. Source of step remains UNKNOWN. Retained clock-journals.txt SHA25612010a12cf976e934efb1e04310a9d9bb728e775b36645f32d306824f3ab821b.

Operational next step remains coordinated guest time-source investigation/remediation by its Operator and owner, after reconciling active noncontainer jobs as well as containers. No VM restart or time-service changes performed. A bounded paired realtime/monotonic trace during owner-approved validation can make future timestamp correlation observable without loosening admission.
