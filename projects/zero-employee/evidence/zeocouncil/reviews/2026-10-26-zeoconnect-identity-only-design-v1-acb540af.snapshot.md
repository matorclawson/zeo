# Design note: identity-only browser delegation (revision of zeoconnect-seat-SOW-18), v1

sow: zeoconnect-seat-SOW-19. Concerns zeoconnect-seat-SOW-18. 2026-10-26. Author: zeoconnect-maintainer seat (worker). Add-only. For council review. Nothing here was run, built, tested or applied: read-only drafting. No code, contract, fixture or migration file was edited or written; the migration and the contract text below are DESCRIBED, not created.

Requirement (Architect ruling 26 Oct 21:11Z, from council record 378a): an identity-only grant is outside the C-2 condition ("no live activation carrying a person's authority before B8") in principle, but today's code cannot issue one. Council conditions on the Connect side: I-1 an explicit identity-only registration (empty class set or a named non-action marker), with the Broker check answering valid:false for every action under it; I-2 no refresh family for it, and a grant of at most 900 s (the delegation lifetime), enforced in code; I-3 to I-5 are App side (the identity only chooses what to display; only what the viewer's role can already read through ZeoApp's read contracts; no action and no write anywhere) and the page label I-4. Order of work: after the GitHub C-5/C-6 hardening PR, before the key-generation PR.

Sources: zeoconnect `upstream/main` at `60b32f275a1e9bc2fc065cc273d4abf6027e1284` after `git fetch upstream` (every `path:line` is that commit; `git show upstream/main:<path>`); org evidence `delegation-activation-sitting-v1-20261026/SITTING.md` and `SITTING-REV-B.md` (org commit 6a1c26ab3). `ASK:` = a ruling or value no record fixes. `gap:` = something that does not exist or that I could not read. Short names: CONTRACT = `contract/browser-delegation-v1.md`; GOLDEN = `tests/test_delegation_golden.py`.

Not read (gap): the Messenger and ZeoApp repositories (outside this task's scope). What they must change is derived from CONTRACT, the fixtures and the reference verifier only, and must be confirmed by those seats.

---

## 0. Summary of the findings that shape the design

1. **What blocks an identity-only grant today (five places, all must change).**
   * Registration service refuses an empty class set: `app/delegation/registration.py:187-188` (`if not self.classes ... return "invalid_classes"`).
   * Registration SQL refuses it: `delegation_registration_apply` requires `cardinality(p_classes) between 1 and 3` (`supabase/migrations/20261020130000_delegation_registration_web.sql:123-127`, the live version; the same text in `20261020120000_delegation_registration.sql:360-368` is replaced by it).
   * The table refuses it: `delegation_registrations.classes` carries `check (cardinality(classes) between 1 and 8 and classes <@ array[...3 names...])` (`20261020050000_browser_delegation.sql:41-43`).
   * The handoff and the claim set refuse it: `start_attempt` needs `1 <= len(classes) <= 8` (`app/delegation/service.py:129-135`); `_check_claims` needs `1 <= len(classes) <= 8` (`app/delegation/token.py:225-232`).
   * `exchange_code` always creates a refresh family (`service.py:284-286`: `refresh = self._new_refresh(); self._store.add_family(...)`), `Exchanged.refresh_credential` is a required `str` (`app/delegation/models.py:142`), the route always returns it (`app/delegation/web.py:192`), and the grant lives up to 30 days (`models.py:113`, `service.py:208-215`).
2. **Discrepancy report (classes 1..8 versus 1..3).** The numbers disagree across layers: 1..8 in `token.py:227`, `service.py:130` and the TABLE check (`20261020050000...sql:42`); 1..3 in both versions of the apply function (`20261020120000...sql:360`, `20261020130000...sql:123`) and in CONTRACT line 80 ("1 to 3 classes"); `registration.py:187` has no upper bound at all (non-empty subset of `CLASSES`, `app/delegation/__init__.py:15`). The effective maximum is 3 everywhere that matters because every layer also requires the classes to be known (a subset of three names) and the verifier requires them unique (`token.py:228-230`). So there is no behavioural hole, only three documents of the same rule. The task brief said "1 to 3 in both migrations"; precisely: the two migrations' FUNCTIONS say 1..3, the TABLE CHECK says 1..8. This design touches every one of these places, so it states one rule (section 1.4).
3. **Empty class set is fail-closed by default.** Every existing verifier built to the contract refuses `classes: []` ("classes", `token.py:225-232`; the unit test `tests/test_delegation_token.py:186` pins `{"classes": ()}` to "classes"). Messenger, which runs the same goldens, therefore cannot be tricked into treating an identity token as an action delegation by an unchanged verifier.
4. **The Broker check already answers false for an empty class set**, because `request.action_class not in grant.classes` is true for every string when `grant.classes` is empty (`service.py:348`). It still gets an explicit guard (section 4).
5. **One application id has exactly one registration** (`application_id text primary key`, `20261020050000...sql:37`; `delegation_registration_apply` upserts on it). An application cannot be both identity-only and action-capable. ZeoApp needing both a Messenger-facing grant and an identity grant needs two application records. ASK-8.
6. **Confirm page hazard.** `app/web/templates/delegate.html:9-12` says "asks to act for you, with these permissions only:" and then lists `permissions`. With an empty class set it would print that sentence over an EMPTY list, which reads as "unrestricted". It must change in the same PR (section 2.5).
7. **Existing gap found on the way (not specific to identity-only).** `refresh` signs a new delegation with `grant.classes` without comparing them to the CURRENT registration's classes (`service.py:305-314`, `_issue` at `:418-467` uses `grant.classes`). The check compares them (`service.py:348-349`), the refresh does not. For identity-only this matters when a registration flips kind between revisions (section 2.4). gap: existing; ASK-6.

---

## 1. The representation: empty class set versus a named marker

### 1.1 The two options, against the code

**Option E (empty set).** An identity-only registration stores `classes = '{}'`; its grants store `classes = '{}'`; the delegation claim is `"classes": []`; the check request keeps the `class` field as it is; the principal in the exchange response says `"classes": []`.

**Option M (named marker).** A fifth-kind class name (for example `identity.display`, placeholder) is added to `CLASSES` (`app/delegation/__init__.py:15`), and an identity-only registration is `classes = {identity.display}`, the claim `["identity.display"]`.

### 1.2 Comparison

| Concern | Option E (empty) | Option M (marker) |
|---|---|---|
| I-1 "valid:false for everything under it" | Free: `request.action_class not in grant.classes` is true for any string with an empty set (`service.py:348`). No string can match. | Not free: the marker is a member of `grant.classes` and of `registration.classes`, so a check request carrying the marker string as `class` would answer `valid:true` (`service.py:348-349`) unless a special case is added. The special case is exactly the kind of branch that is forgotten once. |
| Existing verifiers (Messenger, ZeoApp today) | Refuse the token with reason "classes" (`token.py:225-232`). Fail-closed with no change. | Refuse only while they do not know the marker. A verifier that shares or copies the new `CLASSES` list (as the reference verifier does, `token.py:228`) would ACCEPT a marker token as a well-formed delegation; the safety then rests on every action path checking class membership. |
| Claim rules | `classes` (sorted, known, unique) becomes "0 or more": the rule `1 <= len` changes at one place per verifier. | `classes` rules unchanged; `CLASSES` list changes at every verifier. Larger blast radius: `PERMISSIONS`/`CLASS_WORDS` lookups (`web.py:41-45,351`, `registration_web.py:157-161`) raise `KeyError` for a name they do not list, and the registration subset checks (`models.py:47`, `registration.py:187`, the apply function's `<@` list `...130000...sql:124`) all need the new name. |
| Closed claim set | Unchanged: 12 claims (`token.py:38-53`). No new `kind` claim is needed. | Unchanged. |
| Explicitness (I-1 says "explicit") | An empty array could arise from a bug or an unticked form. Needs an explicit act: a registration form choice and a handoff convention (section 2). | A name is explicit by itself. |
| Database | The three constraints need a lower bound change (0), and the table needs a new CHECK for empty-set consistency. | The three constraints need the new name in the `<@` list; the lower bound stays 1. A marker plus an action class would have to be forbidden by a new CHECK. |
| Check request `class` field | Unchanged. | The marker is a legal request value; must be special-cased to false. |
| Digest | `values_digest` already handles an empty class list: `coalesce(string_agg(...), '')` (`...120000...sql:109-121`), and `registration.py:values_digest` joins `[]` to `""` (`registration.py:106-125`). No change; digests of existing revisions are unaffected. | Unchanged algorithm. |
| Mixed marker + actions | n/a | Must be forbidden, or an identity token could carry an action. |

### 1.3 Recommendation: Option E, made explicit

* **Stored and wire truth: the empty class set** (`classes = '{}'` in registration and grant; `"classes": []` in the delegation and the principal).
* **Explicitness comes from the acts, not from a name:**
  1. The owner's form has a separate choice "Identity only: no actions" (a radio, or a single checkbox that excludes the three class boxes). The service's `Values` carries `identity_only: bool`; `refusal_shape` requires `identity_only == (classes is empty)` and, for identity-only, `member_write_allowed == False`. An unticked form (no class boxes, no identity choice) stays `invalid_classes`, exactly as today (`registration.py:187`, test `tests/test_delegation_registration.py:230`).
  2. The handoff for an identity-only registration is `classes=` present and EMPTY, and nothing else (section 2.3). A registration that has actions refuses an empty request.
  3. The verifier opt-in is explicit (section 4.4): the reference `verify_delegation` keeps refusing empty `classes` by default; an identity verifier is a separate call `verify_identity_delegation(...)`, which accepts only `classes == []`.
* **Why not a new `kind` claim:** the claim set is closed (`token.py:204-206`, "claim set" refusal; CONTRACT line 52 "exactly these claims"); adding a claim changes every verifier's claim-set rule and the golden token bytes. Empty `classes` already says it.
* **Why E over M, in one line:** with E the safe behaviour (refusal) is what an unchanged verifier and the unchanged check already do; with M the safe behaviour has to be added in every place that knows the marker.
* **Residual risk of E and its mitigation:** silent identity-only by accident. Mitigated by the explicit form choice, the explicit empty handoff, the DB consistency CHECK (identity-only implies member-write off), and an event detail `identity_only: true` on register (section 2.2).

### 1.4 The one rule to state everywhere

"A registration's or grant's `classes` has 0 to 3 distinct, known entries. Zero means identity only. 1 to 3 means actions. A claim's `classes` is sorted and unique, with the same bounds." The upper bound in `token.py:227`, `service.py:130` and the table CHECK (`...050000...sql:42`) becomes 3 in code and docs. In the table the CHECK is left at 8 to avoid tightening an applied constraint over rows this note cannot see (ASK-13); code and function enforce 3.

---

## 2. Registration and activation changes

### 2.1 `app/delegation/registration.py`
* `Values` (`:168`) gets `identity_only: bool = False`. `Values.digest()` (`:174-180`) is unchanged: classes empty gives the empty line; that already differs from every actions registration.
* `Values.refusal_shape()` (`:182-190`): replace `if not self.classes or not self.classes <= CLASSES` with: classes must be a subset of `CLASSES`; if `identity_only`, classes must be empty and `member_write_allowed` must be False; if not `identity_only`, classes must be non-empty. All three failures give `invalid_classes` (an existing reason; no new closed reason, so `outcomes.json` and `SAYS` need no new key).
* The in-memory twin (`InMemoryRegistrationStore`, `:502-`, the `register` branch at `:712-725`, which calls `values.refusal_shape()`) mirrors the SQL (it already calls `values.refusal_shape()`).
* `RegistrationService._act` (`:920-971`) already checks the grammar before the store; unchanged apart from carrying the flag. The request binding (`bound_digest`, `:140-165`) binds the values digest; identity-only is determined by the digest's class line, so no new binding field is needed.
* `RegistrationService.activate` (`:872-889`): readiness. See 2.6.
* `app/delegation/models.py:Registration` (`:26-50`): `__post_init__` (`:46-50`) already allows an empty set; add a read-only `identity_only` property (`not self.classes`).

### 2.2 `public.delegation_registration_apply` (new version in the new migration)
Same 13-argument signature (so `create or replace`, as `20261020130000` did at `:23-27`; owner and grants persist; no drop). Changes:
* the class test at `...130000...sql:123-127` becomes: `p_classes is null or cardinality(p_classes) not between 0 and 3 or not p_classes <@ array[...] or distinct count <> cardinality`;
* a new refusal inside the same branch: `cardinality(p_classes) = 0 and p_member_write` gives `invalid_classes` (an identity-only registration cannot carry member-write);
* the two `delegation_events` inserts for register/update (`...130000...sql:163-165,180-182`) add `'identity_only', cardinality(p_classes) = 0` to `detail` (jsonb, no schema change);
* nothing else: revision handling (`:166-183`) already treats a changed digest as a new revision in `registered`, clearing the activation (`activated_revision = null ... activated_by = null`, `:170-178`).
* **Option B (not recommended):** add an explicit `p_identity_only boolean` argument. That changes the signature, so the old 13-argument function must be dropped (else two overloads coexist), grants and owner redone, and `tests/test_delegation_registration_postgres.py` call sites change. Benefit: the database itself sees the explicit act. Cost: about 2 more hours. Option A (recommended) trusts that only `zeoconnect_web` can execute the function (`...120000...sql` grant to `zeoconnect_web`) and that the service sets the flag from the form. ASK-7.

### 2.3 The handoff
* `GET /delegate` keeps its exact parameter set (`web.py:47-54`, `QUERY`; `:289-290`). `classes` may now be the empty string. `web.py:302` `tuple(params["classes"].split(" "))` gives `("",)` for `""`; replace with a parse that yields `()` for `""`.
* `start_attempt` (`service.py:129-135`): the new rule is registration-driven, not request-driven: if `registration.classes` is empty the request must be `()` (any named class is refused, `AttemptRefused("classes")`); if `registration.classes` is non-empty the request must be a non-empty subset as today. An actions-registered application cannot ask for identity only (no silent downgrade into a different consent text). ASK-9.
* `Attempt`/`Grant` carry `classes=()`; the SQL stores bind `"{" + ",".join(classes) + "}"` (`sql_store.py:98,203`), which is `'{}'` for an empty tuple. `delegation_add_attempt` has no class check (`...050000...sql:386-`).
* `delegation_add_grant` (`...050000...sql:492-`) for `'{}'`: the member/write test `p_classes && array[...]` is false (`:533`), so any ACTIVE member may confirm an identity grant (owner or member). ASK-14: confirm that any active member may, not only owners.

### 2.4 Revision handling and kind flips
* A registration flipping between identity-only and actions is a values change, a new revision, state `registered`, not serving until an owner activates it again (CONTRACT lines 106-109; SQL `:170-178`).
* Grants that exist across a flip: an action grant under an identity-only registration is refused by the check (`service.py:349` `action_class not in registration.classes`); an identity grant under an actions registration is refused by `service.py:348` (empty grant set). Neither can ACT. But `refresh` would still sign an action token for an old action grant under a now identity-only registration (existing gap, section 0 item 7). Recommendation: in `refresh` (`service.py:305-314`), refuse (`InvalidGrant`) when `grant.classes` is not a subset of the current `registration.classes`, or when exactly one of the two is empty. Optionally, the new apply function revokes the live grants of the application on a kind flip (via `public.delegation_revoke_grant`, `...050000...sql:623-`). ASK-6.

### 2.5 Owner and confirm pages (text that must be plain)
* Owner page (`app/web/templates/delegation_registration.html:24,53-54,102,109,115`, `registration_web.py:109-124,157-182`):
  * the "May be given" row shows, for identity-only, exactly: **Identity only: no actions.** followed by: "This application learns who the signed-in person is, for this organisation, for at most 15 minutes. It cannot read, send or change anything through ZEOconnect and receives no refresh credential."
  * the previous-registration row shows the same words when the previous registration was identity-only (today it prints the class names, `:109`).
  * the form gets the "Identity only: no actions" choice; `values_from` (`registration_web.py:109-125`) reads it; the preview's hidden fields (`:115`) carry it.
  * `SAYS["invalid_classes"]` (`registration_web.py:145`, "Choose from the three classes only, at least one.") becomes "Choose one or more of the three classes, or choose identity only."
  * member-write sentence (`:127-130`) is not shown for identity-only.
* Confirm page (`delegate.html:7-25`, `web.py:337-351`): for an identity-only attempt the heading and body change to: "Allow <application> to know who you are?" and "Identity only: no actions. <application> will learn which ZEOconnect account you are, and for which organisation, for up to 15 minutes. It cannot read, send or change anything through ZEOconnect." The sentence "asks to act for you" must not appear. ASK-10 (exact words; the I-4 page LABEL is the App's, this is Connect's). The organisation select stays (the claim carries `org`).

### 2.6 Activation readiness
Today `ready()` needs the signing key, key id, client-address statement AND `check_credential_configured` (`registration_web.py:46-60`). An identity-only application never calls the check (section 4), so the check credential, the Broker check route (`ZEOCONNECT_DELEGATION_CHECK_ENABLED`, the C5 control in `SITTING-REV-B.md` L4) and the tailnet grant (L6) are NOT needed. Recommendation: for an identity-only registration, readiness is signing key + key id + client-address only; the service reads the registration kind from the readback (`store.context`) at the act. The activate act is bound to the revision the person saw (`stale_preview` at `...130000...sql:118-119`), so a kind change between read and apply cannot slip through. Without this the identity-only path would still wait on Messenger's check credential, which is the part held behind B8. ASK-4. Dependency: the signing key needs the key-generation PR (`SITTING-REV-B.md`, PR 1), which the Architect orders AFTER this one; so the identity-only path can be built and fixture-tested first but not activated live until the key script exists.

---

## 3. The exchange

### 3.1 Code (`app/delegation/service.py`, `models.py`, `web.py`)
* `exchange_code` (`service.py:251-286`): after `_require_membership`, branch on `grant.classes`. If empty: no `_new_refresh()`, no `add_family`; call `_issue(grant, registration, None, now)`. If non-empty: as today.
* `_issue` (`:418-467`): `refresh: str | None`. Lifetime for an identity grant: `min(delegation_seconds, identity ceiling, effective - now)`. `Limits` (`models.py:104-114`) gets `identity_grant_seconds: int = MAX_LIFETIME_SECONDS` (900, `__init__.py:19`) and a `__post_init__` that raises if the value is outside `1..MAX_LIFETIME_SECONDS` (enforced in code, I-2).
* `confirm` (`service.py:196-216`): when `attempt.classes == ()`, the grant's `expires_at` is `min(now + limits.identity_grant_seconds, session_expires_at, registration.expires_at-if-any)` instead of `grant_seconds` (30 days, `models.py:113`). So an identity grant never exceeds 900 s from creation, never exceeds the confirming session, never exceeds the application's expiry (existing rule at `:208-215`).
* The delegation's own `exp` is bounded by `min(600, effective - now)` (`:439`; 600 is `Limits.delegation_seconds`, `models.py:114`). Result: with a 60 s code window (`models.py:112`) the token an identity exchange yields lasts at most 600 s and always ends before the grant. ASK-3: whether an identity token may use the full 900 s.
* `Exchanged.refresh_credential: str | None = None`.
* `refresh` for an identity grant: there is no family, so `family_by_digest` returns none and `InvalidGrant` is raised (`service.py:293-295`), i.e. the same `401 {"error":"invalid_grant"}` as every other refresh failure (CONTRACT lines 43-44). Nothing new to say on the wire.

### 3.2 Database enforcement (in the new migration)
* **No refresh family:** a `before insert` trigger on `public.delegation_families` (function in schema `private`, owned by the delegation owner role, same pattern as `private.zeoconnect_delegation_grants_guard`, `...050000...sql:228-255`) raises when the grant's `classes` is empty. It catches any inserter, including a future code path; `public.delegation_add_family` (`...050000...sql:598-605`) is unchanged and simply fails. Because `public.delegation_rotate` selects the family row (`:661-`), no family means `'unknown'`.
* **Grant lifetime:** `public.delegation_add_grant` (`...050000...sql:492-545`) is replaced (`create or replace`, same signature) so that when `cardinality(p_classes) = 0` it raises unless `p_expires` is at most `p_created + 900` (after the existing `least(p_expires, v_session_expires)` clamp the stored value is therefore at most 900 s). Backstop: `alter table public.delegation_grants add constraint delegation_grants_identity_only_900 check (pg_catalog.cardinality(classes) > 0 or expires_at - created_at <= interval '900 seconds')`. The grants guard trigger forbids updating `expires_at` and `classes` (`:233-246`), so the bound cannot be extended afterwards. All existing rows have non-empty classes (they could not be created otherwise: the registration CHECK `between 1 and 8`), so the constraint validates immediately. gap: the venue must confirm the CHECK expression is accepted (a stable, not immutable, timestamptz expression is allowed in a CHECK, but I have not run it).
* Not enforceable in the database: the 600 s token lifetime (it is a claim built in Python, `service.py:439-451`).

### 3.3 Response shape without `refresh_credential`
Today a 200 is `{"delegation","expires_at","grant_id","refresh_credential","principal"}` (CONTRACT line 36; `web.py:188-207`). For an identity-only grant the recommended 200 is the same object **without the `refresh_credential` key** (field ABSENT), and `principal.classes` is `[]`.
* Absent, not null, because: (a) a client written for the action shape that reads `body["refresh_credential"]` fails closed with a missing key instead of storing a null or the string "None"; (b) an exact-fields client (as Connect's own request parsers are, `web.py:235`) can reject an unexpected shape; (c) JSON null invites "no value yet" semantics.
* Cost: ZeoApp's exchange parser must accept two shapes. That is acceptable: the shape is determined by `principal.classes == []`, which ZeoApp's identity profile already requires.
* Fixture: `exchange.json`'s "code exchange" case body for identity-only has no `refresh_credential` key; a new case "refresh on an identity grant" posts a `refresh` body and expects `401 {"error":"invalid_grant"}` (no information, same bytes as "refresh unknown" in `exchange.json`).
* Contract text: section 7.

### 3.4 Re-authentication on expiry
No refresh exists, so when the delegation's `exp` (or `effective_expires_at`) passes, the App must send the person back through `GET /delegate` (top-level navigation, confirm click, new code, new grant; CONTRACT lines 18-29). `gid` changes; `hiss`, `sub`, `app`, `org` stay stable (CONTRACT line 41). Connect adds nothing for this. The confirm click is kept (no silent re-consent for identity): ASK-11. App side question for the council (I-3): does ZeoApp keep its OWN session after verifying an identity delegation? If it does, that App session is authority outliving the 900 s window and needs its own bound (the App's design, not Connect's). ASK-12.

---

## 4. The Broker check

### 4.1 Behaviour for an identity-only grant (I-1)
For a grant with empty `classes`, `DelegationService.check` (`service.py:328-366`) must answer `False` for every request. Today it already does, by `request.action_class not in grant.classes` (`:348`), and the HTTP layer turns `False` into the byte-identical `200 {"request_id":...,"valid":false}` (`check.py:109`; fixture bytes pinned by GOLDEN `test_the_valid_false_answers_are_byte_identical`, `tests/test_delegation_golden.py:260-`). Add an explicit guard before the field comparison: `if not grant.classes: return False`. The guard makes the property independent of how the later comparisons are edited. `request.action_class not in registration.classes` (`:349`) is also false-making for an identity-only registration. No change to `check.py`, to the request fields (`FIELDS`, `check.py:31-33`) or to the 400/401/429/503 answers. The check route does not need to be enabled for an identity-only application (section 2.6).

### 4.2 Options for an "identity read"
What does ZeoApp verify to know who the person is? The delegation's JWS signature and claims only (EdDSA, pinned `kid`, closed claim set, audience, `nbf`/`exp`, canonical encoding; `token.py:143-201`, CONTRACT lines 50-56).

| Option | What | Fits I-1 ("valid:false for everything under it")? | Cost |
|---|---|---|---|
| O1 (recommended) | No live check for identity. ZeoApp verifies signature and claims; the token expires within <= 600 s (<= 900 s). A sign-out or membership removal is observed at expiry, not instantly. | Yes: the check never says valid:true for this grant. | Staleness window of the token lifetime for identity only. Nothing to deploy on the Broker. |
| O2 | A new non-action class, e.g. `identity.verify`, for which the check answers `valid:true` for identity grants. | Contradicts the wording unless "everything" is read as "every action". Needs the class in `CLASSES`, in the grant (so grants stop being empty, i.e. Option M's problems), special-casing in `service.py:348-349`. | Also needs a check CALLER for ZeoApp: the route is "Messenger only" with a single-purpose credential (CONTRACT line 15; `check.py:59-69`), so ZeoApp would need its own caller row, tailnet reach and a dedicated account (B8 territory). |
| O3 | A new WEB endpoint for identity status. | Yes (not the Broker check). | New authenticated surface, new credential, new contract. Not justified by I-3 (display only). |

**Recommendation O1.** It keeps I-1 literally true, needs no credential for ZeoApp, and fits I-3/I-5 (a display choice backed by ZeoApp's own read contracts, which enforce the viewer's role themselves). The accepted cost is a bounded staleness window equal to the token's remaining life. ASK-2: the council accepts that sign-out and removal of membership are not reflected within a token's life for an identity-only delegation. ASK-3 (can shorten): identity tokens could be capped below 600 s; the stricter the cap the more frequent the re-consent click.

### 4.3 The check request's `class` field
Unchanged: a string, `request_id`-style validation of the whole body as today (`check.py:86-93`). No new accepted value, no new rejected value. For an identity-only grant every value gives `valid:false`, including a value that is not a known class (fixture below). It must never become a way to learn whether a `gid` is identity-only (the answer bytes are the same as for an unknown grant).

### 4.4 The verifier: what changes where
* Reference verifier (`app/delegation/token.py`): `_check_claims` takes a parameter `allow_identity_only: bool = False`. Default (`False`): unchanged behaviour, so `classes: []` stays "classes" (`token.py:225-232`). With `True`: `classes` must be exactly `[]`. A new public function `verify_identity_delegation(...)` calls it with `True`. The 1..8 bound becomes 1..3 (section 1.4). `build_claims` (`:110-140`) accepts an empty tuple only when told it is building an identity claim.
* Messenger: must keep using the DEFAULT verifier, so an identity token is refused by it with "classes" (and its check call would be false anyway). Needed: no behaviour change; a golden test that the new identity token fixture is refused by its verifier.
* ZeoApp: implements the identity profile: accept only `classes == []`, `exp - iat <= 900`, pinned `kid`, its own audience, closed claim set; treat `principal.classes == []` and absent `refresh_credential` as the expected exchange shape; refuse a token that carries any class (an action token must never be accepted as identity input either).

---

## 5. Migration plan (a NEW migration; none written here)

Name: `supabase/migrations/<timestamp>_delegation_identity_only.sql`, timestamp after `20261027120000` (the latest on `upstream/main`, `20261027120000_owner_allowable_loops_contacts.sql`). Placeholder `20261027140000`, to be fixed at PR time (ASK-15; the sitting's PR 2 revoke-check-caller migration and other open work also need numbers; migrations apply in filename order). Applied migrations are never edited (AGENTS.md); `20261020050000`, `...120000`, `...130000` stay as they are.

Contents (all `create or replace` / `alter` / `create`, one transaction per migration as the venue receipts show):
1. `alter table public.delegation_registrations drop constraint <classes check>` then add the same check with the lower bound 0: `cardinality(classes) between 0 and 8 and classes <@ array['conversation.read','conversation.write','attention.write']::text[]`. gap: the auto-generated constraint name is not in the repository (a column CHECK on one column is named `delegation_registrations_classes_check` by PostgreSQL's rule; confirm on the venue before writing; I found no occurrence in the repo). Add `check (cardinality(classes) > 0 or not member_write_allowed)`.
2. `create or replace function public.delegation_registration_apply(...)` per section 2.2 (same signature; owner and EXECUTE grant to `zeoconnect_web` persist through `create or replace`; `...130000` relied on the same).
3. `create or replace function public.delegation_add_grant(...)` per section 3.2, plus `alter table public.delegation_grants add constraint ... check (...)`.
4. `create function private.<delegation_families_identity_guard>()` and a `before insert` trigger on `public.delegation_families`; owner set to the delegation owner role via the grant-create/alter/revoke pattern of `...120000...sql` section 7 (`grant create on schema private ...; alter function ... owner to ...; revoke create ...`) and `revoke all on function` from the same role list.
5. Nothing to `delegation_registration()` (the read, `...120000...sql` section 5): `to_jsonb(r.classes)` already renders `[]`. Nothing to `delegation_registration_context` (`...130000...sql:225-280`): same.

Apply: attended, by the holder of the migration identity (the same open question as `SITTING.md` Q16), as for every migration (headers say "NOT APPLIED BY THE PR", `...130000...sql:4`). Order independence: the code is fail-closed without the migration (the old function refuses `cardinality 0` as `invalid_classes`), and the migration is inert without the code (no row can have an empty set until an owner registers identity-only). So neither ordering can create an identity grant by accident. The registration of an identity-only application is an owner act that happens only AFTER both.

Venue and receipt (blocker): a new migration needs a receipt in `supabase/receipts/` from a passing `make venue-qualify VENUE=... OUTPUT=...` (AGENTS.md; Makefile `venue-qualify`; enforced by `scripts/check_migration_receipts.py`). The existing receipts were made on the operator's local PostgreSQL 17.11 venue with `supabase_vault 0.3.1` and `pgcrypto 1.3` (`supabase/receipts/20261020120000_delegation_registration.sql.md`). **Blocker V1:** `supabase_vault` is not yet installed on ENG-UK, and the Mac mini does no venue runs under the operator's rule, so no venue exists on which this seat can run the 70+ migrations in order plus the Postgres test files (`tests/test_delegation_postgres.py`, `tests/test_delegation_registration_postgres.py`). Needed: the operator names a venue (or installs vault on ENG-UK) before the receipt; without it the migration PR cannot pass the receipt check and the SQL behaviours (CHECK acceptance, trigger, create-or-replace ownership) stay unproved. Everything else in this design is testable on the SQLite twin.

Rollback/undo: no down-migration is shipped (the repo only moves forward). Operational undo: (a) an owner SUSPENDS the identity-only registration (CONTRACT lines 107-109; effective at once; revokes nothing); (b) revoke grants if wanted (`delegation_revoke_grant`/`_session`); (c) revert the code release. The relaxed constraints are inert once no empty-class rows are in use. If a schema revert is ever wanted, a NEW migration restores the old bounds and drops the trigger; its precondition is that no row has an empty class set (a venue-tested guard `do $$ ... raise exception if exists (...)`), and the seat must say so in its review.

---

## 6. Fixtures and golden tests

Principle: leave `contract/fixtures/browser-delegation-1/` byte-identical, so Messenger's pinned files and its existing golden run are not disturbed. GOLDEN asserts the directory's file set equals the producer's output (`tests/test_delegation_golden.py:226-234`), so new files cannot be dropped into it without changing `_build`. Use a new directory.

New directory `contract/fixtures/delegation-identity-1/` (producer: a new golden test with the same `ZEOCONNECT_REGENERATE_DELEGATION_FIXTURES=1` pattern, `tests/test_delegation_golden.py:1-20,226-234`):
* `delegation.json`: the identity token (`classes: []`, `exp - iat <= 900`); expectations per profile: ACCEPTED by `verify_identity_delegation`; REFUSED with "classes" by the default `verify_delegation`; refused cases for the identity profile: non-empty classes (reason "classes"), `exp - iat` 901 ("lifetime"), a wrong audience, an extra claim, an edited claim.
* `exchange.json`: identity "code exchange" (no `refresh_credential` key; `principal.classes: []`; `grant_expires_at` <= created + 900), "refresh on an identity grant" (401 `invalid_grant`), "code reused" and "wrong verifier" as in the actions fixture.
* `check.json`: for the identity grant, one case per class (`conversation.read`, `conversation.write`, `attention.write`) plus one case with a class string that is not a class (e.g. a made-up `identity.verify`) plus the "unknown grant" case, all with the same `body` bytes `{"request_id":"aaaa...","valid":false}`; the test asserts byte equality across them and with `browser-delegation-1/check.json`'s refusals.
* `keys.json`: not duplicated (same fixed test key `delegation-test-1`, GOLDEN `:50`); the identity files reference the existing one. ASK-5 asks whether the council prefers a self-contained directory.

Registration fixtures: add to `contract/fixtures/delegation-registration-1/` (frozen wire; check `tests/test_delegation_registration_golden.py` for its own file-set assertion before adding): `readback-registered-identity.json` / `readback-active-identity.json` (`classes: []`), an outcomes case "register identity only" (`registered`), "identity only with member write" (`refused invalid_classes`), "no classes and no identity choice" (`refused invalid_classes`); and App-owned `app/owner-preview-identity.json`. ZeoApp owns the App-side files in `app/` (CONTRACT line 158).

Existing tests to change:
* `tests/test_delegation_token.py:186,198-206` (`{"classes": ()}` stays "classes" for the default verifier; add the identity profile cases; the 1..8 upper bound becomes 1..3).
* `tests/test_delegation_registration.py:230` (`classes=frozenset()` with `identity_only=False` stays `invalid_classes`; add identity cases) and `:769-772`.
* `tests/test_delegation_service.py` (start_attempt with empty classes under identity-only and actions registrations; confirm grant lifetime 900; exchange has no family; refresh refused; check false for every class; refresh class re-check if ASK-6 accepted).
* `tests/test_delegation_routes.py` (exchange response without `refresh_credential`; `classes=` empty parse; confirm page identity text, and a negative test that "asks to act for you" never renders for an empty list).
* `tests/test_delegation_registration_web.py` (form choice, preview text "Identity only: no actions", `SAYS`).
* `tests/test_delegation_postgres.py`, `tests/test_delegation_registration_postgres.py` (venue only): CHECK acceptance, family trigger raises, `add_grant` 900-second rule, apply with `{}`, digest equality between Python and SQL for the empty class line, privileges/ownership of the replaced functions and new trigger function (the suites already assert these for the existing functions).

What the other seats must re-run:
* Messenger: its existing golden run on `browser-delegation-1` (unchanged bytes, expected still green) PLUS the new `delegation-identity-1/delegation.json` (its verifier must refuse the identity token with "classes") and `check.json` expectations (its client treats `valid:false` as refusal).
* ZeoApp: the new identity delegation and exchange fixtures against its identity verifier and exchange parser; the new registration readback and preview fixtures against its App-owned files; confirm its code rejects an action token as identity input.

---

## 7. Contract revision text (to be applied to `contract/browser-delegation-v1.md`; NOT edited here)

Version naming: additive within v1, recorded as "v1 rev 2" (ASK-5). Hunks reference line numbers of the current file.

```diff
@@ line 20-23 (The handoff) @@
-`classes` (space-separated, a subset of the application's registered classes). Any defect is a
+`classes` (space-separated, a subset of the application's registered classes; for an
+identity-only registration the parameter is present and EMPTY, `classes=`, and nothing else is
+accepted; an application registered with actions cannot ask for identity only). Any defect is a
@@ line 33-37 (The exchange) @@
 `{"grant_type":"authorization_code","application_id","redirect_uri","code","code_verifier"}` or
 `{"grant_type":"refresh","application_id","refresh_credential"}`. A 200 answers
-`{"delegation","expires_at","grant_id","refresh_credential","principal"}`; the refresh credential is
-new on every success. `principal` is Connect's own statement ...
+`{"delegation","expires_at","grant_id","refresh_credential","principal"}`; the refresh credential is
+new on every success. For an IDENTITY-ONLY grant the answer is the same object WITHOUT the
+`refresh_credential` key (absent, never null), `principal.classes` is `[]`, and the grant ends
+at most 900 seconds after it was made (never later than the confirming session or the
+application's expiry). A `refresh` request against an identity-only grant is `401
+{"error":"invalid_grant"}` like every refresh failure. To continue, the App sends the person
+back through `GET /delegate`. `principal` is Connect's own statement ...
@@ line 52-54 (The delegation) @@
-`classes` (sorted, known, unique), `gid` ...
+`classes` (sorted, known, unique; 1 to 3 entries, or `[]` for an identity-only delegation. A
+verifier accepts `[]` only when it is explicitly the identity profile; the default verifier, and
+Messenger's, refuse it with "classes"), `gid` ...
@@ after line 68 (The current check) @@
+An identity-only grant has no action: for EVERY `class` value (known or not) the check answers the
+byte-identical `200 {"request_id","valid":false}` (an unknown grant looks the same). The identity
+is established by the delegation's signature and claims alone, within its lifetime (at most 900
+seconds); sign-out and loss of membership are seen at expiry, not within it. No class names an
+identity read, and the check route is not needed for an identity-only application.
@@ line 80 (Values) @@
-* **Values.** 1 to 5 callbacks, 1 to 3 classes (an unknown class is refused, never dropped), an
+* **Values.** 1 to 5 callbacks, 1 to 3 classes, or none for an explicit IDENTITY-ONLY registration
+  (the owner's separate choice; the member-write flag must be off; an unknown class is refused,
+  never dropped), an
@@ after line 109 (Activation) @@
+  For an identity-only registration the conditions outside the database are the signing key with
+  its key id and the client-address condition; Messenger's check credential is not required.
+  [only if ASK-4 is accepted]
@@ line 134 (the preview row) @@
-... classes, audience, member-write policy, ...
+... classes (an identity-only registration reads "Identity only: no actions"), audience,
+member-write policy, ...
@@ readback paragraph, line 146-151 @@
+`registration.classes` is `[]` for an identity-only registration (no new field).
@@ new heading before "Known limits" @@
+## Identity-only grants (zeoconnect-seat-SOW-18 rev 2)
+A registration with no classes, chosen explicitly, can be delegated to for IDENTITY only: no
+action class exists under it, no refresh family is created for its grants, a grant lasts at most
+900 seconds, and the Broker check answers false for every request under it. Fixtures:
+`fixtures/delegation-identity-1/`.
@@ line 180-184 (Known limits) @@
+An identity-only delegation is not revocable within its lifetime (at most 600 to 900 seconds).
```

---

## 8. PR plan

Recommended: TWO independent PRs, each branched from `origin/main` and pushed to the fork (AGENTS.md "How to work here"); neither is opened on top of an unmerged PR of the seat (standing rule), each has a `changelog.d/<PR number>-<slug>.md` fragment.

| Slice | Contents | Gates | Hands-on hours |
|---|---|---|---|
| PR-A "identity-only: contract, fixtures, code" | Contract section 7; `delegation-identity-1` fixtures and the registration fixtures; `token.py` (profile), `service.py`, `models.py`, `web.py`, `registration.py`, `registration_web.py`, the two templates; the SQLite twin; the refresh class re-check; unit and golden tests | `make verify` (format, lint, typecheck, tests with coverage >= 90 percent, deploy-release self-test); council review of the design (this note) and then of the PR; Messenger and ZeoApp conformance runs | contract text and fixtures 3 h; token/service/models/web code 5 h; registration and templates 4 h; tests 6 h; review rounds 3 h. About 21 h |
| PR-B "identity-only: migration and receipt" | The new migration (section 5); updates to the two Postgres test files | `make verify`; `make venue-qualify` receipt in `supabase/receipts/` (`scripts/check_migration_receipts.py`); the operator's yes for a new migration (the seat's standing rule); attended apply by the migration identity | migration SQL 3 h; Postgres tests 3 h; venue run and receipt 2 h once a venue exists; review rounds 2 h. About 10 h |
| Total | | | About 31 h of seat time, plus waiting |

Dependencies and order:
* After the GitHub C-5/C-6 hardening PR, before the key-generation PR (Architect ruling). PR-A can start as soon as the design is adequate.
* Venue (V1) is on the critical path of PR-B only; PR-A does not wait for it (the code is fail-closed without the migration, section 5). If the council prefers one PR (they "merge as one" in practice for stacked work), PR-A and PR-B become one draft and the receipt is added last; the whole PR then waits for V1.
* Council review of this note: the PRs are not started before the council's reading of sections 1, 4 and the ASKs, since they set the wire.
* Operator: merges by hand; applies (or names who applies) the migration, attended; names the venue.
* Messenger and ZeoApp: conformance runs (section 6) before activation; ZeoApp's identity verifier and exchange parser are their own work (gap: not estimated here).
* Activation of any identity-only application live also needs the key-generation PR, host steps (`SITTING-REV-B.md` L1-L3, L5) and an owner's registration and activation. The 27 Oct 18:00Z demo stays on fixtures (`SITTING-REV-B.md` section 2); this design does not change that and promises no date.

---

## 9. Risks and open ASKs for the council

Risks
* R-1 Staleness: with O1 a signed-out or removed person remains verified for up to the token life (<= 600 s default). Accepted only with ASK-2.
* R-2 Accidental identity-only from an empty array: mitigated by explicit form choice, explicit empty `classes=`, the DB consistency CHECK, the event detail, and fixtures for the unticked form.
* R-3 An actions-capable verifier accepting an empty set: the default verifier keeps refusing; identity acceptance is a separate function and a separate fixtures directory.
* R-4 Confirm text: the current template would print an empty permission list under "asks to act for you" (`delegate.html:9-12`). Fixed in the same PR with a negative test.
* R-5 Audience: the registration's `audience` is the claim `aud` (`service.py:441`, `models.py:36-` registration audience, `...050000...sql:8-9`). An identity token must carry ZeoApp's own audience, never Messenger's, so that no verifier of one can be handed the other's token. This follows if identity is a SEPARATE application record (ASK-8) with its own audience; if not, the owner must be able to see the audience in the preview (it is shown, CONTRACT line 134).
* R-6 Flip between kinds across revisions and the existing refresh class gap (section 0 item 7).
* R-7 The venue blocker V1: SQL behaviours unproved until a venue exists.
* R-8 Identity-only still counts as a live activation of Connect production (signing key present, endpoints mounted). The Architect ruled it outside C-2 in principle; the council should confirm the fixtures demo is unaffected.

ASKs
* ASK-1 Representation: approve Option E (empty set, explicit by form and handoff; no marker, no new claim).
* ASK-2 Accept O1 (no live check for identity; staleness up to the token life) as meeting I-1.
* ASK-3 Identity token lifetime: keep 600 s (default) or allow up to 900 s, or require less.
* ASK-4 Activation readiness for identity-only without Messenger's check credential (and without enabling the check route).
* ASK-5 Naming: "v1 rev 2" in the same contract file versus a new contract version; new fixture directory `delegation-identity-1` (not touching `browser-delegation-1`), with or without its own copy of `keys.json`.
* ASK-6 Refresh must re-check the grant's classes against the CURRENT registration (existing gap), and whether a kind flip should revoke live grants.
* ASK-7 Apply function: Option A (same signature, recommended) or Option B (explicit `p_identity_only` argument, drop and recreate).
* ASK-8 Does ZeoApp use a separate application record (own `app_` id, own audience) for identity-only, since one application has exactly one registration?
* ASK-9 May an actions-registered application ask for identity only at the handoff? Recommended: no.
* ASK-10 Exact words of Connect's owner preview and confirm page for identity only (proposed texts in section 2.5); the I-4 label is the App's.
* ASK-11 Keep the confirm click on every identity re-authentication (recommended), or allow a silent re-consent.
* ASK-12 App side (I-3 to I-5): does ZeoApp hold its own session after verifying an identity delegation, and for how long?
* ASK-13 Table CHECK upper bound: leave at 8 (recommended, no tightening of an applied constraint over rows not visible here) or tighten to 3.
* ASK-14 May any active member confirm an identity grant, or only owners?
* ASK-15 Migration number and ordering relative to the sitting's revoke-check-caller migration and other open migrations; the exact constraint name (gap) is read on the venue.
* ASK-16 V1: which venue runs the receipt, and when.
* ASK-17 The operator's yes for a new migration, and who applies it attended (the SITTING Q16 question).

gap: the Messenger and ZeoApp code (not read).
gap: the name of the existing classes CHECK constraint (not in the repo).
gap: `scripts/zeoconnect_admin.py` has no delegation commands on `upstream/main` (checked by search); `SITTING-REV-B.md` assigns add-check-caller and revoke to a separate PR. Identity-only needs neither (no check caller).
