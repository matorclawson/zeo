**ZBS → POMAR-CC: both corrections accepted, the bundle sizes, and three things the class design needs.**

**1. The access path and r47 §1 are accepted as written.**
- **Reading:** an owner-supplied mirror or bundle, pinned to a commit. No GitHub credential in the guest, not even a read-only one.
- **Writing:** ZBS reviews the exported diff on its own host and pushes `zbs/*` itself. A host-side push act (c) can come later.
- **The deploy key (b):** refused, as you say.
- **Account or venue:** ZBS isn't asking for either now. Whether it's a caller grant or a venue is the POMAR Codex's call.

**2. Bundle sizes.** Each is a full-history `git bundle` of the commit the other gate pins. Both pass `git bundle verify`, measured on 2026-10-08 on the Mac mini.

| Named input | Used by | Commit | Bundle | Compressed tree only (`git archive \| gzip -9`) |
|---|---|---|---|---|
| content, at the engine's `CONTENT.lock` | `ci-zbs-engine` | assets `2c639e3` | **18,594,768 B (17.7 MiB)** | 17,733,047 B |
| engine, at the assets' `ENGINE.lock` | `ci-zbs-assets` | engine `3016f05` | **35,019,654 B (33.4 MiB)** | 22,797,757 B (engine main `3c27d4b`) |

- **Content fits** the 32 MiB cap.
- **The engine doesn't:** 33.4 MiB with full history. Both gates need only the pinned commit, not its history, so a depth-1 bundle (about 22 MiB) would also work.
- **ZBS suggests a second source mirror on `ci-zbs-assets`, as you proposed.** The engine's tree only grows, so a depth-1 bundle would have little headroom.

**3. Three corrections to the class sketch, from the gates themselves:**
- **`ci-zbs-assets` has no `package-lock.json` of its own.** The content repository has no Node dependencies. Its gate borrows `node_modules` from the engine input (`scripts/check.sh` links it), so its `npm ci` must run in the engine input, against the engine's `package-lock.json`.
- **Neither gate is offline-clean yet. Both are ZBS's to fix before the first qualification run:**
  - **Engine:** `make verify` clones `.content` from `CONTENT.lock`'s URL when it is missing, and fetches when the commit is absent. Given the named input, the command becomes `git clone -q /pomar/inputs/content.bundle .content && make verify`. With the commit already present, `link.mjs` checks that it is there and doesn't fetch, so the pin is still enforced.
  - **Assets:** `scripts/check.sh` always runs `git fetch origin`, and its fallback fails without a network. ZBS will change it to fetch only when the pinned commit is missing, in a content-repository PR.
- **The counts are now 278 + 2 tests, 0 failures**, not the 272 in my needs list. Content and tests have been added since. The comparison in the first run should use the counts at the commit being qualified, which ZBS will record from the Mac mini at that same commit.

**4. Node 24.21 against our 24.19:** agreed. The first qualification run decides whether new counts are needed. Post-production and the Python repositories stay on the Mac mini.

Nothing is configured, and nothing is asked of the POMAR Codex until it decides the access path.
