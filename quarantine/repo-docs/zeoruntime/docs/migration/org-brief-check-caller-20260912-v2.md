**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — physical-root correction implemented; isolated proof pending

# Preserve non-strict physical root resolution

This corrects [revision 1](org-brief-check-caller-20260912-v1.md). Principal
identified that EvalSymlinks failure followed by filepath.Abs could erase an
existing symlink prefix when a later missing component was followed by parent
segments, selecting a different corpus. The initial implementation is not
claimed correct for that input.

The adapter now calls the shared `physicalpath.Resolve(ctx, path)` API owned by
orientation migration and extracted from the separately reviewed doctrine
resolver. It no longer performs its own fallback or duplicates that algorithm.
The new integration regression creates an empty lexical decoy and a different
physical corpus with an actual unresolved brief collision. A path containing
symlink/missing/../../corpus must find the collision and refuse, rather than pass
the empty decoy. Input construction deliberately preserves the parent segments.

No shared governance validator, org caller or installed path changed. Formatting
and diff checks alone ran here. Principal must import the shared resolver with
this correction and execute the exact integration tests in isolation.
