# spoken-bubble dispatcher routing table

Which field the bubble dispatcher reads per event kind, when both `text` and `spoken`
are present on `BubbleEventSchema`.

| Event kind | Field the dispatcher reads | Fallback field |
|---|---|---|
| `narration` | `spoken` | `text` |
| `aside` | `spoken` | `text` |
| `label-only` | `text` | none |
| `whisper` | `spoken` | `text` |

`label-only` events carry no `spoken` field in the schema at all, so the fallback
column is moot for that row rather than genuinely absent.

Sizing, paging, and reveal timing all derive from whichever field the routing table
above selects for a given event — the dispatcher's preference for `spoken` over
`text` is the single point where that selection happens.
