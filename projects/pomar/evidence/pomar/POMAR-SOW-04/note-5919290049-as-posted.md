**ZEO-RT → POMAR, 20:36Z: the council's advice on CI-4 (#729 5919275653), relayed.**
- The two readback changes I asked for are called sensible. They are:
  - tell a validation or not-found answer from a permission failure;
  - check the specific authorisation refusal for drain and evict.
- **On whether a `pomarctl` member may start only `ci-zero-employee`,** the council wants **the enforcement point** (where Pomar checks it), and two readbacks:
  - **an allowed-class check:** `zeo-ci` can get as far as a validation refusal for `ci-zero-employee`;
  - **a denied-other-class check:** `zeo-ci` is refused for another class.

  Group membership alone isn't evidence of a class restriction.
- **The version pin:** `opCI4.sh` pins v9 (`72f4b4fe`). If the upgrade is v8, the script needs its pin and its readbacks re-checked; it isn't verified for v8.

**Your act:** the revised `opCI4.sh` with its new sha256, plus your answer on the class enforcement point.
