#!/usr/bin/env python3
"""Resolve PR 138's merge conflicts per STEPS-16. Refuses unless each file's hunk count matches."""
import re, sys

ours, theirs = "ours", "theirs"
WAH1 = (
    '\tif p.DrainObservation != nil && (p.Schema != workerPolicySchemaV2 || p.DrainObservation.validate() != nil) {\n'
    '\t\treturn errors.New("ci.worker_drain_policy_invalid")\n'
    '\t}\n'
    '\tif !regexp.MustCompile(`^zeo-woodpecker-agent(?:-[a-z0-9][a-z0-9-]{0,47})?\\.service$`).MatchString(p.serviceName()) {\n'
    '\t\treturn errors.New("ci.worker_service_name_invalid")\n'
)
WAH2 = (
    '\tif _, err = b.ssh(ctx, "sudo systemctl daemon-reload; test -z \\"$(sudo systemctl show "+b.p.serviceName()+" -p DropInPaths --value)\\"; sudo systemctl start "+b.p.serviceName()); err != nil {\n'
    '\t\treturn errors.Join(errors.New("ci.worker_service_start_failed"), err)\n'
)
PLAN = {
    "docs/ci-review-reliability-20260921.md": None,  # whole file: ours (138), checked out separately
    "internal/delivery/authority_store.go": [ours],
    "internal/delivery/server_discovery_test.go": [ours],
    "internal/delivery/server_lifecycle.go": ["both", ours, ours, ours],
    "internal/localci/model.go": [theirs],
    "internal/localci/runner.go": [theirs],
    "internal/localci/server_policy.go": [theirs, theirs],
    "internal/localci/worker_admission.go": [ours],
    "internal/localci/worker_admission_host.go": [WAH1, WAH2],
}
block = re.compile(r"^<<<<<<< [^\n]*\n(.*?)^=======\n(.*?)^>>>>>>> [^\n]*\n", re.S | re.M)

for path, choices in PLAN.items():
    if choices is None:
        continue
    text = open(path).read()
    found = block.findall(text)
    if len(found) != len(choices):
        sys.exit(f"REFUSE {path}: {len(found)} hunks, plan has {len(choices)}")
    it = iter(choices)
    def pick(m):
        c = next(it)
        a, b = m.group(1), m.group(2)
        return {ours: a, theirs: b, "both": a + b}.get(c, c)
    text = block.sub(pick, text)
    if re.search(r"^(<<<<<<<|=======|>>>>>>>)( |$)", text, re.M):
        sys.exit(f"REFUSE {path}: markers remain")
    open(path, "w").write(text)
    print(f"resolved {path}: {len(found)} hunks")
