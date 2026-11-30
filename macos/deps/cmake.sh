# https://github.com/Kitware/CMake/releases/
NAME=cmake
VERSION=4.5.1
URL=https://github.com/Kitware/CMake/releases/download/v$VERSION/cmake-$VERSION-macos-universal.tar.gz
# The newest release, for scripts/update-deps.sh: <page> <regex>
LATEST='https://api.github.com/repos/Kitware/CMake/releases?per_page=100 "tag_name":\s*"v(?<version>\d+\.\d+\.\d+)"'
SHA256=e1fb288543e4eb2a410e385ecebc64323bda51f0205782f2b094ccd5d572ca2d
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
