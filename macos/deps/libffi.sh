# https://github.com/libffi/libffi/releases/
NAME=libffi
VERSION=3.8.2
URL=https://github.com/libffi/libffi/releases/download/v$VERSION/libffi-$VERSION.tar.gz
# The newest release, for scripts/update-deps.sh: <page> <regex>
LATEST='https://api.github.com/repos/libffi/libffi/releases?per_page=100 "tag_name":\s*"v(?<version>\d+\.\d+\.\d+)"'
SHA256=a699fda2b090c4b46cb79cf60c4dacfce480eb05742c0de66acf3af174a47f92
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
