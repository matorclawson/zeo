**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** `ACTIVE`

# Operator direction: more generous app permissions, and alerts before anything expires

## The operator's words (verbatim, 27 Oct about 03:36Z)

> operator here, we need to be more generous with the permissions for the apps and also have ways to alert that they are about to expire or need to be renewed

## Context

Newsletter collection stopped silently on 20 Oct. On 27 Oct zeofetch's same-key replay returned CONNECTION_REPAIR_REQUIRED ("Reconnect Google in ZEOconnect"): Google had stopped accepting the Gmail connection's sign-in. Three gaps let this go unseen for a week:

- ZEOconnect's Gmail code never marks the connection "needs repair". zeoconnect confirmed from gold: only the Revolut code sets REPAIR_REQUIRED, so the web page kept showing "Healthy".
- No alert went to anyone when the grant was failing, or before it expired.
- Application grants in ZEOconnect expire too (the "Access settings ... Renew" control), with no warning ahead of time.

## What is decided

1. **More generous defaults.** Application grants in ZEOconnect get long default lifetimes. The renewal is the owner's single click, and an expiring grant is announced well before it lapses. zeoconnect proposes the exact lifetimes, and the council reviews them so the new defaults never widen WHO may act.
2. **Expiry and repair alerts.**
   - ZEOconnect alerts the owning seat and the Architect 7 days and again 1 day before any application grant, device grant or provider sign-in is due to expire.
   - It alerts immediately when a provider answers that the connection needs repair (Google 401 or invalid_grant, and the like).
   - The alerts go through the existing alert path (Messenger), and anything unresolved after a day goes on the operator's page.
3. **Status that tells the truth.** A connection whose provider sign-in failed shows "Needs attention" on the owner's page. The Gmail connector sets repair-required on CONNECTION_REPAIR_REQUIRED, as the Revolut one already does.
4. **The Google cause.** zeoconnect finds out why Google rejected the sign-in after 7 days: for example, an OAuth app in testing mode, whose refresh tokens Google expires after 7 days. It proposes the permanent fix, without asking the operator for Google Cloud console work unless no other route exists. In that case it brings the exact steps to the Architect first.
5. **Owners and times.** zeoconnect (backend, alerts, connector status, the Google cause) and zeoconnect-ui (renewal and status on the owner's pages): a plan by 08:00 UTC, reviewed by the council and signed by the Architect. zeoagenda's daily missed-occurrence alert covers the same failure from the other side.

## Amendment, 27 Oct about 03:51Z: connections are unique; a reconnect repairs in place

The operator, verbatim: "there are 2 google accounts connected for the same email address, that does not make much sense, why? connections should be unique."

**Fact:** his page shows two Google connections in profrodai for the same address: con_64ceb7cf (18 Oct) and con_098afbde (27 Oct 03:41Z). zeoconnect confirmed from gold that the Google callback always inserts a new connection (oauth.py:405-425); only the key-pasted providers check for "moved away" or "live elsewhere".

**Decided:**

6. **One connection per account.** There is at most one live connection per (organisation, provider, account), enforced in the database and in the callback.
   - Reconnecting the same account REPAIRS that connection in place: same id, same application grants and operations, new credential, audit row.
   - The refresh button from point 1 uses the same path.

   zeoconnect plans it by 08:00 UTC, with the rest of this direction.

7. **Tonight's duplicate:**
   - The operator gives zeofetch the new connection, with its operations.
   - Once zeofetch has read through it, he disconnects the old one.
   - When the in-place repair ships, it merges nothing retroactively. The old connection is simply gone by then.
