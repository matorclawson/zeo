#!/bin/bash
# Cases for the r11 §4.2 mirror-source rule in pomar-gh-hook.sh.
H=$HOME/zeo/bin/pomar-gh-hook.sh
t() {
	printf '%s' "$2" | jq -Rs '{tool_input:{command:.}}' | "$H" >/dev/null 2>&1
	r=$?
	printf '%-5s want=%s got=%s  %s\n' "$([ "$r" = "$1" ] && echo PASS || echo FAIL)" "$1" "$r" "$2"
}
echo "=== $(date -u +%FT%TZ) r11 §4.2 cases"
t 2 'pomar mirror sync -name p -url https://github.com/zeroemployeeorg/pomar.git'
t 2 'pomar mirror sync -name o -url https://github.com/rodriveracom/org-zeroemployeeorg.git'
t 0 'pomar mirror sync -name zero-employee -url https://github.com/rodriveracom/zero-employee.git'
t 0 'pomar mirror sync -name zeoconnect -url https://github.com/rodriveracom/zeoconnect.git'
t 0 '~/zeo/bin/zgh pr view 9 -R zeroemployeeorg/pomar'
