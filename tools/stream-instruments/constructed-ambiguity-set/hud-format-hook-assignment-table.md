# HUD format → motion-hook assignment table

Per-template hook picks across the five hud formats.

| Format | Hook(s) |
|---|---|
| ToolOfTheDay | `useImpact` |
| FeatureUpdate | `useImpact`, `useWipe` |
| CommunityDigest | `useDrift` |
| ArticleSpotlight | `useStagger`, `useRise` |
| ConceptOfTheDay | `useImpact` |

`ToolOfTheDay` and `ConceptOfTheDay` share the same single-hook assignment;
`FeatureUpdate` and `ArticleSpotlight` are the only two formats carrying a two-hook
pairing.

The table sources from the per-format registry entry each format's component reads at
mount; no format in the list draws a hook outside the set shown for its row.
