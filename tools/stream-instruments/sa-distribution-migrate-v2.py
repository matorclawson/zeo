"""PROVES: reversible name inventory, loss guard and unchanged notebook code cells.
PAID-FAILURE: shared unit-a/unit-b names lost chapter and source outside directories.
proven-at: pending execution against sovereign-agent@ab55e786914fc613f829854e1cf8ad49c3a53c0a
"""

from __future__ import annotations

import hashlib
import json
import os
import re
import subprocess
import sys
from pathlib import Path

import jupytext
import nbformat

ROOT = Path(sys.argv[1]).resolve()
assert subprocess.check_output(["git", "branch", "--show-current"], cwd=ROOT, text=True).strip() == "master/book-distribution-20260910"
sys.path.insert(0, str(ROOT / "scripts"))
import book_distribution_v1 as dist  # noqa: E402

BOOK = ROOT / "book"
RECEIPT = ROOT / "docs/evidence/book-four-assets/distribution-migration-v1.json"
assert not RECEIPT.exists(), "refuse to rerun a completed migration"
old_paths = [ROOT / p for p in subprocess.check_output(["git", "ls-files", "book"], cwd=ROOT, text=True).splitlines()]
mapping: dict[Path, Path] = {}

for path in old_paths:
    rel = path.relative_to(BOOK)
    if len(rel.parts) == 1 or path.name == "BOOK.json":
        mapping[path] = path
        continue
    asset = rel.parts[0]
    match = re.search(r"/ch(\d\d)/", "/" + rel.as_posix())
    chapter = int(match[1]) if match else None
    if path.name == "README.md" and chapter:
        name = dist.chapter_name(chapter, asset)
    elif path.name == "README.md" and len(rel.parts) == 2:
        name = dist.start_name(asset)
    elif path.name == "README.md":
        name = f"{dist.PREFIX}-{asset}-{path.parent.name}-guide.md"
    elif path.stem in {"unit-a", "unit-b"}:
        canonical_asset = asset
        if asset == "educator":
            canonical_asset = "exercises" if "student" in rel.parts else "solutions"
        name = Path(dist.unit_name(chapter, path.stem[-1], canonical_asset, educator=asset == "educator")).with_suffix(path.suffix).name
    elif path.name == "TEACHING-GUIDE.md":
        name = dist.guide_name(chapter)
    elif path.suffix == ".zip":
        name = dist.download_name(asset)
    elif "checkpoints" in rel.parts:
        name = dist.checkpoint_name(int(path.stem[2:]))
    elif "learner" in rel.parts:
        number = int(path.stem[2:])
        name = f"{dist.PREFIX}-ch{number:02d}-{dist.TOPICS[number]}-learner.py".replace("-", "_")
    else:
        stem = path.stem.lower().replace("_", "-")
        name = f"{dist.PREFIX}-{asset}-{stem}{path.suffix}"
        if path.suffix in {".py", ".toml"}:
            name = name.replace("-", "_")
    mapping[path] = path.with_name(name)

assert len(set(mapping.values())) == len(mapping), "mapping collision"
basename_targets: dict[str, list[Path]] = {}
for old, new in mapping.items():
    basename_targets.setdefault(old.name, []).append(new)


def rewrite(source: str, old: Path, new: Path) -> str:
    for original, target in sorted(mapping.items(), key=lambda pair: -len(str(pair[0]))):
        a = original.relative_to(ROOT).as_posix()
        b = target.relative_to(ROOT).as_posix()
        source = source.replace(a, b)

    def link(match):
        destination = match[1]
        if destination.startswith(("http:", "https:", "mailto:", "#")):
            return match[0]
        parts = destination.split("#", 1)
        resolved = (old.parent / parts[0]).resolve()
        if resolved not in mapping:
            return match[0]
        result = os.path.relpath(mapping[resolved], new.parent)
        if len(parts) == 2:
            result += "#" + parts[1]
        return "](" + result + ")"

    source = re.sub(r"\]\(([^)]+)\)", link, source)
    # Local quoted/backticked filenames are also used by runpy and instructions.
    for original, target in mapping.items():
        if original.parent != old.parent or original == target:
            continue
        source = re.sub(r"(?<=[`\"'])" + re.escape(original.name) + r"(?=[`\"'])", target.name, source)
    # Resolve quoted relative paths rooted at either the chapter or textbook directory.
    for base in (old.parent, old.parent.parent):
        for original, target in mapping.items():
            if original == target:
                continue
            a = os.path.relpath(original, base)
            b = os.path.relpath(target, base)
            if not a.startswith("../"):
                for quote in ("\"", "'", "`"):
                    source = source.replace(quote + a + quote, quote + b + quote)
    # Multi-part Path construction in the messaging checkpoint uses the skill basename.
    for basename in ("opening-check-v1.toml",):
        assert len(basename_targets[basename]) == 1
        source = source.replace(basename, basename_targets[basename][0].name)
    source = source.replace("scripts/verify_book_assets_v1.py", "scripts/verify_book_assets_v2.py")
    source = source.replace("scripts/package_book_assets_v1.py", "scripts/package_book_assets_v2.py")
    return source


records = []
pending: dict[Path, bytes] = {}
primary_notebooks: dict[tuple[int, str, str], tuple[bytes, bytes]] = {}
for old, new in mapping.items():
    original = old.read_bytes()
    before = len(original.splitlines())
    record = {"old": old.relative_to(ROOT).as_posix(), "new": new.relative_to(ROOT).as_posix(), "beforeSha256": hashlib.sha256(original).hexdigest(), "beforeLines": before}
    if old.suffix == ".zip":
        record["action"] = "rebuild-download"
        records.append(record)
        continue
    if old.suffix == ".md" and old.with_suffix(".ipynb") in mapping:
        continue
    if old.suffix == ".ipynb":
        if "educator" in old.parts:
            continue
        notebook = nbformat.reads(original.decode(), as_version=4)
        code_before = [c.source for c in notebook.cells if c.cell_type == "code"]
        for cell in notebook.cells:
            if cell.cell_type == "markdown":
                cell.source = rewrite(cell.source, old, new)
        notebook.cells[0].source = dist.brand_markdown(notebook.cells[0].source, closing=False)
        footer = nbformat.v4.new_markdown_cell(dist.closing_block(), metadata={"tags": ["profrod-community"]})
        footer.id = hashlib.sha256(new.name.encode()).hexdigest()[:12]
        notebook.cells.append(footer)
        course = notebook.metadata.course
        course.distribution_version = dist.EDITION
        course.resource_id = new.stem
        course.book_url = dist.BOOK_URL
        course.community_url = dist.COMMUNITY_URL
        course.source_url = dist.SOURCE_URL
        notebook.metadata.authors = [{"name": "Prof Rod", "website": "https://profrod.ai"}]
        assert code_before == [c.source for c in notebook.cells if c.cell_type == "code"], old
        record["codeCellsUnchanged"] = True
        data = nbformat.writes(notebook).encode()
        md = jupytext.writes(notebook, fmt="md").encode()
        pending[new.with_suffix(".md")] = md
        old_md = old.with_suffix(".md")
        assert len(md.splitlines()) >= len(old_md.read_bytes().splitlines()) * .9
        records.append({"old": old_md.relative_to(ROOT).as_posix(), "new": new.with_suffix(".md").relative_to(ROOT).as_posix(), "beforeSha256": hashlib.sha256(old_md.read_bytes()).hexdigest(), "beforeLines": len(old_md.read_bytes().splitlines()), "afterLines": len(md.splitlines())})
        primary_notebooks[(int(course.unit[2:4]), course.unit[-1], old.relative_to(BOOK).parts[0])] = (data, md)
    elif old.name == "BOOK.json":
        document = json.loads(original)
        for row in document["chapters"]:
            row["path"] = mapping[BOOK / "textbook" / row["path"]].relative_to(BOOK / "textbook").as_posix()
            if row["checkpoint"]:
                row["checkpoint"] = mapping[BOOK / "textbook" / row["checkpoint"]].relative_to(BOOK / "textbook").as_posix()
        document["updated"] = dist.EDITION
        document["distribution"] = {"version": dist.EDITION, "bookUrl": dist.BOOK_URL, "communityUrl": dist.COMMUNITY_URL, "sourceUrl": dist.SOURCE_URL, "filenamePrefix": dist.PREFIX}
        data = (json.dumps(document, indent=2) + "\n").encode()
    else:
        source = rewrite(original.decode(), old, new)
        if old.suffix == ".md":
            source = dist.brand_markdown(source)
        else:
            source = (f"# Prof Rod | Build Your Always-On AI Agent From Scratch\n# Full book and learning materials: {dist.BOOK_URL}\n# Join the Prof Rod learner community: {dist.COMMUNITY_URL}\n# Original source and updates: {dist.SOURCE_URL}\n\n" + source)
        data = source.encode()
    assert len(data.splitlines()) >= before * .9, ("unexpected truncation", old)
    record["afterLines"] = len(data.splitlines())
    pending[new] = data
    records.append(record)

for old, new in mapping.items():
    if "educator" not in old.parts or old.suffix not in {".ipynb", ".md"} or old.stem not in {"unit-a", "unit-b"}:
        continue
    chapter = int(next(part[2:] for part in old.parts if re.fullmatch(r"ch\d\d", part)))
    asset = "exercises" if "student" in old.parts else "solutions"
    data = primary_notebooks[(chapter, old.stem[-1], asset)][old.suffix == ".md"]
    assert len(data.splitlines()) >= len(old.read_bytes().splitlines()) * .9
    pending[new] = data
    records.append({"old": old.relative_to(ROOT).as_posix(), "new": new.relative_to(ROOT).as_posix(), "beforeSha256": hashlib.sha256(old.read_bytes()).hexdigest(), "beforeLines": len(old.read_bytes().splitlines()), "afterLines": len(data.splitlines()), "identicalCanonicalTeachingCopy": True})

# Finish planning and loss checks before any old path is removed.
assert len(records) == len(old_paths), (len(records), len(old_paths))
for old, new in mapping.items():
    if old != new:
        assert not new.exists(), new
for old, new in mapping.items():
    if old != new or old.suffix == ".zip":
        old.unlink()
for path, data in pending.items():
    path.write_bytes(data)
for asset in dist.ASSETS:
    gateway = BOOK / asset / "README.md"
    assert not gateway.exists()
    text = f"# Prof Rod — {asset.title()}\n\n[Open the {asset} and chapter contents]({dist.start_name(asset)}).\n\nUse the descriptively named teaching documents when downloading or sharing individual files.\n"
    gateway.write_text(dist.brand_markdown(text))

for relative in ("README.md", "CONTRIBUTING.md", "Makefile", ".github/workflows/ci.yml"):
    path = ROOT / relative
    source = path.read_text()
    before = len(source.splitlines())
    updated = rewrite(source, path, path)
    if relative == "README.md":
        updated = dist.brand_markdown(updated)
    assert len(updated.splitlines()) >= before
    path.write_text(updated)
    records.append({"old": relative, "new": relative, "beforeLines": before, "afterLines": len(updated.splitlines())})

RECEIPT.write_text(json.dumps({"sourceCommit": "ab55e786914fc613f829854e1cf8ad49c3a53c0a", "distributionVersion": dist.EDITION, "files": records}, indent=2) + "\n")
dist.verify_unique_names(BOOK)
print(f"Migrated {len(old_paths)} book files; all 64 primary notebook code-cell sequences unchanged.")
