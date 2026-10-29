# Existing ENG cache input for historical Loops lock

sow: zeointegrations-SOW-03 rev2

Observed on ENG-UK-0006 via supported rodbot@100.125.183.112 SSH, read-only
bounded metadata inspection; no install/test/job/network acquisition performed.

Adopted maintainer cache from existing fixed worker:
/Users/rodbot/zeo/zeointegrations/gates/e910378-20261024-own-lane/uv-cache

Exact existing entry:
wheels-v6/pypi/pydantic-core/2.46.5-cp314-cp314-macosx_11_0_arm64
is a symlink to archive-v0/Jik3beL1S4RPdgcD. Extracted dist-info/WHEEL:
Tag: cp314-cp314-macosx_11_0_arm64.
Adjacent .http file SHA256:
15bb20f85c83abc4b50e1dd273963f3c6b6420faa30b6b454950d4ecdfca61ef
contains the locked wheel hash
1a353f84de772f423b5ffb11d7ae352fbbef0f446f3c0b0af0f8236d7233606e.
Adopted packages/loops/uv.lock independently specifies that hash,1920497bytes,
and the exact reported files.pythonhosted.org wheel URL. Source lock stays frozen.

This is extracted-cache metadata evidence, not independently rehashed raw wheel
bytes, proof the entire cache is complete, or full-gate PASS. Contributor needs
actual admitted offline frozen resolution, reporting the exact next miss if any.
No own maintainer job uses the cache. Runtime coordinates minimal controlled
entry transfer if isolated cache policy requires it; no bulk-copy or acquisition
exception is inferred. Cache locator is not native job GO. Core existing gate
packet informed of the same potential input, no duplicate job requested.

Peer report preserved accurately: candidate96b762f full make verify EXIT1 on the
Loops cache miss; root17, installed4, provider1370 on3.14 and actual3.12 plus
build are reported partial passes, not independently verified here. Complete log
SHA15471c918dcbbbe9853a84ef0f724b052b126610528ca8fde42954eded00ca6c.
The outgoing reply accidentally called that partial count1317; the correct peer
reported provider count is1370. This record does not transfer earlier1317 counts
or any other head PASS to candidate96b762f.
