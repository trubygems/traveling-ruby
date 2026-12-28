# https://github.com/ccache/ccache/releases
NAME=ccache
VERSION=4.14.4
URL=https://github.com/ccache/ccache/releases/download/v$VERSION/ccache-$VERSION-darwin.tar.gz
# The newest release, for scripts/update-deps.sh: <page> <regex>
LATEST='https://api.github.com/repos/ccache/ccache/releases?per_page=100 "tag_name":\s*"v(?<version>\d+\.\d+\.\d+)"'
SHA256=de1429cbcd37d761c5b01153aa99f6f7df7b9a6796d0bd6661bea72782954c72
DEPS=

# Upstream's universal binary. internal/bin/cc uses it for every later unit.
function build()
{
	fetch
	run mkdir -p "$RUNTIME_DIR/bin"
	run cp ccache-$VERSION-darwin/ccache "$RUNTIME_DIR/bin/"
}
