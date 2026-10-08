# PROVES: does a TTF supply single-stroke CENTERLINE geometry, or outline
#         CONTOURS that merely look monoline? (profrodai/RULING-012 §5)
# PAID-FAILURE: profrodai/RULING-012 §5 fenced the ChalkWriteOn rebuild on this
#         question for two days and four SOW revisions. MOTION-ELEMENTS-SOW-12
#         §2 proposed an EYEBALL test - set characters large, solid means
#         contours - which would have answered it and produced a verdict no
#         ledger could re-run. Filed at the home per profrodai/RULING-020 A1(d),
#         which corrects this stream's own reading that an instrument must serve
#         a probation period first: the home rule's paid failure IS the /tmp
#         case, and the skill's actual test is whether a claim cited the verdict.
# proven-at: profrod-site@242880b
#
# HOW IT DECIDES, AND WHY THAT IS DECISIVE RATHER THAN SUGGESTIVE
# A CONTOUR font draws `I` as a RECTANGLE - points enclosing real area.
# A CENTERLINE font draws `I` as a LINE - the path goes out and returns on
# itself, enclosing ~zero area. Shoelace area over each contour, normalised by
# units-per-em squared so fonts of any upm compare directly.
#
# VALIDATED BEFORE IT WAS TRUSTED: cross-checked against fontTools 4.62.1
# AreaPen on two independent known-contour faces - ArsenalSC-Regular
# (I 49400, H 112462, l 54000, T 67208) and BigShoulders-Bold (I 411200,
# H 881647) - EXACT agreement on all eight glyphs, and self-tested to return
# CONTOURS on a known contour font before being pointed at the question.
#
# PURE STDLIB, DELIBERATELY: fontTools on the operator's machine would have
# been a CLAUDE.md section 8 new-dependency checkpoint, and the point was to
# stop waiting on checkpoints.
#
# MEASURED VERDICT, Routed Gothic v1.0.0 (MOTION-ELEMENTS-SOW-20 section 0):
#   routed-gothic.ttf 0.06583 | -narrow.ttf 0.06574 | -wide.ttf 0.06572
#   against a 0.005 threshold -> CONTOURS, unanimous.
#
# USAGE, reference-at-use per stream-instruments-SKILL:
#   python3 <org>/tools/stream-instruments/centerline-probe-v1.py <font.ttf> ...

"""Centerline vs contour: decided by GLYPH AREA. Pure stdlib."""
import struct, sys

def u16(b,o): return struct.unpack(">H",b[o:o+2])[0]
def s16(b,o): return struct.unpack(">h",b[o:o+2])[0]
def u32(b,o): return struct.unpack(">I",b[o:o+4])[0]

def tables(b):
    n=u16(b,4); t={}
    for i in range(n):
        o=12+16*i
        t[b[o:o+4].decode('latin-1')]=(u32(b,o+8),u32(b,o+12))
    return t

def glyph_ids(b,t,chars):
    """cmap format 4 lookup."""
    off=t['cmap'][0]; n=u16(b,off+2); sub=None
    for i in range(n):
        o=off+4+8*i
        pid,eid=u16(b,o),u16(b,o+2)
        so=off+u32(b,o+4)
        if u16(b,so)==4: sub=so
        if (pid,eid)==(3,1) and u16(b,so)==4: sub=so; break
    if sub is None: return {}
    segX2=u16(b,sub+6); seg=segX2//2
    ends=[u16(b,sub+14+2*i) for i in range(seg)]
    sp=sub+16+segX2
    starts=[u16(b,sp+2*i) for i in range(seg)]
    dp=sp+segX2
    deltas=[s16(b,dp+2*i) for i in range(seg)]
    rp=dp+segX2
    ranges=[u16(b,rp+2*i) for i in range(seg)]
    out={}
    for ch in chars:
        c=ord(ch); g=0
        for i in range(seg):
            if starts[i]<=c<=ends[i]:
                if ranges[i]==0: g=(c+deltas[i])&0xFFFF
                else:
                    gi=rp+2*i+ranges[i]+2*(c-starts[i])
                    if gi+2<=len(b):
                        g=u16(b,gi)
                        if g: g=(g+deltas[i])&0xFFFF
                break
        out[ch]=g
    return out

def loca(b,t,nglyphs,fmt):
    o=t['loca'][0]
    if fmt==0: return [u16(b,o+2*i)*2 for i in range(nglyphs+1)]
    return [u32(b,o+4*i) for i in range(nglyphs+1)]

def contours(b,t,loc,gid):
    """Return list of contours, each a list of (x,y) ON+OFF points."""
    go,gl=t['glyf']
    s,e=loc[gid],loc[gid+1]
    if s==e: return []
    o=go+s
    nc=s16(b,o)
    if nc<0: return None          # composite
    ends=[u16(b,o+10+2*i) for i in range(nc)]
    npts=ends[-1]+1
    p=o+10+2*nc
    il=u16(b,p); p+=2+il
    flags=[]
    while len(flags)<npts:
        f=b[p]; p+=1; flags.append(f)
        if f&8:
            r=b[p]; p+=1; flags+= [f]*r
    xs=[];v=0
    for f in flags:
        if f&2:
            d=b[p]; p+=1; v+= d if f&16 else -d
        elif not f&16:
            v+=s16(b,p); p+=2
        xs.append(v)
    ys=[];v=0
    for f in flags:
        if f&4:
            d=b[p]; p+=1; v+= d if f&32 else -d
        elif not f&32:
            v+=s16(b,p); p+=2
        ys.append(v)
    out=[];st=0
    for en in ends:
        out.append(list(zip(xs[st:en+1],ys[st:en+1]))); st=en+1
    return out

def area(pts):
    """Shoelace on the point set (approximates the outline)."""
    a=0.0; n=len(pts)
    for i in range(n):
        x1,y1=pts[i]; x2,y2=pts[(i+1)%n]
        a+=x1*y2-x2*y1
    return abs(a)/2.0

def analyse(path, chars="IHlT"):
    b=open(path,'rb').read()
    t=tables(b)
    head=t['head'][0]; upm=u16(b,head+18); fmt=s16(b,head+50)
    maxp=t['maxp'][0]; ng=u16(b,maxp+4)
    loc=loca(b,t,ng,fmt)
    ids=glyph_ids(b,t,chars)
    rows=[]
    for ch in chars:
        g=ids.get(ch,0)
        if not g: continue
        cs=contours(b,t,loc,g)
        if cs is None: continue
        tot=sum(area(c) for c in cs)
        pts=sum(len(c) for c in cs)
        # normalise area by (upm^2) so fonts compare
        rows.append((ch,len(cs),pts,tot,tot/(upm*upm)))
    return upm,rows


# THE VERDICT

THRESHOLD = 0.005   # an order of magnitude below the lowest contour reading

def verdict(path):
    upm, rows = analyse(path)
    if not rows:
        return None, "no simple glyphs found for I/H/l/T"
    print("  upm=%d" % upm)
    worst = 1e9
    for ch, nc, pts, a, na in rows:
        print("    %s  contours=%d  points=%2d  area=%10.0f  normalised=%.5f"
              % (ch, nc, pts, a, na))
        worst = min(worst, na)
    if worst < THRESHOLD:
        return "CENTERLINE", "min normalised area %.5f < %.3f" % (worst, THRESHOLD)
    return "CONTOURS", "min normalised area %.5f >= %.3f" % (worst, THRESHOLD)

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("usage: python3 centerline-probe-v1.py <font.ttf> [more.ttf ...]")
        sys.exit(2)
    verdicts = {}
    for p in sys.argv[1:]:
        print("=== %s ===" % p.split("/")[-1])
        try:
            v, why = verdict(p)
        except Exception as e:
            v, why = None, "PARSE FAILED: %r" % (e,)
        print("  VERDICT: %s  (%s)" % (v, why))
        verdicts[p.split("/")[-1]] = v
    print("=== SUMMARY ===")
    for k, v in verdicts.items():
        print("  %-40s %s" % (k, v))
    vals = set(verdicts.values())
    print("  UNANIMOUS: %s" % ("yes -> " + vals.pop() if len(vals) == 1 else "NO - mixed, report it"))
    print("=== CENTERLINE-PROBE-V1 DONE ===")
