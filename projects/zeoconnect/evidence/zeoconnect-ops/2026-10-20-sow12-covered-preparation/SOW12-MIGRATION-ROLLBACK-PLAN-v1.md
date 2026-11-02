sow: zeoconnect-ops-SOW-12

# SOW-12: migration and rollback plan against the ACTUAL installed state (v1, PLAN; nothing installed, nothing switched)

Written 2026-10-20 under the delivered coverage (existing issued SOW-12, 4489 B, sha256 5ad698cdd75bf172da578268f15dfa154571b03d457eff11424bada68e308d08; scope: Org-owned ops scripts and evidence). Deadline: BEFORE 2026-10-26; the code refuses from 2026-10-27T00:00Z (build.py INTERIM_EXPIRES, read at gold main); no extension, no unsigned acceptance. No key, secret, address or token appears here.

## 1. Actual installed state (read from the consumer, 2026-10-20)
- Producer: launchd job ac.zeo.zeoconnect.web-release-build (every 300 s) running `zeoconnect-web-consumer build`: it builds gold main's head into ~/.local/share/zeoconnect-consumer/feed/NNNNNN-<sha12>/ with release.json, SHA256SUMS, requirements.txt and the wheel; source field says 'interim hash-pinned local build (expires 2026-10-26)'.
- Consumer: job ac.zeo.zeoconnect.web-consumer (every 300 s), `run`, source class LocalBuildSource (app/consumer/build.py) over that feed; the running code is zeoconnect 0.1.10 in installed/.venv (the reinstall v5 and reload check wait for the Architect's page).
- The ReleaseSource interface (app/consumer/source.py) is the one seam: `releases() -> list[SignedRelease | Malformed]` and `is_descendant(base, head)`; accept() (artifact, migration, descendant, generation checks) stays unchanged after a source verifies a signature.
- Replay state: highest_sequence from state/intents and state/receipts (global, monotonic); the superset migrations rule and the migrations hold are unchanged by a new source.
- Both interim paths refuse from 2026-10-27T00:00Z (the builder raises BuildError; LocalBuildSource.releases raises Held). A live deployment is NOT stopped by a feed outage.

## 2. What must exist before any switch (owners, none invented here)
1. Pomar: the PRODUCER writing the signed entries (Go framing and parser), registered under a real FEED-purpose signer. Owner: pomar.
2. The agreed header schema and the key_id syntax (proposed ^[a-z0-9][a-z0-9._-]{0,63}$ on 2026-10-20 to Pomar; not yet agreed). Owner: pomar with the council.
3. The protected trust reference: registered FEED-purpose public key allowlist, root path, reader grants, revocation generation, clock-skew value. Owner: the trust owners and the Architect (not ops, not pomar).
4. The consumer module app/consumer/pomar_source.py + tests in zeoconnect (a ReleaseSource that verifies the framing and signature, then returns SignedRelease for accept()). Owner: ops contribution to zeoconnect-maintainer, council review. COVERAGE GAP asked 2026-10-20 (zc-ops-sow12-coverage-received-scope-gap-20261020): the delivered scope does not include a zeoconnect product path.
5. A feed location the consumer can read (pull path and credential) by the supported route; no key in .env.
6. The reviewed reinstall of the consumer code (consumer_reinstall_v5 then consumer_reload_check_v3) so the installed consumer has the module.

## 3. Switch sequence (each step a separate reviewed, attended act; HELD if any prerequisite is missing)
S1. Producer dry run by pomar into an isolated feed directory; ops verifies entries with the REFERENCE verifier (pomar-feed-qualification/) and the module's tests: accepted case, refusal cases, replay, equivocation.
S2. Install the module through the reinstall path under the existing exclusion hold (the CD hold verb), one pass observed.
S3. Add the Pomar source NEXT TO the interim source (not instead): the consumer reads both; a release must come from a source that verifies; the interim builder stays until S5.
S4. One accepted signed pass AND one refused-case pass observed in logs/consumer.log with receipts naming the feed, signature, artifact, source and consumer identities.
S5. Switch off ac.zeo.zeoconnect.web-release-build (launchctl bootout) only after S4; record the exact builder selection.
S6. Readback: the next release deploys from the signed feed; safe failure behaviour proven (producer unavailable: deploys nothing, no fallback to unsigned or the interim builder after 2026-10-26).

## 4. Rollback (monotonic safety preserved; the interim producer is NEVER silently reinstated after expiry)
- Before 2026-10-27T00:00Z: S3 to interim-only is the rollback: remove the Pomar source from the consumer's source list (reviewed reinstall of the previous configuration); the highest_sequence state is never lowered; a sequence already deployed is not re-offered.
- After 2026-10-27T00:00Z: there is NO rollback to the interim builder (the code refuses). A failed switch is a named HOLD: the live release keeps serving, no new deployment happens, the Architect is told.
- A signature, key or trust failure NEVER lowers the global highest_sequence or the descendant check; per-(domain,key_id,sequence) seen-state supplements them.

## 5. Named holds if not done by 2026-10-25
Each missing prerequisite in section 2 is reported to the Architect by 2026-10-22 with its owner; if 1, 3 or 5 are not available the outcome is the explicit HELD 'signed producer or trust unavailable', not a fabricated switch.

## 6. Qualification
Reference vectors (23 cases, run against pomar_framing_reference.py with throwaway keys; framing/signature/bounds/closed header/key_id/trust-unreadable HOLD/domain separation) are in scripts/zeoconnect-ops/pomar-feed-qualification/. They are REFERENCE, not the installed consumer. Cases that depend on the header FIELD semantics (expiry, target, sequence replay and equivocation state) wait for the frozen schema.
