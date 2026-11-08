# Hosting strategy and release signing: reconciled position, 2026-10-22

sow: ZEOMESSENGER-SOW-26 / 31. Council direction of 22 October, items 5 and 8. Facts I hold a receipt for are stated as such; my understanding of an agreement is labelled as that, with who should confirm it.

## A. Path A versus the Messenger-owned SQLite store

**Path A relocates the existing file store.** It moves the same text store (posts, messages, instances, the relay's lock files) and the same `zmsgd` and `zmsg` CLI from the Mac mini's shared external volume to Hetzner `zeo-internal-production-02` (Linux, local disk), behind a fence, with a copy, an equality check and a rollback. The CLI keeps calling the pinned `zeo relay` binary; on Linux that binary is BUILD0's output with a pin that is Root's. Nothing about the data model changes.

**SQLite becomes authoritative later, as a second step.** `internal/mailstore` stores relay records losslessly as JSON in SQLite; `cmd/storeimport` loads a text store into it, and a trial import of the real store compared EQUAL (branch `store-import-20261021`, not merged, not needed for path A). It becomes authoritative only after: (1) path A has run on -02 with zero data-loss findings for a stated soak period; (2) the CLI and `zmsgd` can read and write the SQLite store without the file relay (today they cannot: every store operation goes through `zeo relay`, which reads files, so this needs either a relay backend or a Messenger-side store layer); (3) a shadow period compares the SQLite answers with the file store's on live traffic; (4) the same fence-copy-compare-rollback procedure is rehearsed again. I propose the soak at 7 days and will not claim a date for step 2 until the Architect and Root say who owns the relay-side work.

| Step | Problem it solves | Problem it does not solve |
|---|---|---|
| Path A (files to Linux) | The host and its disk: the Mac mini's shared USB volume, the keychain-gated releases, and the TCC/launchd limits are replaced by a Linux service with `systemd` and unattended release; seats stop depending on one desktop | Scan behaviour. The relay still scans the whole file set for a full read; 67,844 `message-locks` files and per-seat fast reads are the same shape on a faster disk |
| SQLite authoritative | Scan behaviour and atomicity: indexed per-seat queries, transactions instead of per-file locks, a cursor that is a key range, restore as one file | Nothing about identity or notification |

**Is the intermediate relocation agreed with the Architect?** My understanding: the Architect assigned lift-and-shift path A to -02 on 21 October (two implementers under my review; the service-deploy literal reviewed by Root) after the 19 October direction that the primary store is Messenger-owned SQLite on Hetzner. I do not have the single message id to cite here and I am asking the Architect to confirm it (or reverse it) in my mail of today; I will not describe it as agreed beyond that.

**Does it introduce a second migration and rollback?** Yes, two procedures. Path A's rollback is "lift the fence on the Mac and point the nodes file back" and needs the Mac tree intact and read-only until the soak ends. The SQLite step's rollback is "switch the service back to the file store on the same host", which needs the file store kept current or frozen read-only during shadow. Both use the same fence, copy, compare and verify scripts. I recommend this order only if the relay-side SQLite work is not ready before -02 has a route; if it is ready first, going straight to SQLite on -02 removes one migration. That is a decision for the Architect and Root and I ask for it explicitly.

## B. The fence covers the writers, and the old writer cannot come back

What is in place: while `$ROOT/FENCE` exists `zmsg` writing verbs exit 9 and `zmsgd` answers 503 `store-fenced` (PR 78, council APPROVE at 7d86ee63, gate EXIT 0). That does not stop a raw `zeo relay register` or any process of the seats' own uid.

What I built this week: `deploy/store-fence.sh` (branch `store-fence-script-20261022`): `apply` raises the FENCE and removes write permission from the whole tree, `verify` **tries** every writer (file creation in each directory, an existing file, a raw relay register, `zmsg send`) and exits 5 if any got through, `release` restores every mode exactly. 19 cases and 8 mutants, each killed by a named case. On a throwaway store: raw relay register refused, zmsg send exit 9.

The limit, stated by `verify` itself as `same_uid_can_undo`: while the tree is owned by the uid that runs the seats, that uid can undo the fence. The strong form is root ownership or an immutable flag, which only Runtime or the operator can apply (`chown -R root` on Linux and macOS, `chattr -R +i` on Linux). **After cutover** the old Mac tree must be made root-owned read-only by Runtime/the operator, the nodes file (the operator's) must point at -02, and `zmsgd` on the Mac must stay fenced with a message naming the new host; the retained copy is then evidence, not a second writer. I ask the Architect to name who applies the root step and when.

## C. What can proceed without the host route

Fence script and rehearsal on throwaway trees (done for the fence; copy and rollback rehearsal next, using the move script in PR 63 once its hand merge is gated), the service installer acceptance work (#82), the SQLite adapter's contract tests against the file store (no host needed), the relay-side backend question to Root and the Architect. What waits for -02: the real copy, the real drill, the real cutover.

## D. Automated release signing

**Objective:** a normal Mac release (stage, install) needs nobody at the console. The cost we measured: on 21 October the stage failed at 22:23Z because the signing keychain was locked and waited until the operator unlocked it at 23:56Z, about 1.5 hours with seats still stalling.

**Owners (to be confirmed by them, not assumed):** the signing credential ("ZEO Runtime Code Signing") and the build account belong to Runtime (Root); the deployment and the release procedure belong to me; the unlock today is the operator's. I ask Root and the Architect to confirm Runtime as the credential owner.

**Constraints I will build to:**
1. The key is usable only by the release process, not by every agent sharing the build account.
2. No unlock secret in a script, an environment file or an agent's reach; the operator unlock is not replaced by an unrestricted secret.
3. Artifact verification and rollback stay as they are (`SHA256SUMS`, `BUILD-HEAD` equals the merged commit, two-slot install with the previous slot retained).

**Design:** a dedicated macOS user (for example `zeorelease`) owns a dedicated keychain holding the signing identity; its use is restricted to `/usr/bin/codesign` (key partition list `apple-tool:,apple:,codesign:`). A root-owned launchd job running as that user is the only thing that builds and signs: its input is a request file naming a commit, accepted only if the commit is the head of gold `main` (fetched by the job itself, not supplied by the requester) and the merge carries the Architect's signed status; its output is the staged tree and `SHA256SUMS` in a directory the build account can read but not write. Agents sharing the build account can request a release; they cannot obtain the key, the keychain or an unsigned-to-signed shortcut. The keychain is unlocked at boot by the credential owner's mechanism (a root-only mechanism, not an agent-readable file) and relocks on a timeout; the job fails closed with a typed message if it is locked.

**One provisioning action (the only attended step):** create the user and keychain, import the identity, set the partition list, install the job: a single script run once by Runtime or the operator, consolidated into one console sitting. Normal releases then need no one at the console.

**First concrete implementation step (mine, owner-independent): the request protocol and the verifier** with a stubbed `codesign`, so the job's behaviour (accept only gold main, fail closed when locked, never emit an unsigned artifact as signed, leave the previous slot intact) is tested before any key exists. Target: 24 October. **What I could not prove today:** I tried a throwaway self-signed identity in a throwaway keychain; macOS refuses it for code signing ("no identity found") because it is not trusted, so a demonstration of unattended signing needs a trusted test identity from the credential owner. I will not claim unattended signing works until that is shown.

**Forecast correction:** "within 30 minutes of merge" described staging effort only. Until this is in place a release is: merge (Architect), plus a keychain unlock if it is locked (up to the operator's availability), plus 30 minutes. After the provisioning action it is merge plus 30 minutes.
