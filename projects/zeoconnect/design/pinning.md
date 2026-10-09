# Pinning: what another party may pin to, and how it is announced

**Basis:** #722 external adviser note 11 Q3 (comment 6073620384, 2026-10-09).
This round's Broker contract pin moved twice before it merged, and three peers
each spent a verification on a hash that then moved.

## The rule

- **A pin is announced only from the merge commit**, as three facts: the
  commit, the file's path, and the sha256 of that file's raw bytes at that
  commit (lowercase hex, no canonicalisation). The byte count may be added.
- **Anything earlier is a candidate.** A hash read from an unmerged branch is
  stated as "candidate `<hash>` at `<branch head>`", never as "frozen" or
  "pinned".
- **It covers anything another party pins to,** not only contracts:
  - schemas;
  - venue packets;
  - receipt digests;
  - the pointer index.
- **Whether the rule applies org-wide is not this seat's to decide.** The
  adviser recommends it, but it is a governance change, adopted by the operator
  or in the governance stream's doctrine. This repository applies it now to what
  it publishes.

## The check

`scripts/check_pin.py` reads the file at the named commit with `git show` and
recomputes its sha256. It refuses:
- an unknown commit;
- a missing file;
- a different hash or byte count;
- with `--require-merge`, a commit that is not a merge commit on `main`.

```
uv run python scripts/check_pin.py --require-merge \
  --commit <merge sha> --path <file> --sha256 <hex> [--bytes N]
make pin-check        # every pin in docs/contract/pins.json
```

**`make pin-check` is separate from `make verify` on purpose.** The check needs
the pinned commit in the local history. A shallow clone, or a source tree
without `.git` (for example a venue packet's checkout), would fail it for want
of history, not because a pin is wrong. `make verify` must pass in those trees
too. The check's own tests run in `make verify`, against a temporary repository.

## Current pins

| Name | Merge commit | Path | sha256 | Bytes |
|---|---|---|---|---|
| Broker contract 1.0.0 | `be728ba7888bff908c0a034375a9b5c8aea2973f` (#35) | `docs/contract/broker-contract-v1.md` | `39e97d170941c4fba95f018b3943715fc0b7aa916211e1c1b28582e52366b2c0` | 23370 |
| Broker contract 1.1.0 | `40fd33ff73d4c84a54fefe670e023b6ffaa4e8c3` (#48) | `docs/contract/broker-contract-v1.md` | `bb840e8f71926cd44336266f2b4d996832759466137119d02638b67c9442fde0` | 27028 |
| Broker contract 1.2.0 | `31da8bdac92031afb1d7900587032f852c63d7ac` (#56) | `docs/contract/broker-contract-v1.md` | `d2be49013cf807c5d2c0747a152d70174483ca981bd4e41618c1daa4e9185943` | 44588 |

The file at the merge commit is byte-identical to the file at the branch commit
announced before the merge (`2475934682ca07d480aa16946b3f3d6647255f6f`).
Likewise, 1.1.0 at #48's merge commit is byte-identical to the candidate announced at
`3ee9b0d1`, and 1.2.0 at #56's merge commit is byte-identical to the candidate announced at
`d1aefb24`.
