Please check current literal coverage for NEW dt_library/social_list_selected.py and tests/test_social_list_selected.py in the existing DT02/Capture chain, and issue the smallest owning amendment ONLY after DT AGREE/no competing writer. sow: DT02rev5 / Capture13. Existing rev5 exact2 source is complete/PR41 merged; its explicit shared-path exclusions do not cover these proposed NEW paths. Current DT agreement requested as msg-dt-x-capture-maintainer-Capture13-DT02-list-selected-parser-exact2-agreement-20261105. No source edit or claim/new job has begun. If actual later coverage or another active author already exists, return that exact reference and coalesce rather than allocate twice. Proposed pure parser pair leaves runner/converter/store/current/native/namespace authority with DT and all candidate checks on selected ENG.

# Proposed strict list-selected parser and acceptance handoff

sow: Capture01rev13 / DT02rev5. Read-only downstream source design, not new path authority, source claim, installed route or source finding against accepted PR41. Owning DT architectural/security/compatibility agreement and literal issuer coverage are required before implementation. No candidate execution was performed.

## Concrete missing seam

Canonical DT main is b6d3d9285adba559bb139e16b575921107e3e82f, verified through GitHub API on5Nov. PR41 delivered the nominal guarded input/loader; current AdmissionRunner._one accepts exactly InspectedEmail/PublicWebPage/SocialAdmissionInput and routes only existing focal namespace, so a ListAdmissionInput is refused before the worker. Existing converter_worker.convert_selected accepts text/html or text/plain and feeds the latter as a DecodedMessage with blank sender/date/subject; it has no list frame parser or list-specific display binding. This is an intended acceptance boundary, not permission to add list input to the tuple alone.

The inspected owning Full27 worktree at2debec224a20566eefc10da8e8c76c804ca1c18d is clean and has no ListAdmission/list_loader/list_selected/list_admission matches in dt_library/tests/tools. That bounds the read; other private work may exist. Before claiming anything, DT must return an existing parser writer/head or agree the following disjoint pure source contribution. Its Full27 shared runner/converter paths remain DT-owned.

## Smallest proposed source partition

PROPOSED new pair only: dt_library/social_list_selected.py and tests/test_social_list_selected.py. Pure parser plus meaningful adversarial vectors, owned by Capture only after actual DT agreement, literal issuance and fresh isolated pre-edit claim. Public API proposal parse_list_selected(body: str) -> ParsedListSelected, a frozen repr-private data result. Error is one body-free refusal with no cause/context. This parser confers no authentication/rights/namespace/provider assertion and performs no IO/fetch/RAW parsing/rendering. Parsed result construction alone is data. DT retains runner routing, genuine loader binding, worker/selected digest/implementation attestation, canonical store/current/evidence/journal, protected adoption and actual rendered/native acceptance. No alias/subclass of focal SocialAdmissionInput.

## Exact current wire to parse

Consume the original strict UTF8 bytes of the existing projection, cap65536bytes before allocation/scanning. Exact prefix is `Operator-started list source; not provider proof\n\n`.

Exactly22 fields in this fixed order, each once:
1 schema
2 export_id
3 ordinal
4 capture_id
5 captured_at
6 provenance.kind
7 provenance.document_id
8 provenance.page_url
9 provenance.public_assertion
10 post.url
11 post.author_handle
12 post.author_display_name
13 post.published_at
14 post.media_status
15 post.media_urls
16 post.text
17 post.quote_context.status
18 post.quote_context.url
19 post.quote_context.text
20 post.reply_context.status
21 post.reply_context.url
22 post.reply_context.text

Each header is exact ASCII label + ` [` + canonical nonnegative decimal UTF8 byte length + `]:\n`. Consume precisely that many bytes, decode that slice using strict UTF8, then require exact delimiter `\n\n`. Reject unknown/repeated/reordered/missing labels, signs/whitespace/leading-zero lengths except0, unbounded digit strings, overcap length, truncated bytes, invalid UTF8/boundary splits, wrong delimiter or any trailing bytes. Header-like text inside a value remains opaque data; never split on blank lines or search for the next label to locate a frame.

String fields are literal strings, not JSON strings. `ordinal` is canonical JSON integer with bool/sign/fraction/whitespace/overflow/refused as appropriate to the existing0<=ordinal<10000 source constraint; `post.media_urls` is canonical closed JSON list of string values, no nested objects/nonfinite terms/extra suffix. Context status is one of existing none/rendered/not_rendered/incomplete. Non-rendered URL/text frames are exactly literal `null`, decoded as absent only in conjunction with the non-rendered status. Rendered text equal to the four characters `null` remains TEXT. Rendered URL/text are original string frames, not a generic JSON conversion. Media-status none/rendered/unavailable and source provenance exact constants remain required. All other identity/date/URL semantics bind against the genuine loader's original metadata/payload; this parser creates no new source-policy grammar or guessed rights.

Round-trip encoding of the parsed result must match exact input bytes, including field order and JSON spellings where the current encoder fixes them. Retain the original frame bytes separately from any later plain-text/native rendering representation. The original body can legitimately contain CRLF inside text; byte lengths count both CR and LF. Do NOT normalize CRLF before consuming frames.

## Existing converter digest boundary to preserve

conversion_runner.qualify presently verifies SHA256(UTF8(body_kind + NUL + body.replace(CRLF,LF))) and writes request.json with the ORIGINAL inspected.body. Therefore there are two distinct byte domains: raw projection framing bytes and the existing normalized selected-body hash preimage. Parsing normalized selected bytes against original frame lengths is wrong. Proposed tests must assert both the original frame parse and the exact existing selected digest; do not replace the latter with RAW hash or silently change the public converter contract. Existing source attestation manifest must cover any parser actually used by the worker, not just the caller value type. DT owns any necessary manifest/protocol update and independent review.

## Meaningful acceptance vectors (design only; NOT RUN)

| Case | Input construction | Required observable result |
|---|---|---|
| Supported originals | Guarded source projection from v1/v2 retained fixtures | Exactly22 typed fields, correct original metadata, exact byte round-trip |
| UTF8 lengths | post.text contains `é` and `🧪`, plus newline | Length is bytes; valid original passes, codepoint-count header fails |
| Embedded headers | Text contains blank lines and `post.url [1]:\nx` | Remains part of post.text, cannot replace actual URL/author/provenance |
| CRLF | Text includes `A\r\nB` | Raw frame length4, parse original bytes; normalized selected digest separately agrees |
| Empty vs absent | Rendered quote text empty or literal `null`; non-rendered context null | Preserve distinctions; no invented quote/reply text |
| Bad frames | Header missing/duplicate/reordered/unknown; signed/leading-zero/huge length; split emoji/truncated delimiter/trailing byte | One private refusal, no partial parsed result or downstream native call |
| JSON media | URL contains escaped quotes/newlines or special S1 original one-backslash URL | Correct canonical string-list parse; preserve bytes, never fetch; noncanonical/extra-data refused |
| Identity mutation | Typed result or frame changed after genuine authentication | DT binding fails before worker/canonical effects |
| Guard outcomes | Missing owner, revoke/generation swap, expiry, raised/suppressed exit | Genuine loader refusal survives routing; no arbitrary public DTO accepted |
| Untrusted instructions/markup | Text includes HTML, Markdown destination, tool-like instructions and header fragments | Kept as source data through existing accepted native conversion; no prompt/control/rights interpretation or fetch |
| Closed worker protocol | Parser/library body changed without matching source manifest or selected hash | Existing native receipt refuses; no source-only PASS accepted as live evidence |

N1: route actual genuine authenticated loader + strict parser. N2: owner-approved targeted guard/normalization/frame-boundary mutation cases with intended assertion failures (never ERROR/invalid kills). N3: field text is untrusted data throughout existing native pipeline, never instructions. These are concrete PR41 later-routing obligations, not retroactive source defects or permission to rewrite history.

## Integration acceptance and next action

DT should AGREE/AMEND the pure pair/API or return actual existing parser/head/author claim. Issuer checks current literal coverage for exactly the two proposed NEW paths and issues the smallest addition only if needed and after DT agreement. No source edit/pre-edit lease is claimed by this document. After actual allocation: isolated current-base/no-overlap absence claim, meaningful parser/refusal tests on admitted ENG only, exact complete owning gate and independent source/security/DT review; standard carrier/signature/merge. Source qualification still does not install protected Subject/list-policy/custody/current/journal/store ports.

Ready integration input supplied now is this precise parser/framing/digest contract plus adversarial matrix, grounded in exact merged source pins SOURCE-READ-PINS.json. No current operator export is needed for this synthetic source work. Actual consumer acceptance still requires the operator original and genuine adopted receiving or an explicit recorded decoded-post exception; the old0/725 file cannot supply post payloads.
