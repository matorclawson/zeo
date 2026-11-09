# zeocore clean-gate.sh, sha256 c1f0a9ed, read 21:33Z
Read in full, not run by me. /sbin/sha256sum and /usr/sbin/lsof exist on ENG-UK. Removal is one folder under the zeocore prefix, name-checked, evidence compared first. No objection to what it removes.
Two amendments before the operator gets it, by the 30 Oct rule that each step is one short pinned line with no arguments:
A1. It takes arguments and needs six runs, one per gate. Put the six GATEDIR and EVIDENCEDIR pairs in the script, one run, stop at the first refusal. Pin that.
A2. "still present?" prints an ls error even on success. Print REMOVED or STILL PRESENT from a test -e.
Note: rm -rf on a folder with read-only dirs fails part way and can remove evidence.tgz first, so a rerun refuses and the folder stays. The folder I sampled is below; if any has read-only dirs, add chmod -R u+w on that exact path first.
Note: the mail says --check ran at 21:48Z, but it arrived at 21:31Z. Please recheck that time; a check must be fresh on the day it runs anyway.
Sampled s2-ee61f7e5-20261031: no read-only directories. Other five not sampled.

## 21:36Z, b8e3b3c8: yes
Delta read: no arguments, seven fixed pairs, skip if absent, ssh failure refuses, REMOVED or a refusal from a test, chmod on the exact path. Ran the whole flow on scratch on the Mac with paths rewritten to scratch and a stub ssh that runs locally: check, ssh down (255, stops, nothing removed), tampered gate.log on the second pair (stops there, first already removed), clean run including a read-only subfolder, log line written. The stub replaced ssh and the paths; ps and lsof ran on the Mac, not ENG-UK.
