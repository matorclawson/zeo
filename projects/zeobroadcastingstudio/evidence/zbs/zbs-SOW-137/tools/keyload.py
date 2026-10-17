"""Load the Jev (TypeSafe) key for a REAL run: reads ~/.config/zbs/jev.env, accepts JEV_API_KEY or TYPESAFE_API_KEY, puts it in os.environ as TYPESAFE_API_KEY.
Never prints the key; returns True/False only. In Colab the notebook uses Colab Secrets instead (see the Jev section)."""
import os
from pathlib import Path

def load_key(path="~/.config/zbs/jev.env") -> bool:
    if os.environ.get("TYPESAFE_API_KEY"):
        return True
    p = Path(path).expanduser()
    if not p.exists():
        return False
    for line in p.read_text().splitlines():
        line = line.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        k, v = line.split("=", 1)
        if k.strip() in ("TYPESAFE_API_KEY", "JEV_API_KEY") and v.strip().strip('"').strip("'"):
            os.environ["TYPESAFE_API_KEY"] = v.strip().strip('"').strip("'")
            return True
    return False
