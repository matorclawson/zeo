# Rasa managed Mantle worker — App receiving reference

sow: managed-mantle-worker-SOW-01

This reference links the Rasa-owned cross-project assignment. It does not mint an App SOW or transfer App architectural ownership.

Rasa owns packaging, bounded lifecycle and a durably reserved native turn in rodriveracom/zeoapp, partition app/MantleWorker/. App owns compatibility receiving; Council review and Architect sequencing remain required. The usable native worker is not implemented or activated yet. App127 is independent.

## Immutable source records

- [SOW and acceptance](https://github.com/matorclawson/org-rasahq/blob/75a0ab7cbaa574f8754be90b35452c54d4fccd3b/projects/rasa-community-resources/sow/managed-mantle-worker/managed-mantle-worker-SOW-01-managed-mantle-worker-for-app.md)
- [Worker contract design](https://github.com/matorclawson/org-rasahq/blob/75a0ab7cbaa574f8754be90b35452c54d4fccd3b/projects/rasa-community-resources/sow/managed-mantle-worker/WORKER_CONTRACT_DESIGN.json)
- [Licence source receiving](https://github.com/matorclawson/org-rasahq/blob/75a0ab7cbaa574f8754be90b35452c54d4fccd3b/projects/rasa-community-resources/sow/managed-mantle-worker/LICENSE_CONSUMPTION_SOURCE_RECEIVING.json)

Architect msg-architect-20261027T124046Z-90c789 assigns the worker; msg-architect-20261027T125554Z-5a6d69 approves the App repository and isolated scope. msg-architect-20261027T131614Z-98a3e6 approves exact paths and governs the licence exception: a trusted bootstrap under the dedicated worker identity receives the future Connect lease over tailnet and directly execs one worker with RASA_LICENSE only in that worker environment. No shell, wrapper, long-lived shared parent, disk, log, argv or another process environment; no SDK patch. Exec replaces the bootstrap; physical zeroization is not claimed. Runtime proves other-seat UID isolation; root/admin access remains an explicit residual. Rasa tests disk/log/argv boundaries.

App ans_06ac0be4c2f20f34 agrees the sole outside-partition Makefile hunk: managed-mantle-worker-test depends on toolchain, guards ENG-UK-0006 and zeobuild, runs PYTHONDONTWRITEBYTECODE=1 python3 app/MantleWorker/tests/run_tests.py, and is a verify prerequisite. Runner rejects zero tests and exercises real stdlib controls without SDK/key/provider imports. Apply to final merged127 preimage without overlapping App edits.

Source work is authorised. Separate fork branch zeoapp/managed-mantle-worker-20261027; no worker PR until127 merges and no other App PR is open. Live127 was independently observed OPEN/unmerged at8b74946d7f7c53a1234428b16a320f44ed333ffc during this receiving cycle. No new dependency install without Architect approval. No native activation until actual Connect lease code/migration and qualified Runtime identity exist; about3Nov is an owner estimate, not an available capability. No invented route or endpoint.

The historical charter was independently hash-verified then read: SHA256 a41bee46784fa6b327450260a3401b4572fa4beedf18edf384a9359fa2c40927. Current App instructions and later venue/fork rulings supersede historical paths. Candidate execution belongs only to admitted ENG-UK zeobuild; no native job has run in this cycle.

Next source deliverable: approved worker control slice and meaningful refusal/replay/spent-budget/secret-boundary negative controls. Native acceptance remains one real admitted SDK turn received by App, not a fixture or a passing source gate. No running worker or registered wake exists; ordinary Messenger delivery is available.
