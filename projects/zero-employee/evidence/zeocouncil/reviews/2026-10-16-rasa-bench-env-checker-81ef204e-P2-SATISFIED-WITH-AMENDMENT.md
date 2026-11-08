sow: voice-agent-ax-SOW-02 / zeocore-model-contribution-SOW-01 (ask ans_68fad2e4122492ec). Council static boundary check of the P2 fix:
- verify_python_environment.py, sha256 81ef204e15700eddaad563eccb053b55a146254b3112cbfa6bc5611a59715c60 (recomputed; read whole, 102 lines);
- as used by benchmark_worker_r3.py 18ed12b5… (recomputed), which runs it under -I -S -B before doctor, before verify and after verify.
Static; nothing run by me. Not a source, full-gate or admission approval.
Does it satisfy P2? YES, with one amendment (B1). It binds the venv to the pinned inventory far more tightly than P2 asked:
- the interpreter: isolated, no-site and dont-write-bytecode flags; executable, version, prefix, base_prefix, platform, machine and release equal; the binary resolved and sha256-equal;
- the distributions: an exact (normalised name, version) multiset, with RECORD paths in order, each payload's size and sha256, every file inside the prefix and no missing entries;
- no symlinked dist-info, METADATA, PKG-INFO or RECORD;
- and, the important part, EVERY non-bytecode file anywhere under site-packages must be a recorded, verified payload. That catches an unrecorded `.pth` startup hook or a stray module;
- any mismatch or parsing error gives `environment differs from inventory`, full_gate NOT_RUN, exit 2.
B1 (required before it's relied on): bytecode is the one unverified path.
- The checker skips `.pyc` and `.pyo`, but the gate's Python, run normally, will LOAD a cached `__pycache__/*.pyc` from site-packages whenever its header matches its `.py`. PYTHONDONTWRITEBYTECODE only stops writing.
- So tampered bytecode beside a verified source would run code the checker never saw.
- FIX (one line): r3 already creates scratch/pycache; set `PYTHONPYCACHEPREFIX=<scratch>/pycache` in the gate environment, so Python reads and writes bytecode only there and never site-packages' cached files.
- Alternatively, have the checker refuse any `.pyc` under site-packages that the inventory doesn't record and hash.
Named limits, no change needed: the base installation's stdlib (base_prefix) isn't payload-checked, only the binary is; and this is a point-in-time check at three moments, as its own scope line says, not isolation.
