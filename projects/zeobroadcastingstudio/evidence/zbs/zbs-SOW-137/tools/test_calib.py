from calib import brier, reliability, may_act_alone
assert brier([(1.0, 1), (0.0, 0)]) == 0
assert brier([(0.5, 1), (0.5, 0)]) == 0.25
rows = reliability([(0.9, 1), (0.95, 0), (0.92, 1), (0.1, 0)], bins=5)
assert rows[-1] == {"bin": "0.8-1.0", "n": 3, "said": 0.923, "was": 0.667}, rows
assert may_act_alone(0.95, 500) and not may_act_alone(0.95, 20000)
assert not may_act_alone(0.5, 100)
print("calib ok")
