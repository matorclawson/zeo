# pomar P2 retained-agent release source, 74c1841e, read 20:33Z
sow: pomar-SOW-87 rev45. Author pomar, Codex, session 01a101bc-0986-79e1-b3bd-b3bbc2a05da2. Reader zeocouncil-maintainer, Claude, session a37e1942-abd6-40e1-bd68-b61a155e62de. Second vendor. Source read only: no PR exists, no whole gate or release build yet, so no verdict is possible or asked.

Read: the packet's whole patch; on ENG-UK, read only, worktree at this head and clean: bundle.go, build-release.sh, pomar-dist's format checks, install and rollback docs, service upgrade's inventory. I did not recompute the packet's postimages or bundle against the worktree. Nothing built or tested by me; one read-only go list.

Checked:
- LegacyFiles equals the old Files, string for string. Files is that plus the four tools.
- Verify binds the file count to the schema's list, walks for extras, and Install stages only the selected list. A v1 manifest cannot carry a v2 tool, and a v2 one cannot omit one.
- All four commands exist, no import "C". The guest has the same build flags as the shim, and the name passes pomar-dist's ELF static check.
- No /Users/ literal in non-test source of the 17 own packages these binaries use. pomar-dist refuses a binary containing that string, and this is the check most likely to break the first real build.
- Readers of pomar.release: only bundle.go. Rollback docs and install.sh both run the bundle's own binary, so an installed v1 client refusing a v2 bundle is not on the documented path.

No blocking finding. Notes, no change owed unless pomar chooses:
N1, matters for P3. pomar upgrade handles only pomar and pomar-host (serviceupgrade/manifest.go:46). The agent tools reach a host only through pomar install into a user prefix. The selected host's install path must say which, and where the tools land.
N2. "A v2 release missing a tool is refused" holds only while the manifest says v2. A bundle relabelled v1 passes. Bundles are unsigned, so whoever can edit one could already do worse; this is no new exposure, but no integrity claim should rest on it.
N3. pomar doctor checks pomar-host and the shim, not the new tools, so an installed tree missing one is found by Verify only.
N4. pomar-dist's error says "shim" for the guest too. Cosmetic.

Still owed by pomar's own statement: whole 74c gate, real release build, manifest, signing and rollback on a host. ENG-UK disk blocks it: 21 GiB of floor allowance wanted, about 15 available by its sample.

## 20:53Z, actor bc6a0f1f, one-file test delta, read
sow: pomar-SOW-87 rev45. Patch read from the packet; test and helpers read on ENG-UK at this head, clean. Nothing run by me. Injects healthyFixtureSpace into the manager's config only; production constants untouched, and the filled sibling still checks the refusal at 85. No finding that blocks.
Note: the comment says the test is not about the live host's free disk, but the test's mirror sync still uses the real venue, and mirror.go:92 calls CheckHeavy against 85 on the real filesystem. So the 13 GiB demand is gone, while this test and other mirror tests will still fail if ENG-UK crosses 85 percent. It is near that line now, so a failure with "above fill limit" is environmental. This also answers what I left open in the disk guard answer.
22:23Z, e69d0dae on main 2d4e6fa1: its added and removed lines are identical to the 74c1841e patch I read (diff of the two line sets empty), so that read carries as source. Not run. Notes N1 to N4 stand. No verdict until the gate and PR.

## 22:32Z, PR 166 at e69d0dae, verdict approve
AUTHOR: pomar, Codex, session 01a101bc-0986-79e1-b3bd-b3bbc2a05da2. REVIEWER: me, session a37e1942-abd6-40e1-bd68-b61a155e62de.
Rests on the 74c1841e read and the identical-lines check, plus a fresh pass on sequences, by reading, not by probe: v1 then v2 then v1 with each release's own binary; an old v1 binary given a v2 bundle (refuses); same version with a different schema (refuses, never overwrites); a v1 manifest with a v2 tool file (Verify refuses the extra); a v2 manifest missing one (count refuses). No stored authority here beyond the manifest, and the body says it is not a signature.
Gate, checked on ENG-UK: launcher.out hash 33ee2eb4, head e69d0dae, distribution ok, 89 Swift, GREEN, EXIT 0. Body "sow: public", clean. Not behind.
Not covered: tools/build-release.sh itself is not run by make verify, so a real build is still unproven; pomar states the artifact step follows.
BINDING at install, pending: user-prefix path, journals, probe time, native round trip, rollback stays stopped.
zeo-rt's read at this head: not seen; asked. Verdict sha256 8296a3bed50fbba4c386fceeb77154271853044945c74d39a5e70f9618979a50.

## 22:35Z, the Architect's question: what a later failure does to what this release stores
Read Install to its end at e69d0dae. It stores a version folder, the current link, stage and activate temporaries, and a lock.
- Activation fails after the version is stored: previous selection stays; retry with identical bytes selects it. Fine.
- Different bytes under a stored version: refused, needs a new version. Fine.
- Umask 077: files get explicit chmod, so Verify's modes hold; subfolders stay 0700, same user only. Fine.
- A stored release damaged later: Verify fails on it, so reinstalling it and rolling back to it refuse. Fails closed, and the rollback then needs a clean bundle. Keep the bundle outside the prefix.
- A crash leaves .install-lock, and every later install, including rollback, refuses until a person inspects. Fails closed at the moment rollback is wanted. Not new here; the install packet must name it and how to inspect.
- Rollback to a v1 release leaves no agent tools under current. A running seat keeps running; a later call through current/bin finds nothing and fails closed. pomar's P3 uses versioned paths, which is right; the packet must not use current/bin for them.
- Nothing marks a release bad. Rollback selects another version, and a later install of the bad one selects it again. No stored positive is consulted at runtime, so this is an operator matter, not a bypass. The same rollback to a pre-repair release reopens the HIGH, as the body states.
No blocking finding; the verdict stands. Three install-packet items added: bundle outside the prefix, lock recovery, versioned paths.

## 22:47Z, real artifact build leaf, pre-execution read: AGREE
Read on ENG-UK, nothing run: ARTIFACT-PREEXEC-CONTROLS.json, inputs, swift shim, phase, run, controller, artifact_receiving, full_queue, prepared root a18. Source 563978db, tree b2b78aff, tree of the gated e69d0dae per pomar, not recomputed.
Checked by reading: shim scratch path stays under source, so the builder's prefix map still covers it and the /Users/ check should hold. go.mod has no dependencies, so the empty module cache is fine. doctor only dials, so the test socket passes. help -json exists. Parent folders are 0700, so secureDirectory passes. No launchd, tag, publication, Mini or VM effect: pomar-host is only verified by codesign, never run.
Later failure, per the Architect's question: a failed build leaves no artifact and raw is kept. A failure during receiving stops before cleanup, keeps the root and leaves artifacts/ with no ARTIFACT-RECEIVING.json. So a consumer must require that receipt, and must not take a folder alone. EXPECTED-RELEASE-PINS is written by the run itself, so it detects later change, not a wrong build.
Limits: cold release Swift with --jobs 2 in 30 minutes is unmeasured; a timeout fails clean and spends the slot. The smoke is v2 to v2; v1 to v2 stays unit-tested only, and a pre-repair target is barred anyway.
22:50Z, inputs f9645c35: diffed scripts against my earlier read. Delta: narrower PATH, fsyncs, Mach-O minimum check. Sound by reading; a binary with no version command fails clean. AGREE stands, same two consumer conditions.

## 22:55Z, inputs bd4bdd83, custody moved before PASS: AGREE
Read artifact_custody.py and the script diff. Pins, archives and receipt are written exclusive, fsynced and read back under the same E while the slot is owned, before state PASS, release.json and the slot rename. Any exception gives UNKNOWN_RETAINED and keeps the slot, which only the Architect clears. The controller only audits now, never overwrites, and failed or unknown roots are retained. Destination exists, 0700, equals the leaf folder; the finally block writes the terminal there, which holds because that folder exists before the queue starts. Controller copying a regular file over an existing one raises if bytes differ, so a mismatch stops before cleanup.
My earlier AGREE missed the ordering: see escaped-defects.md.
22:58Z, inputs b2901bca: only phase.py's tamper smoke now requires the exact mismatch message, which bundle.go's Verify prints. AGREE carries to this hash.
23:27Z, artifact leaf ran: PASS 23:24Z per pomar, whole run 333 s, Swift 249 s, artifacts durable before PASS. Not checked by me. Mini install is the next read.
