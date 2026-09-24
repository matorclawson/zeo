# PR133: new-head review required

https://github.com/rodriveracom/zero-employee/pull/133
Exact head: c76c985e483d308640ab33f8b1dc93968e2aded0
Main/base observed: b696be62a61561ee78a5d6e13ffbc6478fc7a31d

Fresh Operator export followup.UL7kGR reports OPEN, non-draft, REVIEW_REQUIRED,
merge state BLOCKED. rodriveracom's approval on c2cfbfd1 is DISMISSED; there is
no approval of c76c985e. Do not submit an approval as author matorclawson, copy a
reviewer's credential into this process or weaken the ruleset.

Delta since the previously approved c2cfbfd1:
- cd8227aa merges already-merged PR134/main b696be62 through a fast-forwardable
  branch history, as expressly corrected in issue717 comment5744170329.
- c76c985e changes four fixture failure messages to include the failing stage;
  no production authority guard or test assertion is relaxed.
- The review diff includes PR134's manual-only Actions workflows, Woodpecker
  completion marker, ruleset migration helper/tests and CI documentation because
  that main integration was absent from the prior PR133 head.

Full isolated make verify passed for this exact head/base on the existing
Woodpecker local executor. Request5c8219755877661497b5091b33792253c316895fe6b70a42268e4fd2040b77bf;
log SHA2560479b8e23be1bbb59c1982076f2022f410339d856730bba92b7fb63fc36e36bf,
20569bytes; signed receipt reverified by the trusted controller. Supported source
publisher and authenticated exact-ref readback agree. App4796237 ci/zeo/runtime
check105958998842 is successful at c76c985e:
https://github.com/rodriveracom/zero-employee/runs/105958998842

The observed executor clock setter was corrected by Operator maintenance;
900seconds /560461 samples had zero regressions before this full gate. Earlier
failed receipts remain failed and preserved. Native containment qualification is
still incomplete; this Linux gate does not replace it.

An independent authorized reviewer must assess the actual new-head diff and post
their review. Merge remains conditional on that review and fresh head/main/check
readback through the admitted route. No merge command or review was executed.
