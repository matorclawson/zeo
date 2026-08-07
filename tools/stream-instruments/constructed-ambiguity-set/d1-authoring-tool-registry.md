# D1 authoring tool registry

Tool id against the moment-array transform it owns, for the D1 authoring surface.

- `insert-moment` — inserts a blank moment at a given array index
- `split-moment` — divides one moment into two at a duration boundary
- `reorder-moments` — moves a moment to a new array index, shifting neighbours
- `retime-moment` — adjusts a single moment's duration without touching neighbours
- `bulk-palette-swap` — rewrites the palette field across a selected range

`retime-moment` is the only tool in the registry that never changes array length or
order — every other tool changes at least one of those two properties.

The registry's five entries are addressed by id from the toolbar config, one id per
toolbar button, in the order listed above.
