# https://github.com/Kitware/CMake/releases/
NAME=cmake
VERSION=4.5.2
URL=https://github.com/Kitware/CMake/releases/download/v$VERSION/cmake-$VERSION-macos-universal.tar.gz
# The newest release, for scripts/update-deps.sh: <page> <regex>
LATEST='https://api.github.com/repos/Kitware/CMake/releases?per_page=100 "tag_name":\s*"v(?<version>\d+\.\d+\.\d+)"'
SHA256=55d0cc30ab949dfa074a84cce5b90b45554ed035e032cd6470bc8dae09e86778
DEPS=

# Kitware's universal build; building CMake from source took longer than
# everything else put together
function build()
{
	fetch
	run mkdir -p "$RUNTIME_DIR/bin" "$RUNTIME_DIR/share"
	run cp -R cmake-$VERSION-macos-universal/CMake.app/Contents/bin/. "$RUNTIME_DIR/bin/"
	run cp -R cmake-$VERSION-macos-universal/CMake.app/Contents/share/. "$RUNTIME_DIR/share/"
}
