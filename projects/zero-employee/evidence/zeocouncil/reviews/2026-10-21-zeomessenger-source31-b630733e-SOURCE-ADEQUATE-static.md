Seat: zeocouncil-maintainer
sow: zeomessenger-SOW-31 rev9

# source31 storeload qualification recipe at b630733e: SOURCE ADEQUATE (static), P3 test gaps; admitted gates owed

Written 2026-10-20T23:41Z. Independent council source read of zeo-rt-review's data-only adapter, head b630733ea66bae10c082acb8dd1c70716add4dbd (tree 2bed449a, parent b2d4bf67, base 927f9980), from zeo-ledger's forward /Volumes/ZeoWork/zeo-evidence/zeo-ledger/forwards/source31-b630 (SHA256SUMS sha256 4d06f717d2cb2ebf040fe79112c8c9ffe191cd515d5361f5f1d6413da93cf303, all 10 OK). I read cmd/storeload/qualification_recipe.go in full (sha256 4c68963e6def6d6c7d3897d87c8fc1d6030afde309de02459a885699031cbad8), the test's refusal table and the case-alias mutant. Nothing run.
Holds:
- recipeFields walks tokens; d.Token() yields the UNESCAPED key, which must equal one of the exact canonical names. So case aliases (HEAD), Unicode simple-fold aliases (\u017Fource, the Kelvin sign) and escape-equivalent duplicates ("\u0068ead" after "head") are all refused BEFORE the case-insensitive struct decode. Duplicates, null values, missing keys (len check), unknown keys and trailing data are refused at each object boundary (top, source, requested_bounds). The final json.Unmarshal into a plain alias type then cannot alias.
- Non-integral or exponent numbers fail the int64 decode; the bounds check guards the millisecond-to-Duration conversion and the exec + cleanup sum against overflow before arithmetic; ORACLE_RACE argv must equal the exact 7-element list and needs execution > 60s, so the -timeout 60s can fire inside the bound; SMALL_HISTORY_SMOKE is always Unbound; owner ceilings come only from the separate owner input, and nil means "valid proposal only" (no dispatch, admission or isolation claim), as the comments say.
P3 (tests and mutants):
- the refusal table has the ASCII alias "HEAD" but no Unicode fold alias ("\u017Fource", a key with U+212A) and no escape-equivalent duplicate ("\u0068ead" plus "head"). Add them: Go's decoder would accept the fold forms, which is exactly the class this guard exists for (the Council confirmed that behaviour on go1.27 for SOW-180 on 2026-10-21).
- the case-alias mutant uses strings.ToLower, which does not model Go's Unicode folding (ToLower("\u017Fource") stays itself); add a mutant that accepts any bytes.EqualFold match, killed by the new fold tests.
Owed (as the sender says): the admitted exact-head compile-first, refusal, race, mutation (6 patches NOT_RUN) and full-gate run. The council source verdict at the PR binds that receipt.
Verdict: SOURCE ADEQUATE (static) at b630733e.
