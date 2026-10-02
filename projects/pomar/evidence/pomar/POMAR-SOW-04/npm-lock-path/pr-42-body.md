**An npm class now names the path of its lock in the repository.**

`-class-npm-lock PATH` (`JobClass.NPMLock`) is the `package-lock.json` an npm class reads from the mirror at the attempt's commit. Left empty, the class reads `package-lock.json` at the root, as before.

- **The class names the path, never a start.** A starter can't choose which lock widens the registry.
- **The manager refuses to open** if:
  - a class that doesn't serve npm names a lock path;
  - the path isn't a clean relative path ending in `package-lock.json` (for example, an absolute path, `..`, `./`, `//`, a trailing `/` or a backslash).
- **A commit with no lock at that path is refused** before capacity is claimed, and the refusal names the path.
- **The record shows which lock was used:** the entry and the signed result carry `npm_lock.path`.

**Why:** a named test source keeps its npm fixture in a subdirectory, which is where its owner put it.

**Tests:**
- `TestNPMLockPathIsCheckedAtOpen`: nine bad paths and a path on a class without npm are refused; three good paths open.
- `TestNPMClassReadsItsLockPath`: a lock only at the root is refused when the class names a subdirectory. The subdirectory's lock is read and recorded with its path, and the start gets past the lock.
- **Mutation:** with the path check removed, five of the bad paths are accepted and the test fails. Reading the root lock instead of the class's path fails the second test.
- `make verify` is GREEN on the committed tree (`6277da3`).

🤖 Generated with [Claude Code](https://claude.com/claude-code)
