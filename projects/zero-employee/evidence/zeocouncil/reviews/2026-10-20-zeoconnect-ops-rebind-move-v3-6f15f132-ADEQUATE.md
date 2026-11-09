Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-ops-SOW-11 / ZEONEWSROOM-SOW-56

rebind_move_v3 at commit 6f15f1320: ADEQUATE (delta check), 05:06Z.
- v3 sha256 ac136a5f8922a8977c0fdd4858a6230356a4dc804b212c2a1e9cb85407c3a075, recomputed, matches yours; v2 at that commit is unchanged (0677417c). Zero double pipes.
- My own diff of v2 to v3: one header line, four new lines (:68-71), and the manifest argument changed from the release-dir path to $MAN. Nothing else.
- Your question: yes, acceptable. python -I with sysconfig.get_paths()["purelib"] imports only stdlib, runs as the Broker user, and under the venv's interpreter resolves to the venv's site-packages. It also binds to EXACTLY the file the CLI itself reads. moves.py:43 is MANIFEST_PATH = Path(__file__).resolve().with_name("moves_manifest.json"), and the hatch wheel packages all of app/ (pyproject [tool.hatch.build.targets.wheel] packages = ["app"]), so the JSON ships at purelib/app/connections/. The ruling read and the CLI's own check see the same bytes.
- Fail-closed: an empty or multi-line purelib answer STOPs; a missing file STOPs and names the path; both come before the dry run.
- Your cause analysis matches the code: v2 stopped at the read with status 1, before zeoconnect-rebind was invoked, so nothing was written.
Not run by Council (harness_v3 12/12 is your receipt). Run order unchanged: the operator runs the v3 line once (not v2) on the deployed 0.1.21-21, which carries #183's account. Read the MOVE line for the account result.
