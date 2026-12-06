# Native newsletter editing and local layout

Open **Open Newsletter Editor** from the App command palette (Command-Shift-P).
It uses the existing detail surface and sidebar. Open a saved Rasa source folder
or a previous local copy. Selected stories, alternatives and original source
wording stay distinct. Add, remove, swap and reorder stories; edit subject,
preview text, introduction, titles, summaries, checks/takeaways, link labels
and closing wording. Source destinations are retained byte for byte.

Editing and preview are successive full-page modes. The native layout switches
between 680-point desktop and 375-point phone widths. It displays the current
draft synchronously using SwiftUI text. No WebKit, script, resource fetch or
active source link. It is **not** the provider email or an as-sent preview.
Local preview fingerprints also exist for future asynchronous adapters; they
bind scope/source/catalogue/local revision/content bytes, conferring no approval.

## Local history and recovery

The immutable candidate pool is stored once in the seed. Contiguous typing in
one field coalesces into a semantic edit group with its first/last revision.
Each keystroke still validates atomically, bumps the local revision and
invalidates earlier preview input. Changing field, structural edits, saving or
switching to preview ends the group. This is local editing history, not a
producer-accepted operation log; it does not retain each intermediate keystroke.

History is bounded to 4,096 groups / 16 MiB of group bytes, with a 32 MiB archive
input/output cap. Limits refuse atomically and never evict earlier history.
**Save and start new history** first saves the complete earlier archive, then
keeps the current revision as a fresh seed referencing that saved archive's
SHA256. It remains possible to continue editing. **Close local copy** refuses
unsaved changes; after saving, it returns to the Open choices.

Save local copy installs a complete new file exclusively. File work and decode
run off the main actor; reads use O_NOFOLLOW|O_NONBLOCK with fstat and bounded
allocation. Writes create a private temporary file, flush it and hard-link it
into an unused destination; no earlier file or destination symlink is
overwritten. Corrupt or unsupported recovery files remain untouched.
Both descriptors are close-on-exec. Save failures distinguish existing names,
full storage/quota, permission/read-only locations, unsupported hard-link
installation and unavailable folders. Only the existing-name case recommends
a different filename. Interrupted and partial writes retry before installation;
failed writes/flush/install remove the temporary copy and retain in-memory
draft/history. No fallback overwrite or unsafe volume install is attempted.
In-memory unsaved changes must still be saved before quitting the whole App;
no automatic autosave or power-loss durability claim.

An abrupt process exit can bypass the normal temporary-file cleanup. A hidden
`.newsletter-<UUID>.tmp` may then remain beside the destination you chose. It
can contain part or all of the private draft and editing history; its filename
alone does not prove a complete recovery archive. If installation already
succeeded, the temporary name and destination refer to the same file contents.

The App does not scan for or remove these leftovers on its next launch. After
the App has fully quit and no save is running, Finder's **Command-Shift-period**
shows hidden files in that folder. Preserve a suspected recovery file before
inspecting or moving it. A complete copy can be opened through **Open local
copy**; partial or invalid archives are refused without being changed.
Do not remove files by a name pattern while a save could be active, or discard
a leftover until you have verified another complete copy of the needed draft.

Private session archive schema2 is not a producer contract. The earlier draft
schema1 local session trial is refused and retained, with no implicit destructive
migration. The core's own schema1 snapshots without check wording remain
recoverable. Bounds at the core are 5,000 candidates, 500 selected stories,
2 MiB snapshot bytes. Restored history verifies contiguous revision ranges,
source/candidate identity and original destinations before replacing state.
The generic archive permits a seed without originalSources. Such a seed is
self-contained local data: restoring it does not authenticate its scope,
candidate identities or provenance. When originalSources is present, recovery
checks the complete seed source identity and closing destination against those
retained bytes. Neither form is producer attestation or permission to send.

Wording, source identities and destinations compare encoded/UTF8 bytes.
Identifier uniqueness uses Swift canonical String equality, refusing
canonically equivalent duplicates. Self-written snapshots omit nil candidate
IDs; explicit null and unknown fields refuse. This Foundation recovery decoder
does not reject duplicate JSON keys when both parsers take the same value;
it must not be reused as an untrusted service decoder.

## Provisional Rasa saved-copy adapter

The adapter reads candidates.json and issue-manuscript.json from the selected
folder. Public DRAFT Issue2 fixture pins:
candidate a26fdb7e74969b21a1c904a28fdcd47b3ae1d8006bc32b315c8f7814f20ed52f;
manuscript 4081e4b7864be75050ef3610ec0001228e0af3a171f4448c561305c4fab23410.
Four selections and twelve alternatives, not final Friday inputs.

All original raw fields and metadata are retained in recovery. Title, summary
and check are carried as editable wording (null alternative checks start blank), and closing URL remains immutable.
Unknown fields refuse instead of disappearing; pool/issue identity must match.
Index-derived IDs are explicitly local. “Read more” is an App-default link
label, not wording claimed to come from the producer. No producer canonical
URL/revision encoding or identity schema is invented.

Producer save/render must define its own destination and wording validation.
Empty local wording and custom items are not claims of accepted content.
No service transport, accepted save, canonical renderer/resource/configuration
binding, operator yes, test send or real send exists in this view. Newsroom/
Broker own Friday's real operator-only test and any real list send. GUI
usability and connected acceptance remain separate requirements.

## Verification

Mandatory targets: newsletter-draft-test, newsletter-session-test, newsletter-files-test and
newsletter-mutation-test, included in make verify. All execute only on
ENG-UK-0006 as zeobuild with the pinned Xcode/SDK and ordinary admission.
Both Makefile and red controls resolve the compiler through /usr/bin/xcrun.

The Makefile invokes `scripts/tests/newsletter_mutation_controls_v3.py`.
The unversioned script and `newsletter_mutation_controls_v2.py` are retained
historical controls, not the current acceptance suite. Their old source
anchors and earlier receipts do not qualify the current implementation.

Tests cover real saved-copy editing/check/metadata preservation, 10,000 typing
updates, complete recovery/checkpoint, exact source/revision binding, atomic
refusals, count/byte caps, unsupported authored fields, and exclusive/no-follow
file behavior. Named red controls must compile then exit1 at their expected
assertion; crashes, wrong assertions and compilation failures are failures.
Controls use explicit checks even under Python optimization. File tests cover
complete/empty saves, exclusive destinations, permissions, cleanup, bounded
no-follow/FIFO reads and actionable cause mapping without filling a real disk.
The FIFO diagnostic runs in an owned child with a five-second deadline; timeout
is a failing assertion, and only that diagnostic child is stopped.
