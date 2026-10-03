#!/bin/sh
set -eu
printf 'probe_start_utc='; date -u '+%Y-%m-%dT%H:%M:%SZ'
id
uname -a
printf 'node_path='; command -v node
printf 'node_version='; node -p 'process.versions.node'
printf 'node_modules_abi='; node -p 'process.versions.modules'
printf 'npm_version='; npm --version
printf 'cc_path='; command -v cc
cc --version | head -1
printf 'cxx_path='; command -v c++
c++ --version | head -1
printf 'make_path='; command -v make
make --version | head -1
printf 'python_path='; command -v python3
python3 --version
dpkg-query -W gcc g++ make python3 python3-minimal libc6-dev
printf 'network_interfaces='; ls /sys/class/net
printf 'local_headers=/usr/local/include/node\n'
test -f /usr/local/include/node/node_version.h
test -f /usr/local/include/node/node.h
test -f /usr/local/include/node/node_api.h
sha256sum /usr/local/include/node/node_version.h /usr/local/include/node/node.h /usr/local/include/node/node_api.h
work=$(mktemp -d)
cd "$work"
cat > header-check.c <<'EOF'
#include <stdio.h>
#include <node_version.h>
#include <node_api.h>
int main(void) {
  printf("%d.%d.%d %d\n", NODE_MAJOR_VERSION, NODE_MINOR_VERSION,
         NODE_PATCH_VERSION, NODE_MODULE_VERSION);
  return 0;
}
EOF
cat > cpp-check.cc <<'EOF'
#include <node.h>
#include <node_api.h>
static_assert(NODE_MAJOR_VERSION == 24, "expected Node 24 headers");
int main() { return 0; }
EOF
cat > Makefile <<'EOF'
all: header-check cpp-check
header-check: header-check.c
	$(CC) -Wall -Wextra -Werror -I/usr/local/include/node header-check.c -o header-check
cpp-check: cpp-check.cc
	$(CXX) -std=c++20 -I/usr/local/include/node cpp-check.cc -o cpp-check
EOF
make
./cpp-check
headers=$(./header-check)
runtime=$(node -p 'process.versions.node + " " + process.versions.modules')
printf 'compiled_headers=%s\nruntime=%s\n' "$headers" "$runtime"
test "$headers" = "$runtime"
printf 'toolchain_probe=PASS\n'
printf 'scope=unsigned development prototype; no fixture install, external download, addon load or database acceptance\n'
printf 'probe_end_utc='; date -u '+%Y-%m-%dT%H:%M:%SZ'
