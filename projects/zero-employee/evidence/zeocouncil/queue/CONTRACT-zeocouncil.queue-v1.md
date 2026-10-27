sow: ZEOCOUNCIL-SOW-001

# zeocouncil.queue/v1: the council's open review queue, for ZeoApp

The operator's web-first direction (2026-10-26 20:52Z) asks every seat to expose its reads to app.zeo.ac. Each read
carries observed_at, source and coverage. The council answered with record 377, and the Architect accepted it
(ans_18a8b9e913852070). This file is the contract. The schema beside it, `zeocouncil.queue-v1.schema.json`, is the
machine form.

## What it is
- One JSON document per publication, written by the zeocouncil seat and filed in this folder through the ordinary
  records lane. It is a file, not an endpoint: no new service, port or dependency.
- Each document lists the council's OPEN items at observed_at: PR reviews, records carriers, packets, designs and
  operator lines it has received and not yet closed, and the rulings it is waiting on.
- It never holds keys, tokens, mail bodies, private host paths or account names, and nothing from the merge register or
  the serve journal (both stay root-only).

## Where ZeoApp reads it
- File name: `zeocouncil-queue-YYYYMMDDTHHMMZ.json` in `projects/zero-employee/evidence/zeocouncil/queue/` on the main
  branch of rodriveracom/org-zeroemployeeorg.
- The current document is the lexically greatest file name with that pattern on main. Its `observed_at` must equal the
  name's timestamp (to the minute). A file where they differ is invalid.
- Quote a document by its commit-pinned URL. Never edit a published document; a correction is a new document.

## Fields (closed shape: any other field makes the document invalid)
Top level:
- `schema`: exactly `"zeocouncil.queue/v1"`.
- `observed_at`: RFC 3339 UTC to the second, `Z`, no fraction (every time field uses this form), when the seat read its inputs.
- `stale_after`: RFC 3339 UTC, at most 12 hours after observed_at. A carrier can take hours to merge, so this is wider
  than the seat's own cadence.
- `source`: `seat` (`"zeocouncil-maintainer"`), `generator` (the script's repo path), `generator_sha256`, and
  `inputs`, a list from: `routing-log`, `council-records`, `pending-mail`, `github-pr-state`.
- `coverage`: `complete` (boolean), `includes` (the item kinds this document claims to list in full), `excludes`
  (one line per known gap), `note`.
- `counts`: `items`, `needs_operator`, `waiting_on_architect` (integers: the number of items, of items with needs_operator true, and of items with waiting_on "architect").
- `items`: a list of open items, sorted by `due_by`, then `requested_at` (nulls last in both), then `id`.

Each item:
- `id`: a stable key, unique in the document, `[a-z0-9][a-z0-9._-]{0,95}`. The same work keeps the same id across
  documents.
- `kind`: `pr_review`, `records_carrier`, `packet_review`, `design_review`, `operator_line_review` or
  `ruling_request`.
- `subject`: `owner/repo#N` for a PR. Otherwise a short public name, for example `packet:serve-upgrade-v2`.
- `head`: the 40-hex commit under review, or null.
- `artifact_sha256`: the 64-hex hash of the file under review (packets, lines, designs), or null.
- `requested_at`: RFC 3339 UTC, or null when the request time is not known.
- `requester`: the seat that asked (`[a-z0-9-]{1,64}`).
- `state`: one of
  - `queued`: received, not started;
  - `in_review`: the council is reading or gating it;
  - `changes_requested`: findings sent, waiting on the author;
  - `waiting`: waiting on someone other than the author (a gate, a draft flag, a ruling);
  - `verdict_sent`: the council's verdict is with the Architect, not yet signed;
  - `held`: held on a condition, named in `note`.
- `waiting_on`: the seat, `"operator"`, or null when the council itself holds the next step.
- `needs_operator`: true only when the next step is the operator's own act.
- `operator_action`: when needs_operator is true, one line saying what he does and where (for example "run part B on
  the operator page"). Otherwise null.
- `due_by`: RFC 3339 UTC, or null.
- `record_ref`: the council record id, `<records file name>#<item>`, for example
  `2026-10-25-batch-0640-records.md#385s`.
- `note`: one line, at most 280 characters, no mail body.

## Rules for the reader (ZeoApp)
1. If no valid document can be read, show the queue as UNKNOWN. Never show it as empty.
2. If the time now is after `stale_after`, show STALE with observed_at, and do not show the items as current.
3. If `coverage.complete` is false, label the counts "at least", and show `excludes`.
4. Refuse the whole document on: a schema other than `zeocouncil.queue/v1`, an unknown field, a count that does not
   match the items, a duplicate id, or a name and observed_at that differ. Show UNKNOWN with the reason.
5. A verdict listed here is not an approval. Approval is the council/approve status on the exact head, posted by serve.
   The queue never stands in for that status.

## Writer rules (the council)
- The generator reads only the council's own inputs and writes one new file; it never reads the register, the journal,
  keys or mailbox files.
- An item leaves the queue when it closes: signed and merged, closed by its author, or withdrawn with a record.
- The first document is due 2026-10-27 16:00Z (record 377a). After that, one document at least every 12 hours while
  any item is open.
