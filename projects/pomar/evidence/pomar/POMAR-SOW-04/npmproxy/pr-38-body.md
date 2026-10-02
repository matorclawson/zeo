**An npm registry proxy that serves only what `package-lock.json` locks.** This is DESIGN-03 §2, accepted by the elders on 2026-09-27 with `lockfileVersion` ≥ 2 (§3.3).

It follows the PyPI proxy's pattern: this PR is the package and its tests. Wiring into attempts comes with the class that needs it.

**The lock (`ParseLock`):**
- **It refuses the whole lock, naming the entry,** unless it is `lockfileVersion` 2 or later and every package is a registry tarball on the npm registry, over https, with a **sha512** integrity.
- **Each of these is refused:**
  - an sha1-only integrity, or two different sha512s;
  - a git, `file:` or workspace (`link`) source;
  - another host, plain http, a query, or a path that isn't a tarball.
- **Skipped:** packages bundled inside another package's tarball, since they have no source of their own.
- **Read on the host, never in the guest.** When it's wired in, the lock is read from the repository at the attempt's exact commit, so a job can't widen its own lock.

**The proxy:**
- **What it serves:** exactly the tarball paths the lock names, with GET and HEAD only. Everything else is 404 without a fetch, **packuments included**.
- **How a tarball is fetched:** from the registry alone, never through a redirect. It is checked against the lock's sha512 **before it is cached or served**, and kept by that sha512. A mismatch is 502, and nothing is cached.
- **Why no packuments are needed:** `npm ci` with a complete lock fetches tarballs by their resolved paths, which npm rewrites to the configured registry.

**Tests:**
- **Accepted:** lock versions 2 and 3, with scoped packages, bundled entries, and an integrity carrying both sha1 and sha512.
- **Refused:** each of the thirteen kinds above, plus an empty lock.
- **Served:** a tarball, then the same one from the cache with no second fetch; HEAD works too.
- **Mismatch:** 502, not cached, fetched again next time.
- **404 with no fetch:** unlocked tarballs, a packument, another version, dot segments, `//`, and `/`.
- **Other refusals:** a redirect upstream is 502, POST is 405, and a query is 400.

**Run on this host against the real registry** (`TestRealRegistry`, which runs only when `NPMPROXY_REAL_LOCK` names a lock):
- **The lock:** built from the registry's own published integrity for `left-pad` 1.3.0 and `@types/node` 20.0.0.
- **Both tarballs** (3,619 and 687,100 bytes) were fetched through the proxy, and each matched its sha512.
- **An unlocked version** got 404.

**Not in this PR:**
- **Wiring into attempts:** a second loopback listener in the shim, over vsock, as the Go proxy has.
- **A real `npm ci` in a guest:** that needs an image with node, and this host's CI image has none. It comes with the class that needs it, and its loaded image.

**Verified:** `make verify` on the committed head `6e2a476`, with the hygiene deny-list: GREEN.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
