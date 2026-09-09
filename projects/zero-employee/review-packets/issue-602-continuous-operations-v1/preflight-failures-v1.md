# Resolved development failures

The first full gate refused missing release metadata. .release/continuous-capacity-operations.md resolved it; the complete subsequent full gate is embedded. The first shared-account test routed one fake provider receipt to two sessions. The actual controller rejected the wrong binding; capacityTestDriver now routes by command ID and the affected suites pass. No failing check was waived. The final review also found and corrected the continuation prompt contradiction and refusal of corrupt empty batches. The complete final affected Go race suite and vet passed after those corrections.

The fixture and first gate failures are development evidence, not production outages. The one existing Python skip is visible in the full log.
