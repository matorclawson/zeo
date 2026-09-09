# PROVES: a closed media snapshot agrees with every approved output pin before archiving.
# PAID-FAILURE: accepted cast data lived only in a local vault and the private evidence trail.
# proven-at: pending local archive round trip
import hashlib
import json
import sys
import tarfile
from pathlib import Path

media, destination, product = map(Path, sys.argv[1:])
assert not destination.exists(), "Refuse to overwrite an archive"
ledger = json.loads((product / "content/rigging/standing-cast-v1/media-files.json").read_text())
for entry in ledger["outputs"]:
    file = media / entry["file"]
    assert file.is_file() and not file.is_symlink()
    raw = file.read_bytes()
    assert len(raw) == entry["bytes"] and hashlib.sha256(raw).hexdigest() == entry["sha256"], file
roots = ["standing-cast-v5", "standing-episode-v4", "standing-ir-v1", "standing-review-v7"]
files = [p for root in roots for p in (media / root).rglob("*") if p.is_file()]
for source in ["mechanical-shutter-speech-v2/mator-100", "mouth-refine-speech-v1/profrod-100", "facial-speech-v5/quackster-100"]:
    files.extend(media / source / name for name in ["moment.json", "props.json"])
files = sorted(set(files))
assert all(not p.is_symlink() for p in files)
manifest = {"schemaVersion": "ducktyper-standing-archive/1", "root": "rigging/dtp3-20260908", "files": []}
destination.parent.mkdir(parents=True, exist_ok=True)
with tarfile.open(destination, "x:gz", compresslevel=6) as archive:
    for file in files:
        raw = file.read_bytes()
        name = file.relative_to(media).as_posix()
        manifest["files"].append({"file": name, "bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()})
        archive.add(file, arcname=name, recursive=False)
# Read the compressed archive, not its input directory, to verify every stored member.
with tarfile.open(destination, "r:gz") as archive:
    members = archive.getmembers()
    assert len(members) == len(manifest["files"])
    for member, entry in zip(members, manifest["files"]):
        assert member.isfile() and member.name == entry["file"]
        raw = archive.extractfile(member).read()
        assert len(raw) == entry["bytes"] and hashlib.sha256(raw).hexdigest() == entry["sha256"]
manifest["archive"] = {"file": destination.name, "bytes": destination.stat().st_size, "sha256": hashlib.file_digest(destination.open("rb"), "sha256").hexdigest()}
with destination.with_suffix(".manifest.json").open("x") as output:
    json.dump(manifest, output, indent=2)
    output.write("\n")
print(json.dumps({"files": len(files), **manifest["archive"]}))
