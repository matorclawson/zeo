---
sow: kit-marketing
n: 1
schema_rev: 17
project: zeocore
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
done_when: Clear acceptance criteria established
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator directive 2026-09-07
---

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** DESIGN

# Kit marketing integration and inherited review corrections

Operator directive: add the same marketing operations for kit.com, acknowledge PR53 merge, and act on the new reviewer feedback. Principal zcp3 continues under the Operator's explicit implementation/integration delegation. Same principal session branch/worktree; no extra local Zeocore branches.

## Ground and decision

PR53 is MERGED at 8019154c3e3d911a1736df077fa98d3022f7840d, whose tree equals reviewed d99a2e89. Both main and the clean principal session were fast-forwarded to it. Operator approval preceded the returned independent Steward review; recorded as sequence of events, not retroactive independent approval. PR616 governance also merged.

Kit is a second first-class marketing provider using its own integrations/kit leaf, kit.marketing service/entry point and explicit tools/builtin/kit capability registration. The stable capability framework, effect declarations and host admission boundary are shared; provider payloads, IDs and policy remain separate. No HubSpot import in Kit and no parallel registry. tools/builtin promotion was already recorded in hubspot-marketing SOW04 under delegated authority; its sunset watch is owned by Principal Zeocore in that SOW and the tutorial, next 2026-10-07. A formal org-wide Master ruling is not claimed.

## API ground

Official current https://developers.kit.com/api-reference/v4.json retrieved 2026-09-07, SHA256 a8edeb6df018764cb7b7126185ac9bcf0d9c75bbb3917f2d0665adb4135c5e76. Current API documents broadcast CRUD and stats, sequence CRUD, sequence-email CRUD, subscriber enrollment, tags and segmentation, and subscriber preferences. This is broader than stale search summaries showing only sequence listing. Authentication supports v4 API key or externally managed OAuth bearer, exactly one. No token persistence/refresh or new dependency.

There is no documented per-subscriber sequence removal endpoint in the current schema. Do not invent one or silently substitute global unsubscribe. Pause/delete a sequence and global unsubscribe are distinct explicit operations. Broadcast update prose couples public=true to scheduling while field descriptions and create semantics distinguish web publication from send_at; preserve explicit web-publication authority, document this conflict, and require live validation. Schema also overstates nested filter required fields relative to the documented single-group model; keep the exact upstream evidence and record the choice rather than handwave it away.

## Scope and DoD

Implement Kit broadcast draft/create/read/edit and explicit reviewed send/schedule with digest/render evidence, campaign organization through Kit broadcasts/tags, delivery/link/account metrics, sequence shells and ordered email steps, reviewed activation/pause and existing-subscriber enrollment, marketing subscriber creation with independent consent evidence, unsubscribe, and tag management/membership. Cover the complete supported marketing path through registered Zeocore capabilities and an offline executable host invocation example. Avoid purchases, generic CRM, webhooks and undocumented endpoint guesses.

Drafting must never send or publish to the web. Dynamic tag/segment membership must be explicitly authorized, including complement/all-subscriber selection; no recipient cap or snapshot guarantee. Optional content/template references must not silently pick account defaults for sends. Consent mutation must never repair send failure. Active sequence editing/publishing can have immediate effects: explicit confirmation, reviewed aggregate definition and host-approved render evidence are required. Pagination exposes incompleteness, no arbitrary next URLs or automatic retries. API acceptance is not delivery; provider commitments outlive credentials. Endpoints unsupported by the provider remain explicit capability limitations, not implemented by broader substitutes.

Apply HubSpot N1-N3 in a separate commit before Kit: tolerate only inert optional response settings/decorations while retaining nonempty behavior refusals; allow explicitly reviewed contact-workflow unenrollment despite unrelated graph drift; sanitize malformed publishDate on direct-client errors. Tests must falsify those fixes. N1's proposed broad treatment of any empty object as harmless is not automatically trusted: meaningful empty typed trigger objects remain refused unless semantics establish absence.

Deliver a self-contained offline review dossier for the merged HubSpot head, including full repository source/contracts/tests/config, exact base/head and diff, primary API snapshots, finding responses and per-file SHA256 manifest. The inaccessible-reviewer request cannot be satisfied by another GitHub source link alone; provide a local artifact for Operator relay.

Verification: primary-source contract fixture, discriminating behavioral/adversarial tests, all real LLM tool projections, installed entry-point discovery, offline example, make verify, distribution build, normal pre-push hook and hosted checks. No automatic claim of live provider acceptance. File exact-head review issue and dossier; independent review remains a separate normal integration requirement. Keep the existing test portal/recipient request pending; never print credentials.
