set -eu
job="$HOME/zeo-ci-jobs/6c7628568f49b02192b4d1eb4c7045ffa05b5d625ac927efe2e53f619cac728a"
bin="$job/work/build/ci-image-qualification/bin"
case "$bin" in /*) ;; *) exit 1;; esac
walk="$bin"
while :; do
 test ! -L "$walk"
 test -d "$walk"
 stat -c 'DIRECTORY %n uid=%u gid=%g mode=%a dev=%d ino=%i' "$walk"
 test "$walk" != / || break
 walk=$(dirname "$walk")
done
test "$(realpath -e "$bin")" = "$bin"
printf 'BINDPATH %s\n' "$bin"
test -f "$job/outcome"
test ! -L "$job/outcome"
printf 'OUTCOME '
cat "$job/outcome"
for name in zeo zeo-bootstrap zeo-cutover; do
 path="$bin/$name-darwin-arm64"
 test -f "$path"
 test ! -L "$path"
 stat -c 'FILE %n uid=%u gid=%g mode=%a bytes=%s dev=%d ino=%i' "$path"
 sha256sum "$path"
done
