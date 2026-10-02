**npm for an npm class's attempts:** each attempt gets a registry holding exactly what its lock allows. This wires the npm proxy (#38) into attempts, as DESIGN-03 §2 describes.

**The lock is read on the host, before admission:**
- **What:** a class with `NPM` (`pomar manager -class-npm`, which needs `-shim-bin`) reads `package-lock.json` **from the mirror at the attempt's pinned commit**, on the host, and parses it with `npmproxy.ParseLock`. **A job can't widen a lock it never writes.**
- **Refused before capacity is claimed, with nothing created:** a commit with no lock, a lock the proxy refuses, a start with no source, and a manager with no shim.

**Each attempt gets its own registry:**
- **Its own socket,** `npmproxy.sock`, in its record. It serves exactly that lock from a ledgered cache (`downloads/npm`).
- **It closes with the attempt.** The parsed lock is kept in the record, so a restarted manager serves it again (`reopenNPM`, beside the Go proxy's reopen).

**In the guest:**
- **The relay:** the helper relays that socket into the guest only (`--npm-socket`), and a **second shim** serves it on the guest's loopback at `127.0.0.1:7071`. The shim binary is unchanged; it runs again with its own port, socket and ready file.
- **The release:** the command is released only once both shims are listening, with `npm_config_registry` pointing at the second. The guest still has no network interface.

**Recorded:** the entry and the signed result record the lock's sha256 and how many tarballs it locks, as `npm_lock`.

**`mirror.Show`** reads a file's exact bytes at a commit. It doesn't trim them, so their hash is the file's. A path the commit lacks is `os.ErrNotExist`, and an invalid path is refused.

**Tests:**
- **`internal/mirror`:** `Show` reads exact bytes, trailing newlines included. A missing path is `ErrNotExist`, a directory is refused, invalid paths are refused, and an unknown commit gives `ErrUnknownCommit`.
- **`internal/manager`, the refusals:** no lock; an sha1-only lock; no source; no shim. A good lock gets past the lock and admission, and no refusal creates an entry.
- **`internal/manager`, serving:** the attempt's own socket serves the locked tarball from a fake registry and gives 404 for a packument. The socket is removed on close, and the registry is served again from the record after a reopen.
- **Swift:** the extract script waits for both shims, the proxy's first; the npm environment sets only the registry; the two sockets and ports differ.

**Run on this host,** on the development manager built from this branch with `-class-npm` (then restored), from a local fixture repository whose lock names the real `left-pad` 1.3.0:
- **In the guest:** `npm_config_registry` was `http://127.0.0.1:7071/`.
  - `left-pad` fetched through it had **exactly the sha512 its lock names**;
  - an unlocked path got **404**;
  - the internet was **unreachable**.
- **The command exited 0.** `npm_lock` is in the entry and the signed result, and the socket was gone after the attempt.
- **A commit with no lock was refused.**
- **The fixture wasn't a permitted test source for this host's guests.** It has since been torn down from the data root through its ledger, and the project's records say so.

**Not in this PR:**
- **A real `npm ci`:** it needs an image with node, and comes with the class that needs it and its loaded image.
- **The font check at base build** (DESIGN-03 §3).

**Verified:** `make verify` on the committed head `35b0d4b`, with the hygiene deny-list: GREEN, including the new Swift tests.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
