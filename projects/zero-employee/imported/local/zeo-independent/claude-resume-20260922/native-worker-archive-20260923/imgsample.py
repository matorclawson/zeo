#!/usr/bin/env python3
"""Read-only sampler for VM disk images.

For each image: physical offset of a few logical offsets (F_LOG2PHYS_EXT), to detect APFS
clone sharing between files; and, over N random 1 MiB blocks at shared offsets, the fraction
that is all-zero and the fraction whose content hash matches the same offset in a reference
image. Opens files O_RDONLY only.
"""
import fcntl, hashlib, os, random, struct, sys, json

F_LOG2PHYS_EXT = 65
BLK = 1 << 20
N = int(os.environ.get("SAMPLES", "400"))


def phys(fd, off):
    # struct log2phys { u32 flags; off_t contigbytes; off_t devoffset; }
    buf = struct.pack("=Iqq", 0, BLK, off)
    try:
        r = fcntl.fcntl(fd, F_LOG2PHYS_EXT, buf)
        _, contig, dev = struct.unpack("=Iqq", r)
        return dev
    except OSError:
        return None


paths = sys.argv[1:]
sizes = {p: os.stat(p).st_size for p in paths}
minsize = min(sizes.values())
rng = random.Random(20260923)
offsets = sorted(rng.randrange(0, minsize // BLK) * BLK for _ in range(N))
probe = [0, BLK * 1024, minsize // 2 // BLK * BLK]

ref = paths[0]
refhash = {}
out = {}
for p in paths:
    fd = os.open(p, os.O_RDONLY)
    try:
        ph = [phys(fd, o) for o in probe]
        zero = same = 0
        hashes = {}
        for o in offsets:
            b = os.pread(fd, BLK, o)
            if not b.strip(b"\0"):
                zero += 1
            h = hashlib.blake2b(b, digest_size=16).digest()
            hashes[o] = h
            if p != ref and refhash.get(o) == h:
                same += 1
        if p == ref:
            refhash = hashes
        out[p] = {"size": sizes[p], "phys_probe": ph, "zero_frac": zero / N,
                  "same_as_ref_frac": (same / N) if p != ref else None,
                  "_hashes": hashes}
    finally:
        os.close(fd)

# pairwise: fraction of sampled blocks identical across every pair, summarised as the
# fraction of non-zero sampled blocks whose content appears in any earlier image.
seen = set()
uniq_nonzero = total_nonzero = 0
for p in paths:
    for o, h in out[p]["_hashes"].items():
        pass
for p in paths:
    for o in offsets:
        h = out[p]["_hashes"][o]
        # zero blocks all hash the same; exclude them
        if out[p]["zero_frac"] == 1:
            continue
    for o in offsets:
        h = out[p]["_hashes"][o]
        if h == hashlib.blake2b(b"\0" * BLK, digest_size=16).digest():
            continue
        total_nonzero += 1
        if (o, h) not in seen:
            uniq_nonzero += 1
            seen.add((o, h))
for p in out:
    del out[p]["_hashes"]
print(json.dumps({"samples_per_image": N, "block": BLK, "images": out,
                  "nonzero_sampled_blocks": total_nonzero,
                  "unique_nonzero_sampled_blocks_across_images": uniq_nonzero}, indent=1))
