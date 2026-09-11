"""PROVES: real transition entrypoint preserves recovery and uncertainty boundaries.
PAID-FAILURE: a bootstrap-called flag does not distinguish restoration from candidate launch.
proven-at: PENDING isolated execution; never execute on the operating host.
"""
import importlib.util
from pathlib import Path
import unittest

spec = importlib.util.spec_from_file_location(
    "root_transition_fixture", Path.cwd() / "scripts/phased-daemon-transition-v12-harness-test.py"
)
fixture = importlib.util.module_from_spec(spec)
spec.loader.exec_module(fixture)
mod = fixture.mod
Result = fixture.FakeCompletedProcess


class RootTransitionReview(fixture.EndToEndFixtureMixin, unittest.TestCase):
    def environment(self, mode):
        cfg, fleet, panes, protected = self.build_env()
        base, _ = self.fake_runner_factory(fleet, panes, protected, cfg)
        state = {"phase": "initial", "effects": []}
        original = (cfg.prep / "original.plist").read_bytes()
        candidate = (cfg.prep / "candidate.plist").read_bytes()

        def runner(cmd, **kw):
            phase = state["phase"]
            if cmd[:2] == ["launchctl", "bootout"]:
                state["effects"].append(("bootout", cfg.plist.read_bytes()))
                state["phase"] = "still_present" if mode == "still_present" else "gone"
                return Result(9 if mode == "restore" else 0)
            if cmd[:2] == ["launchctl", "bootstrap"]:
                payload = cfg.plist.read_bytes()
                state["effects"].append(("bootstrap", payload))
                if payload == original:
                    state["phase"] = "restored"
                    return Result(0)
                self.assertEqual(payload, candidate)
                state["phase"] = "candidate"
                if mode == "candidate_timeout":
                    raise TimeoutError("call response lost after candidate startup")
                return Result(0)
            if cmd[:2] == ["launchctl", "print"]:
                if phase == "gone":
                    return Result(113)
                pid = 5001 if phase in ("initial", "still_present") else 60000
                if mode == "wrong_registered_pid" and phase == "initial":
                    pid = 60000
                return Result(0, f"pid = {pid}\nstate = running\n")
            if cmd[:2] == ["ps", "-axo"]:
                if phase in ("initial", "still_present"):
                    return Result(0, f"5001 {cfg.old_executable_bin}\n1 /sbin/launchd\n")
                if phase == "restored":
                    return Result(0, f"60000 {cfg.old_executable_bin}\n1 /sbin/launchd\n")
                return Result(0, "1 /sbin/launchd\n")
            if cmd[:2] == ["ps", "-p"]:
                pid, field = cmd[2], cmd[4]
                if pid == "5001" and phase not in ("initial", "still_present"):
                    return Result(1)
                if field == "comm=" and pid in ("5001", "60000"):
                    executable = cfg.candidate_bin if phase == "candidate" else cfg.old_executable_bin
                    return Result(0, str(executable) + "\n")
            return base(cmd, **kw)
        return cfg, state, runner, original, candidate

    def test_failed_bootout_restores_original_and_second_entrypoint_cannot_repeat(self):
        cfg, state, runner, original, candidate = self.environment("restore")
        with self.assertRaises(mod.TransitionAbort) as first:
            mod.run_transition(cfg, runner)
        self.assertIn("bootout did not prove", str(first.exception))
        self.assertEqual(state["effects"], [("bootout", candidate), ("bootstrap", original)])
        self.assertEqual(cfg.plist.read_bytes(), original)
        self.assertEqual(state["phase"], "restored")
        before = list(state["effects"])
        with self.assertRaises(mod.TransitionAbort):
            mod.run_transition(cfg, runner)
        self.assertEqual(state["effects"], before, "second entrypoint must not repeat any service effect")

    def test_original_still_present_never_gets_duplicate_bootstrap(self):
        cfg, state, runner, original, candidate = self.environment("still_present")
        with self.assertRaises(mod.TransitionAbort):
            mod.run_transition(cfg, runner)
        self.assertEqual(state["effects"], [("bootout", candidate)])
        self.assertEqual(cfg.plist.read_bytes(), original)

    def test_candidate_bootstrap_timeout_does_not_auto_restore_or_retry(self):
        cfg, state, runner, original, candidate = self.environment("candidate_timeout")
        with self.assertRaises(mod.TransitionAbort) as failure:
            mod.run_transition(cfg, runner)
        self.assertEqual(failure.exception.code, 2)
        self.assertEqual(state["effects"], [("bootout", candidate), ("bootstrap", candidate)])
        self.assertEqual(cfg.plist.read_bytes(), candidate)
        self.assertEqual(state["phase"], "candidate")

    def test_registered_pid_must_be_the_manifest_daemon_before_staging(self):
        cfg, state, runner, original, _ = self.environment("wrong_registered_pid")
        with self.assertRaises(mod.TransitionAbort):
            mod.run_transition(cfg, runner)
        self.assertEqual(state["effects"], [])
        self.assertEqual(cfg.plist.read_bytes(), original)
        self.assertFalse(cfg.candidate_bin.exists())
        self.assertFalse(cfg.backup.exists())


    def test_success_requires_candidate_identity_readiness_and_preserved_fleet(self):
        cfg, state, runner, _, candidate = self.environment("success")
        result = mod.run_transition(cfg, runner)
        self.assertEqual(state["effects"], [("bootout", candidate), ("bootstrap", candidate)])
        self.assertEqual(cfg.plist.read_bytes(), candidate)
        self.assertEqual(result["phases"][-1]["phase"], "5-after-check")
        self.assertEqual(result["phases"][-1]["result"], "PASSED")

    def test_readiness_failure_preserves_candidate_without_repeated_effect(self):
        cfg, state, base, _, candidate = self.environment("success")
        def runner(cmd, **kw):
            if cmd[0] == "python3":
                return Result(9)
            return base(cmd, **kw)
        with self.assertRaises(mod.TransitionAbort) as failure:
            mod.run_transition(cfg, runner)
        self.assertEqual(failure.exception.code, 2)
        self.assertEqual(state["effects"], [("bootout", candidate), ("bootstrap", candidate)])
        self.assertEqual(cfg.plist.read_bytes(), candidate)

    def test_registration_uncertain_only_after_disappearance_stays_unresolved(self):
        cfg, state, base, original, candidate = self.environment("restore")
        def runner(cmd, **kw):
            if cmd[:2] == ["launchctl", "print"] and state["phase"] == "gone":
                return Result(70)
            return base(cmd, **kw)
        with self.assertRaises(mod.TransitionAbort) as failure:
            mod.run_transition(cfg, runner)
        self.assertIn("bootout did not prove", str(failure.exception))
        self.assertEqual(state["phase"], "gone")
        self.assertEqual(state["effects"], [("bootout", candidate)])
        self.assertEqual(cfg.plist.read_bytes(), original)


if __name__ == "__main__":
    unittest.main(verbosity=2)
