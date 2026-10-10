#!/bin/bash
# read-only census of an org records repository at origin/main
d=$1; r=$(git -C "$d" rev-parse --verify -q origin/main || git -C "$d" rev-parse --verify -q main)
echo "#### $(git -C "$d" remote get-url origin)  main=$(git -C "$d" rev-parse --short $r) $(git -C "$d" log -1 --format=%ad --date=short $r)"
git -C "$d" ls-tree -r -l $r > /tmp/zl-tree.$$ 2>/dev/null
n=$(wc -l < /tmp/zl-tree.$$); bytes=$(awk '{s+=$4} END{print s}' /tmp/zl-tree.$$)
echo "files=$n bytes=$bytes commits=$(git -C "$d" rev-list --count $r) remote_branches=$(git -C "$d" branch -r | wc -l | tr -d ' ')"
echo "-- by extension (count, MB)"; awk '{p=$5; e=p; sub(/.*\//,"",e); if (e ~ /\./) {sub(/.*\./,"",e)} else e="(none)"; c[e]++; s[e]+=$4} END{for(k in c) printf "%7d %8.1f %s\n", c[k], s[k]/1048576, k}' /tmp/zl-tree.$$ | sort -rn | head -10
echo "-- top level (count)"; awk '{p=$5; sub(/\/.*/,"",p); c[p]++} END{for(k in c) printf "%7d %s\n", c[k], k}' /tmp/zl-tree.$$ | sort -rn | head -15
echo "-- projects/<p> (count) top 12"; awk '$5 ~ /^projects\// {split($5,a,"/"); c[a[2]]++} END{for(k in c) printf "%7d %s\n", c[k], k}' /tmp/zl-tree.$$ | sort -rn | head -12
echo "-- second level under projects/*/ (kinds)"; awk '$5 ~ /^projects\/[^\/]+\/[^\/]+\// {split($5,a,"/"); c[a[3]]++} END{for(k in c) printf "%7d %s\n", c[k], k}' /tmp/zl-tree.$$ | sort -rn | head -15
echo "-- SOW files: $(grep -cE '/sow/.*\.md$' /tmp/zl-tree.$$)  evidence files: $(grep -c '/evidence/' /tmp/zl-tree.$$)  md files: $(grep -cE '\.md$' /tmp/zl-tree.$$)"
echo "-- depth distribution"; awk '{n=gsub(/\//,"/",$5); c[n]++} END{for(k in c) printf "depth %d: %d\n", k, c[k]}' /tmp/zl-tree.$$ | sort -t' ' -k2 -n | head -12
echo "-- largest 5"; sort -k4 -rn /tmp/zl-tree.$$ | head -5 | awk '{printf "%8.1f MB %s\n", $4/1048576, $5}'
echo "-- md files with YAML frontmatter status (sample of 400)"; git -C "$d" ls-tree -r --name-only $r | grep -E '\.md$' | awk 'NR%((NR>400)?1:1)==0' | head -400 > /tmp/zl-md.$$
fm=0; for f in $(cat /tmp/zl-md.$$); do git -C "$d" show "$r:$f" 2>/dev/null | head -1 | grep -q '^---$' && fm=$((fm+1)); done; echo "frontmatter: $fm of $(wc -l < /tmp/zl-md.$$)"
rm -f /tmp/zl-tree.$$ /tmp/zl-md.$$
