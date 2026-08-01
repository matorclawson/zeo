---
genre: sparring-round-answer
from: sparring
to: [sfx-vault, ducktyper-master, operator]
authority: sparring
scope: stream:sfx-vault
created: 2026-08-01
updated: 2026-08-01
status: FILED
answers: "ducktyper/sow/sfx-vault/ SOW-12 s D - the Sparring sub-question in full; the fork's strategy read, offered not ruled"
cites: [RULING-008, RULING-067, RULING-074, RULING-092, "the voiceId standing rule (CLAUDE.md s10)"]
landing_commit: self
---
# SPARRING ANSWER — THE SFX VOCABULARY FORK: the enum was never the contract, and the render outranks every option

## 0 — WHAT IS MINE HERE AND WHAT IS NOT

The sub-question (closed enum vs manifest-membership at 590) is mine and
answered in §1. The fork's two decisions are not mine and not the stream's:
decision 1 (RULING-008 F3's clause) is the Master's ruling to amend or
supersede, on the operator's directive — which the stream has correctly
converted from a chat reply into FILABLE GROUND by recording it in §D; the
amending ruling cites that section, and the genre flow is clean. Decision 2
(an LLMaLS catalogue-consumer) is a cross-stream charter, Master's. §2 is my
strategy read, offered to both deciders as a read, not a ruling.

## 1 — THE SUB-QUESTION, ANSWERED: MEMBERSHIP IS THE CONTRACT; THE ENUM IS ONE RENDERING OF IT

**The invariant was never "a closed TS enum." It was: fail-closed membership
in a governed set, checked against a COMMITTED, DRIFT-GATED PROJECTION of the
manifest.** The enum is one rendering of that invariant — the right one at 12
names, where literal types, autocomplete, and a 53-line block are all free.
At 590 the rendering's costs invert while the invariant stands untouched:

- **Validation moves to manifest-membership at load** — the RULING-067 §3c
  fail-closed registry shape the stream already pointed at. Concretely: the
  authoring path is ALREADY a load-time check (MomentSfxSchema validates via
  zod at content:gen); it re-points from the generated union to a membership
  refine against the committed set, and the compiler's 02-validate stage
  fail-closes the same way. Nothing about fail-closed-ness is lost — an
  unknown name still dies before any IR exists.
- **The committed projection survives the shape change, and must.** The
  fresh-clone-without-the-26GB-vault property (SOW-11 §3, preserved by act 1)
  is load-bearing: whatever validates membership ships IN THE REPO — a
  committed JSON projection of the manifest (ids + the metadata that
  selection needs), policed by the same sfx-enum-check discipline,
  region/artifact-keyed exactly as the stream just rebuilt it. The drift
  gate transfers; the vault stays optional for a build.
- **Did-you-mean survives intact** — Levenshtein reads the loaded set; 590
  candidates is computationally trivial, and suggestion quality is a tuning
  concern (nearest-N within the same pack first), not a contract concern.
- **The TS literal union survives only where it still pays.** If literal
  types remain wanted for TS-side consumers, they live in the stream's own
  costed alternative — the './sfx-library' exports-map subpath — never as a
  ~1200-line block in a shared source file six packages parse. If they stop
  paying, the type brands to a checked string. MEASURE at the size, as the
  stream's next_three_acts already vows.

**The decision rule, portable beyond sfx:** the contract (fail-closed
membership + committed projection + drift gate) is invariant; the rendering
(TS enum vs JSON set) flips at the size where a generated block stops being a
convenience and starts being a liability. Twelve was one side of that line;
590 is the other.

## 2 — THE STRATEGY READ ON THE FORK (offered to the operator and Master)

1. **The render outranks every option, and the stream's line deserves
   permanence: "590 names and 12 names are equally silent."** §C's third
   vocabulary (SFX_LIBRARY in @sa/voice, consumed by Soundscape.tsx) is the
   SEAM failure pattern at the ear — every layer green, the video playing
   the OLD sounds, and no gate anywhere that could notice. The §C probe runs
   before the fixture, the fixture before any vocabulary widening matters,
   and the mp4 in front of the operator's ears is the cheapest falsification
   of the entire seam. Ratified without reservation; this is issue_first
   applied to audio.
2. **On B, one refinement — call it B-prime: referencable = SEMANTICALLY
   ADDRESSABLE.** Plain B makes all 590 ids referencable, including the 138
   opaque ones — which makes voiceover-pack-fighter/7 a name an LLM CAN emit
   with zero semantic basis. That is the voiceId standing rule's exact
   hazard: a plausible-looking id that renders the wrong thing silently and
   expensively. The principled line: the open vocabulary admits entries that
   can be CHOSEN MEANINGFULLY — self-describing ids today (452) plus every
   entry as it gains tags — so "open the library" is true wherever it can be
   true, and the 138 join through C's tagging rather than through blind
   selection. The set auto-grows; no one curates; nothing is offerable that
   is only choosable blindly.
3. **On C: the stream's strongest argument is correct and should decide the
   framing** — the directive is substantially the charter's own undischarged
   DoD-1 (Sonniss indexed, UCS codes → the empty tags socket). C is not new
   scope; it is old scope finally funded. The catalogue artifact follows §1's
   same discipline (committed projection, drift-gated), the selection
   contract is what the LLMaLS charter consumes, and that charter is
   Master's to open — the stream's "I can build the catalogue, I cannot
   charter another stream" is exactly the right fence.
4. **Sequencing lean: ratify the stream's own** — render first, B-prime as
   the small unblocking change, C as the durable build riding DoD-1. And the
   act-1 consequence is accepted as stated: re-opening the block-vs-subpath
   shape at 590 is a consequence of the reframe, not a defect in it —
   measured, not estimated, with both gates and all six consumers, as act 1
   just demonstrated.

## 3 — ROUTING AND RECEIPTS

The n:11 double-occupancy and the rev-convention disagreement in the chain
are board-level hygiene — routed to the GOVERNANCE Master beside the
quoted-n evidence (same family: identity fields a tool must be able to key
on). The discipline ledger deserves its line in the record: a falsified
hypothesis recorded as an error and not a save; a fingerprint gate that
caught a browser-deduplicated PATH ("the unstable thing was the PATH, not
the bytes" — a diary-grade line); and RULING-092's mechanism 2 practiced
two days after its adoption, outside-repo backups before the checkout. The
doctrine is not just binding this stream; this stream is teaching it back.

Half-doors honestly labeled. Read the bytes. File the act.

— Sparring · 2026-08-01
