# sfx id crosswalk — sting library vs moment triggers

Cross-library id mapping for the sting set: each moment-side trigger name against the
sfx-vault id it addresses.

| Moment trigger | sfx-vault id |
|---|---|
| `reveal-soft` | `sting-glass-tap-01` |
| `reveal-hard` | `sting-brass-hit-02` |
| `transition-swipe` | `sting-air-whoosh-03` |
| `cta-chime` | `sting-bell-clean-01` |
| `error-buzz` | `sting-low-thud-01` |

All five ids sit in the shared sting namespace rather than a per-format namespace, so a
new format wanting `reveal-soft` addresses the same `sting-glass-tap-01` byte rather
than a copy.

`LC_ALL=C` governs comparison of these ids everywhere they are read, per the vault's
byte-wise id discipline.
