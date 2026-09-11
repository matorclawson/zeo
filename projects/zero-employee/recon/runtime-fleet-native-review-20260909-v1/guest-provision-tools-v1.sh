set -eu
umask 077
test -z "${SSH_AUTH_SOCK:-}"
mounts=$(/sbin/mount)
if printf '%s\n' "$mounts" | /usr/bin/grep -qi virtiofs; then exit 97; fi
test ! -e "$HOME/.zeo-provision-tools-v1"
mkdir "$HOME/.zeo-provision-tools-v1"
cd "$HOME/.zeo-provision-tools-v1"
cat > payload.tar
test "$(shasum -a 256 payload.tar | cut -d ' ' -f1)" = b3a024161281feaea9a7d079a669dbf12a085ab45e475633dd6b724570802600
tar -xf payload.tar
test "$(shasum -a 256 woodpecker-cli | cut -d ' ' -f1)" = d3b31b10b5836c7d9d3cfa414e01db1eaeec16c9e6432d048e7b3266967e5571
test "$(shasum -a 256 go.tar.gz | cut -d ' ' -f1)" = 90493b3bbd5e10f91d12153198bf1994fd756399b4fec93b49b0c6e2acdeeb3e
test ! -e "$HOME/.local/go"
test ! -e "$HOME/.local/bin/woodpecker-cli"
mkdir -p "$HOME/.local/bin"
tar -xzf go.tar.gz -C "$HOME/.local"
cp woodpecker-cli "$HOME/.local/bin/woodpecker-cli"
chmod 700 "$HOME/.local/bin/woodpecker-cli"
ln -s ../go/bin/go "$HOME/.local/bin/go"
ln -s ../go/bin/gofmt "$HOME/.local/bin/gofmt"
"$HOME/.local/bin/go" version
"$HOME/.local/bin/woodpecker-cli" --version
shasum -a 256 "$HOME/.local/bin/woodpecker-cli" "$HOME/.local/go/bin/go"
