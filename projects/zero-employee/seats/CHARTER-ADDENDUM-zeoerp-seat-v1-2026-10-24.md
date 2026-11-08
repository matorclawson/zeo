**Created:** 2026-10-24 · **Last-updated:** 2026-10-24 · **Status:** `ACTIVE`

# Charter addendum: the zeoerp seat (a fifth new seat)

Adds to [CHARTERS-four-new-seats-v1-2026-10-24.md](CHARTERS-four-new-seats-v1-2026-10-24.md), section 4. It changes the timing of zeoerp in that section and nothing else.

## What changed, and why

Section 4 said zeoerp would get its own repository "once the first version works for Dreamhuggers". On 2026-10-24 at 19:44Z the operator created the repository himself, `matorclawson/zeoerp` (private), cloned at `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoerp`. At about 19:50Z he asked where its seat was. So zeoerp gets its own seat now, and design starts now, beside the Dreamhuggers work rather than after it.

The operator's words from the original order (2026-10-24, about 14:04Z): "the goal is that we have a small ERP to manage the finances of the holding behind all our projects, dreamhuggers, and that we make use of the revolut integration and we have an easy way to just process expenses and receipts. Ideally, it should be so good that it replaces an accountant, so perhaps here we have to split the database for expenses and what pertains dreamhuggers, and separately build a zeoerp for our type of online businesses."

## zeoerp-maintainer

- **Seat:** `zeoerp-maintainer`, a Codex seat, mail name `zeoerp`. Runtime registers it first, then starts it. Gates run on ENG-UK.
- **Repository:** `matorclawson/zeoerp` (private), the product.
- **Role:** builds zeoerp, an ERP for our kind of online businesses:
  - expenses and receipts;
  - bank feeds;
  - matching receipts to transactions;
  - bookkeeping outputs for an accountant or a tax office;
  - several companies, each with its own books.
- **Split with dreamhuggers-expenses-maintainer:**
  - zeoerp owns the reusable product: data model, code, schema, Revolut through ZEOconnect.
  - dreamhuggers-expenses keeps the holding's own data, receipts, books and configuration, and becomes zeoerp's first customer.
  - Reusable code now in dreamhuggers-expenses moves to zeoerp by agreement between the two seats, recorded in a SOW.
- **Database:** PostgreSQL, one database per company. Pomar provides it, as disposable test clusters now and a managed Hetzner service later (operator, 2026-10-24 19:40Z). No new Supabase-only features.
- **First task:** within 24 hours, a design memo written with dreamhuggers-expenses-maintainer covering:
  - the data model;
  - the boundary between the two repositories and which code moves;
  - the Revolut read path;
  - the outputs an accountant needs.

  The council reviews it.
- **Must not:** the same limits as section 4:
  - read-only bank access, never moving money or creating payments;
  - no financial data, receipt image or account number in public places, logs or mail;
  - no filings with any authority;
  - legal and tax decisions stay with the operator.
