t() { s=$(date +%s); "$@"; rc=$?; echo "rc=$rc seconds=$(( $(date +%s) - s )) :: $*"; }
echo "=== POS 1: go mod download (build list, checksums from go.sum)"
t go mod download
echo "=== POS 2: go mod verify"
t go mod verify
echo "=== POS 3: go build ./..."
t go build ./...
echo "=== POS 4: a module not in go.sum, so the checksum database is consulted through the proxy"
cd /tmp && t go mod download -json golang.org/x/text@v0.15.0 | grep -E '"(Path|Version|Sum|Error)"'
echo "=== module cache in the guest"; du -sh "$(go env GOMODCACHE)"
