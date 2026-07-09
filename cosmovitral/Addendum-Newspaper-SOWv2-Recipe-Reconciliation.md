# Addendum — Newspaper SOW v2 ⇄ Publishing Recipe Reconciliation

**Status:** partial reconciliation from a FRAGMENT of the earlier "Newspaper SOW v2" (visible: out-of-scope list, §21 risk table, changelog). A full merge into a Newspaper SOW v3 requires the complete v2 document. This addendum extends `Publishing-Stack-Decision-Record-Ghost.md`.

## 1. Convergence validation (bank it)
An independent Claude, working the newspaper in depth across two SOW revisions, also chose Ghost, hit the predicted no-custom-fields ceiling (its §3.1), and engineered around it rather than re-platforming. It independently reinvented three of our doctrines: **linter-enforced editorial conventions** (pre-publish weight-tag linter), **fail-closed legal posture** (whitelist-only aggregation, per-source documented basis, quarterly review), and **graceful degradation** (feature-flagged admin-UI injections with raw-JSON fallback). Two independent derivations, one stack, shared doctrine: the decision record stands with added confidence.

## 2. The one conflict, ruled: self-hosted stands (v2 assumed Ghost(Pro))
Self-hosting **strengthens two of v2's own mitigations**:
- *"Custom-fields admin UI breaks after Ghost update"* — on Pro you update on Ghost's schedule and changelog-watch; self-hosted we **pin the version and update deliberately**, testing injection bundles first. Risk drops a category.
- *"PDF storage growth exceeds Ghost(Pro) plan"* — no plan limits self-hosted; keep v2's R2 offload path as media strategy, not a plan-escape.
Consequence: v2's §18 cost summary must be redone under self-hosted economics (VPS + Mailgun volume, no per-site Pro fees).

## 3. Patterns absorbed into the recipe (apply to ALL properties: newspaper, profrod, OpenCLAW Daily)
1. **Newsletter warming:** every fresh Ghost instance holds its newsletter to a small validated list in launch month, ramping gradually. (Deliverability warming was absent from our specs; now recipe-standard.)
2. **House-ads fallback:** an unsold ad slot never renders empty — falls back to promoting a sister product (their Acta Semanal/newsletter promo pattern).
3. **Editorial linters:** the weight-tag pre-publish linter joins the custom-linter doctrine as its editorial tier — conventions enforced by code, not by memory of a handbook.
4. **Plausible analytics with a portable event taxonomy** as recipe default (GDPR-clean, migration path to PostHog/Matomo preserved).
5. **Editorial handbook with screenshots** — same doctrine as "the first production run writes the runbook."
6. **Version-pinning + feature flags for any Ghost-Admin injection**, raw-editing fallback documented.

## 4. Synergy A — their "Option C" share-image generator IS our in-flight build (DO NOW)
v2's WhatsApp/OG share-image risk resolves at "Phase 6, Option C: automated OG generation." That is exactly the **`@sa/image` static render of the card, branded via SEAM's descriptor** — already in flight, with the newspaper already slated as SEAM's brand-agnostic proving fixture. **Ruling:** the newspaper's share images are scoped as a consumer of the tweet-card/@sa/image pipeline — one build, not two; v2's Phase-6 item pulls forward; the "plainer OG until Phase 6" interim risk dies.

## 5. Synergy B — the Última hora aggregator is QuackResearch's sibling (name it, don't merge yet)
v2's aggregator (cron → whitelisted sources → URL-hash dedup → Claude worker → editor review → publish) is the QuackResearch capability shape with RSS/web instead of Gmail. **Ruling:** v2's simple worker proceeds as designed (the newspaper does not wait on QuackVerse — standing rule), but it is registered as a **future QuackTool convergence** so two aggregation pipelines don't live forever. Its cost-alerting ($20/mo Claude budget alarm) and rate-limit discipline (<1 req/s to Admin API) are adopted patterns.
**Portable legal posture:** v2's LFDA framework (whitelist-only, counsel-reviewed per-source basis, quarterly review) is adopted in spirit by OpenCLAW Daily's tweet curation: documented basis, credit-by-design, periodic review.

## 6. Open items needing the FULL v2 document
- True merge → Newspaper SOW v3 on the self-hosted base (single source of truth; two competing SOWs must not persist).
- Unseen sections to reconcile: §1–§20 (data model conventions, cover compositor Options A/B/C, newsletter §11, SEO §13, staging §14.5, failure modes §16, phases/timeline, the wallpaper §3.8, editorial roles §3.2).
- The handover date (still the missing input that sizes urgency).
