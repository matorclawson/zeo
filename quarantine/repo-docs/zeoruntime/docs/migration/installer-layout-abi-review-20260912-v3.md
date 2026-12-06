**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — public SDK diagnosis; implementation and native proof pending

# Direct AliasRecord rename discriminator

This follows [revision 2](installer-layout-abi-review-20260912-v2.md).
The Principal reports that the next native run reached successful helper and
DS_Store readback twice, with stale=true and all target identity comparisons true.
After the same-volume rename, the converted bookmark resolver returned -43.
Those observations do not establish whether the original AliasRecord itself
lost its target. This review grounds a direct discriminator; it does not claim
to have independently received that entire run or executed native code.

Use the original extracted record, copied into a real Memory Manager handle,
with `FSMatchAliasBulk`. Apple's [matching constants](https://developer.apple.com/documentation/coreservices/1444405-matching_constants)
separate mount permission, interaction, quick search and file-ID preference.
The bounded proposal uses only `kARMNoUI | kARMSearch | kARMTryFileIDFirst`:
`0x2 | 0x100 | 0x800`. It excludes automatic mounting, other-volume search and
exhaustive search. A no-UI flag alone would not establish a no-mount contract.

Apple's [FSMatchAliasBulk contract](https://developer.apple.com/documentation/coreservices/1444389-fsmatchaliasbulk)
allows a null starting reference and null filter/data pointers. The match count
is capacity on entry and returned count on exit. Allocate one result, initialize
the count to one, and require successful status and exactly one returned result
before inspecting it. This does not prove global uniqueness; separately require
the captured device/inode and expected canonical path. `needsUpdate` describes
record maintenance, not identity failure. Do not update the stored record.

The installed macOS 26.5 public SDK independently supplies these exact ABI facts:

| Declaration | Grounded ABI |
| --- | --- |
| CarbonCore `Aliases.h:506` | FSMatchAliasBulk returns OSStatus/Int32; rulesMask is unsigned long/UInt, count short/Int16, needsUpdate Boolean/UInt8. |
| `Aliases.h:172` | Optional filter returns Boolean and accepts const FSRef pointer, Boolean quit pointer and Ptr data. Null is explicitly permitted. |
| `Files.h:335` | FSRef is an opaque structure containing 80 UInt8 bytes. No private field interpretation is warranted. |
| `Files.h:4087` | FSRefMakePath returns OSStatus and accepts const FSRef pointer, UInt8 buffer and UInt32 byte capacity including its terminating NUL. |
| `MacMemory.h:452`, `MacTypes.h:250` | NewHandle accepts Size, a signed C long/Swift Int, and returns a real pointer-to-pointer Handle. |

`MacMemory.h` explicitly warns against manufacturing a handle from a local
pointer variable. Allocate through NewHandle, bound the input copy, lock while
copying, and dispose before unloading the fixed public framework. Keep raw
buffer access within its allocation lifetime. Validate path termination and
UTF-8 before constructing a URL. CarbonCore.tbd exports FSMatchAliasBulk,
FSRefMakePath and NewHandle; CoreServices reexports CarbonCore.

The reviewed SDK is local 26.5, not an execution receipt for the hosted 26.2
venue. The proposed fixture must retain both initial CF readbacks and require
direct resolution of the original record before and after rename against a
device/inode snapshot captured before helper execution. Post-rename CF conversion
and resolution should be separately observed under the Principal's stated
contract. Existing negative helper invocations and unchanged DS_Store checks
remain required. The production Finder field must remain the original
AliasRecord, never converted bookmark bytes.

Exact implementation review and actual native qualification remain pending.
Quick search and a one-result buffer bound the selected strategy and output;
they are not a measured latency guarantee or a Finder visual verdict.
