# location-card

`kind: "location-card"` — the animated replacement for `locationCaption`.

## What it is
A navy plate carrying a location name in uppercase, an optional italic
subtitle, and a brass underscore tick that wipes in as the card settles. It
sits at a small hand-placed tilt, matching the sticker grammar. The richer
successor to the moment-format `locationCaption` field.

## When to use
- Establishing where a scene is ("Prof Rod's Lab", "The Server Room").
- Early in a scene, then let it exit. Not meant to persist all moment.

## Params
| field      | type           | default | notes |
|------------|----------------|---------|-------|
| `location` | `string` (≤80) | —       | the place, shown uppercase |
| `subtitle` | `string?`      | —       | optional italic detail line |

Plus the shared overlay fields. `bottom-left` matches the legacy
`locationCaption` placement most closely.

## Relationship to `locationCaption`
`location-card` is a superset of the moment-format `locationCaption` string
field. `CaptionsDispatcher`'s `location` branch can delegate to this primitive
once the overlay track is wired — see `patches/CaptionsDispatcher.tokens.md`.

## Example
```yaml
- kind: location-card
  id: rod-lab
  position: bottom-left
  size: sm
  location: "Prof Rod's Lab"
  subtitle: "three layers deep"
```
