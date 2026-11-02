sow: zeoconnect-ops-SOW-12

# SOW-12: ops-side requirements for the Pomar signed feed (v1, proposal for pomar and council; nothing built, nothing run)

Status: PROPOSAL. Written 2026-10-19 from the installed consumer code (zeoconnect 0.1.10, app/consumer/{source,release,engine,build}.py) and the interim feed entries. No key, secret or address appears here.

## 1. What the installed consumer already enforces (the contract Pomar's feed plugs into)
- One interface, `ReleaseSource` (source.py): its docstring names Pomar's feed as the intended implementer. The source verifies signatures and hands over `SignedRelease` (files by name, statement_sha256, Identity). `accept()` then re-derives inventory, byte limits, hashes and hash-pinned dependencies from the bytes themselves.
- Statement schema `zeoconnect-release/1`: repository, commit, version, tag (`v<version>`), sequence >= 1, migrations_sha256, artifacts{name: sha256, bytes}. Another repository, a malformed commit or digest, or a tag/sequence mismatch is refused.
- Replay: `identity.sequence <= highest_sequence` is refused ("a replayed sequence"); a non-descendant of the active commit is refused; a release lacking migrations an older one carries is HELD.
- Malformed entries are refused alone and never hold the consumer.
- Interim builder: `build.py` INTERIM_EXPIRES = 2026-10-27T00:00Z (docstring says "expires 2026-10-26"; the code refuses from the 27th). The deadline in the SOW is BEFORE 2026-10-26 (a day of margin).
- Gap to note: the interim feed entries carry release.json with `artifacts`, `built_at`, `commit`, `migrations` (per-file sha) and SHA256SUMS; whether they carry `repository/version/tag/sequence/migrations_sha256` as `accept()` needs is to be read from a real entry before pomar fixes the envelope (ops will read it, read-only, on request).

## 2. What ops needs from Pomar (to be agreed, not assumed)
1. Envelope: signature over the exact bytes of release.json; artifact bindings by sha256 and bytes; source commit and target (this host class) named inside the signed bytes.
2. Trust root: named signer identity and where the public trust reference lives on the Mac mini; custody and rotation owned by pomar; ops installs only a reference that the owner supplies (no invented key).
3. Monotonic state: the signed sequence feeds the existing `highest_sequence`; the feed must never reuse a sequence for new bytes.
4. Unavailable/expired producer: the consumer holds (deploys nothing), never falls back to unsigned or to the interim builder after 2026-10-26.
5. Feed path/transport: pull location and any credential, supplied by the owner through the supported route (keys handled by ZEOconnect; no key in .env).

## 3. Qualification cases ops will run once an envelope exists (in the isolated venue first)
accepted signed entry; wrong signer; modified release.json; modified artifact; wrong source commit/target; stale/replayed sequence; producer unavailable; producer expired. Each: expected outcome refuse/hold, receipt recorded.

## 4. Migration/rollback plan (ops half)
Install the new source as a consumer change through consumer_reinstall (side-directory plus atomic rename, "v3", still to be written), under the exclusion hold; verify with a pass that reports the signed source; rollback = reinstall of the pinned wheel (as in reinstall v2) and the interim builder stays until the signed pass is proven, with the hold respected. The interim builder is switched off only after one accepted signed deploy-or-no-op pass AND a refused-case pass.

## 5. Owed / open
- Pomar AGREE/AMEND on wire choice B vs A (still unanswered; Architect added the ask to Pomar's baseline).
- Review: council on this memo; independent review of the final source, packet and pins.
- Ops can contribute the consumer-side `ReleaseSource` implementation and tests in zeoconnect if pomar's envelope is fixed and the Architect assigns coverage; ops does not edit product source without that assignment.
