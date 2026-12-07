# https://github.com/libffi/libffi/releases/
NAME=libffi
VERSION=3.8.3
URL=https://github.com/libffi/libffi/releases/download/v$VERSION/libffi-$VERSION.tar.gz
# The newest release, for scripts/update-deps.sh: <page> <regex>
LATEST='https://api.github.com/repos/libffi/libffi/releases?per_page=100 "tag_name":\s*"v(?<version>\d+\.\d+\.\d+)"'
SHA256=ec4eced49619165c5a18a66b00a0a501250e74eb1b0e7b6547c8beabf95a98e2
DEPS=

function build()
{
	fetch
	cd libffi-$VERSION
	CFLAGS="-O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -Wall -fexceptions -fPIC" \
		configure --disable-static --enable-portable-binary
	run make -j$CONCURRENCY
	run make install-strip
	rpath_id libffi.8.dylib
}
