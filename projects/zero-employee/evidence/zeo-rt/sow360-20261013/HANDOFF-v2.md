# Additive 7a handoff correction

sow: zeo-rt#359. Keep the prior courier HANDOFF and approved packet unchanged.

The proof target is now zeroemployeeorg/zeocore#120 at
f8679ba2cf92c1617a3d0fa02c56c914e2e57c43. Its manifest repository ID is
1337139177. The approved packet already accepts it without a source change:
the repository is in the 19-row manifest, it is not the Merger exception, and
APPLY independently requires a real post-snapshot merge by mator-merger[bot].
Architect was informed in ans_556ba0d28edbb120.

SNAPSHOT precedes proof. APPLY is a separate attended action after real proof;
it is not performed by the 6.1 controller or RT. Source qualification is not
proof of deployment, actual merger authority, or approval of the new controller.
