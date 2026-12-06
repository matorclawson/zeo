**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — factory diagnosis; cause unproved

# Alias factory comparison after direct rename failure

This follows [revision 4](installer-layout-abi-review-20260912-v4.md).
The Principal reports source `ee88` native run `34699410837`: both initial CF
and direct Alias Manager identity checks passed twice, but after rename CF
resolution and direct FSMatchAliasBulk returned -43, with zero direct matches.
The conversion-only explanation is therefore falsified. This review does not
independently certify the complete receiving packet or claim a replacement
factory has run successfully. No candidate code was executed here.

## What the factory contract actually says

The unchanged production helper captures identity through its canonicalized URL,
but passes the original path string into FSNewAliasFromPath. A difference between
those strings is a concrete source possibility, not an established observation
of the hosted fixture's path. Logging their equality as a boolean can establish
that fact without exposing the path.

The current flags value is correct. SDK `Aliases.h:465` and Apple's
[FSNewAliasFromPath contract](https://developer.apple.com/documentation/coreservices/1444431-fsnewaliasfrompath)
reserve that argument and require zero. There is no documented stronger-record
flag to add. The API creates a record for an existing target and also has a
distinct missing-leaf outcome. It is not documented as the minimal factory;
calling it path-only or minimal from its name would invent the cause.

Apple's [FSNewAlias contract](https://developer.apple.com/documentation/coreservices/1444363-fsnewalias)
explicitly describes full-path and additional locating/verifying information,
and takes a reference to an existing target. It permits a null relative-search
origin. This supports trying an FSRef-based factory while preserving the legacy
AliasRecord format. It does not establish that the path-based factory omits
file IDs or that changing factories will repair this observed rename failure.

The independently read public SDK grounds the alternative without guessed flags:

| API | Actual ABI |
| --- | --- |
| Files.h:4116, FSPathMakeRef | OSStatus/Int32 return; const UInt8 UTF-8 C string, opaque FSRef output, optional Boolean/UInt8 directory output. No flags. |
| Aliases.h:185, FSNewAlias | OSErr/Int16 return; nullable const FSRef origin, const FSRef target, AliasHandle output pointer. No flags. |

The narrower FSNewAlias return type must not reuse the current Int32 factory
signature. CarbonCore.tbd exports both functions. The already reviewed 80-byte
opaque FSRef allocation, real-handle lifetime and finite copy rules still apply.

## Falsifiable comparison

Hypothesis A is that noncanonical path interpretation affects the record.
Hypothesis B is that the FromPath factory yields unusable rename metadata in
this venue. Both fit the current initial-success/rename-failure observations;
neither has been established. A filesystem/reference limitation or alias search
behavior remains a competing explanation.

Create records before rename for the same independently captured file using
three explicit routes: original FromPath input, canonical FromPath input, and
canonical FSPathMakeRef followed by FSNewAlias. Retain that original FSRef as an
additional control. Require initial identity for each, perform the same single
rename, and feed all original records through the same bounded direct resolver.
After rename, separately convert the retained FSRef to a path and check the
captured device/inode. Do not regenerate any record from the renamed path.

If canonical FromPath alone repairs the failure, a factory replacement is not
the necessary explanation. If only the FSRef factory succeeds, that is evidence
for its bounded behavioral advantage in the actual venue. If all records fail
while the retained reference succeeds, rename tracking works independently and
alias creation/search still needs diagnosis. If the retained reference also
fails, the reference/filesystem path remains unproved. Unchanged input path
strings or identical failure outcomes can disprove the narrower hypotheses.

This is a proposed isolated discriminator, not authorization to weaken the
mandatory original-record rename check, enable mounting or exhaustive search,
replace Finder's stored bytes with bookmarks, or add a dependency. Production
correction and the final source verdict require the Principal's next bounded
choice and actual qualification.
