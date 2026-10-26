import sys,re
sys.path.insert(0,'.')
from pathlib import Path
src=Path(sys.argv[1]).read_text()
cur=None;n=0;bad=0
for line in src.splitlines()+["# %%"]:
    if re.match(r"# %%",line):
        if cur is not None:
            kind,lines=cur
            if kind=="code":
                if len(lines)>28: print("cell",n,"lines",len(lines));bad+=1
                for l in lines:
                    if len(l)>66: print("cell",n,"cols",len(l),l);bad+=1
            else:
                w=sum(len(l[2:].split()) for l in lines)
                if w>80: print("md cell",n,"words",w);bad+=1
                for l in lines:
                    if not l.startswith("# ") and l!="#": print("md bad line",l);bad+=1
        kind="markdown" if "[markdown]" in line else "code"; cur=(kind,[]); n+=1
    else: cur[1].append(line)
print("lint problems:",bad)
