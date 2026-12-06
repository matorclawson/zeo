---
name: Fix Zod url deprecation
overview: Replace the deprecated Zod 4 method `z.string().url()` with the top-level `z.url()` in the tutorials content collection schema so `astro check` reports a clean result.
todos: []
isProject: false
---

# Fix Zod `url()` deprecation hint

## What the message means

`astro check` reported **0 errors, 0 warnings, 1 hint**. The hint is TypeScript `ts(6385)` on:

```22:22:rasa-community/src/content.config.ts
    companionRepo: z.string().url().optional(),
```

Astro re-exports Zod 4 via `astro/zod`. In Zod 4, string-format validators moved from chain methods on `z.string()` to top-level constructors (`z.url()`, `z.email()`, etc.) for tree-shaking. The old methods still work but are marked `@deprecated`, so TypeScript surfaces them as a hint. It does not fail the build or pre-commit today, but it will become a hard break in a future Zod major.

## Fix

In [src/content.config.ts](rasa-community/src/content.config.ts), change one field:

```ts
companionRepo: z.url().optional(),
```

Semantics stay the same: optional absolute URL string (all chapter `companionRepo` values are `https://github.com/...`).

## Verify

```bash
nvm use 22.23.1
npx astro check
```

Expect **0 errors, 0 warnings, 0 hints**.