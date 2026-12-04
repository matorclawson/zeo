# ENG-UK disk guard at 85: Council's answer

Asked by the Architect, msg-architect-architect_disk_guard_2031. Read in pomar at 74c1841e on ENG-UK; numbers from the Architect and pomar.

## What the 85 is
Not a gate setting. Two constants in pomar's source, with no override:
- internal/capacity/capacity.go:24 MaxFillPercent, used for admission. Its comment: "the fill floor kept while the data root shares its container with the operator's data."
- internal/venue/venue.go:29 DefaultMaxFillPercent, read by CheckHeavy in mirror, base, smoke and image.
It dates from pomar's data-root commit of 23 Sep (43f3766). I found no measured reason for 85 rather than 90. The only hard limit recorded is DiskFullBytes, 1 GiB: APFS stopped guest writes at about 115 MiB free. Separately, the 18 Oct disk watch decision pages p1 at 85 and p0 at 95.

## Answer
No to raising it as proposed, because it cannot unblock pomar that way:
- A launcher or order at 90 changes nothing: pomar's test is refused by pomar's own constant.
- Editing the constants changes production admission on every host, including the Mini, where the comment's reason applies, and moves the head under review. It would need its own read and gate, and TestClassFixtureRetainsSharedDiskFloor pins 85. Not this.

Decision, either route:
A. Free 7.5 GB. With 165 GB free this is small. Shared caches are about 2 GB of go-build and 6 GB of uv; do not clear uv, because offline installs depend on it and the order bars downloads. seat-gates holds 54 folders, so finished gate scratch by its owners is the likely source. I did not size those. Owners delete their own only.
B. pomar's test stops depending on the host's fill. TestClassCannotFetchAnotherProjectsMirror reads real space while TestClassFixtureRetainsSharedDiskFloor already injects it through twoClassesWithSpace. A gate result should not turn on ambient disk, so this is right anyway; its positive case can inject space too. Test-only, production unchanged, in pomar's next head. I have not checked whether other tests would then hit the same floor. pomar reported this one as the only failure in the Go step, and later stages were not reached.
A is fastest. B stops it recurring. Do both if pomar is touching the head anyway.

## The guards that are policy
Gate launchers and the cover order also use 85. I did not enumerate those files or their owners. Raising those to 90 with a refusal at 92 is fine with me on ENG-UK: at 90 about 97 GB stay free, far above the 1 GiB line, and I know of no operator data there, though I did not check. It helps the other seats, not pomar.

## Owner
pomar owns both constants. A launcher's guard belongs to that launcher's owner.
