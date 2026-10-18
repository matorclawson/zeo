# Stages 3 and 5: design v1 (amendments to v0)

**Reads with:** `stage3-stage5-design-v0.md` (sha256 `73b23b6be944afdf...`), which stays unchanged. v0 plus this document is the design; where they differ, this one governs.
**Why:** the council's verdict on v0 (`ans_dab3c15b4da6bdd3`: approve in principle, 2 MEDIUM and 5 LOW before code), the Architect's answers on q55 and q56 (`ans_27c733e7f0ec815f`), and the operator's ruling of about 19:00 UTC that a person makes the last pass on everything published.
**Status:** a design. Nothing is built, fetched or sent.

## 1. MEDIUM 1: an unverified sender is not credited and not picked (slice 1)

A forged `From` of a known newsletter would otherwise be credited by brand and its link picked.

- **In slice 1, a candidate with `sender_verified: false` is excluded from picks.** It stays in the store, as data, with the reason.
- **Later**, an unverified candidate may be picked only with an **independent primary-source link** and **no brand credit** (the pick credits the primary source, not the newsletter).
- The "carried by N newsletters" signal (v0 A4) **counts verified senders only.**
- **Fixtures:** a forged known masthead; N forged copies of one story (the count must stay at the verified number); a verified copy beside a forged one.

## 2. MEDIUM 2: the deadline re-check must not fetch an attacker's URL

v0 has the issue's deadlines re-checked on the primary page the day of the issue. That is a fetch of a URL a candidate supplied.

- **Slice 1: it is the operator's manual check in the preview.** The pick shows its primary link and its stated deadline, and the operator confirms it on the page himself; the date he confirmed it is printed. **No automated fetch exists in slice 1.**
- **If an automated check is added later, its fetcher is** a Broker read operation, **owned by zeoconnect** (asked), with these rules: it fetches **only the unwrapped, untracked primary URL**, over **https**, to a **resolved public IP**; it **refuses private, loopback, link-local, CGNAT and tailnet ranges, re-checked after every redirect**, with a **redirect cap**; **no cookies and no credentials**; **size and time bounds**; **never the operator's browser**; **never a tracked link**.
- **Fixture:** a candidate whose "primary" URL resolves to a private address is refused; so is one that redirects to one.

## 3. Council answers, taken

- **q55 (the author):** **slice 1 uses the deterministic floor**: a pick is its reason plus its quoted excerpt with attribution, **no generated prose**. The Architect agrees (the operator ruled that the sentences are his). **A model author comes later, under its own review:** no tools, output to a schema, candidate text passed as quoted data, the same quote-found and outside-claim checks. The model and its budget are the operator's.
- **Near-duplicate similarity: not in slice 1.**
- **q56 (the excerpt and retention):** the operator sets it. **The council's suggested default: at most 2 sentences and 50 words, verbatim, attributed.** The Architect recommends a short excerpt cap per pick with attribution and link, and private full text kept for a bounded window.

## 4. The LOWs

1. **`candidate_id` includes the connection or account id**, since Gmail message ids are per mailbox: a digest of the connection id, the masthead and the message id.
2. **How a quote is matched.** Quotes come from the **visible text** of the converted Markdown (the text a reader sees: not link URLs, not image sources, not comments or hidden text). Both sides are normalised the same way before matching: NFKC, removal of NUL and format characters, whitespace runs collapsed to one space, curly quotes and apostrophes straightened, dashes unified. The match is a **case-sensitive substring** of the normalised text. A quote not found is a dropped sentence.
3. **What the outside-claim checker detects, said honestly.** It detects **numbers, dates, proper names (capitalised runs) and URLs that do not appear in a cited quote.** It **does not detect** paraphrase drift, a changed emphasis, an implied claim or a causal link the source did not make. Those are caught by the human pass (SOW-21), which is the backstop; the checker is a floor, not a proof of fidelity.
4. **Retention of the Broker's raw messages** follows **the same window** as the candidates: a raw message is not kept longer than the candidate it produced (asked of zeoconnect, who holds it).
5. **The gate for Rasa's HubSpot body.** The same verb as Kit, **`gate email`** (SOW-24), with a **Rasa profile** that names the HubSpot template's allowed structure; the template supplies the look. **Until `gate email` is built, the Rasa body is gated as issue 1 was**: GATE-1 on the Markdown, the site's own scorers, the link and title checks, recorded in a `GATE.md`, marked a manual gate.

## 5. What changes in v0

| v0 | v1 |
|---|---|
| any candidate may be picked | a candidate with an unverified sender is not picked (slice 1) |
| the deadline is re-checked on its primary page | the operator confirms it in the preview (slice 1); a later fetcher has the listed rules and an owner |
| q55 and q56 open | q55 settled for slice 1 by the deterministic floor; q56 stays the operator's, with the council's default stated |
| `candidate_id`: masthead and message id | adds the connection or account id |
| quote matching unspecified | specified (section 4, item 2) |
