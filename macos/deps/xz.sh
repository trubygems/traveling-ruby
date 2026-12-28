# https://github.com/tukaani-project/xz/releases
NAME=xz
VERSION=5.8.5
URL=https://github.com/tukaani-project/xz/releases/download/v$VERSION/xz-$VERSION.tar.gz
# The newest release, for scripts/update-deps.sh: <page> <regex>
LATEST='https://api.github.com/repos/tukaani-project/xz/releases?per_page=100 "tag_name":\s*"v(?<version>\d+\.\d+\.\d+)"'
SHA256=7393bd41ebac79c9817547f27b599a55db5574978f5902453f5a9e6665fec789
DEPS=

function build()
{
	fetch
	cd xz-$VERSION
	configure --disable-static --disable-xzdec --disable-lzmadec --disable-lzmainfo \
		--disable-lzma-links --disable-scripts --disable-doc --disable-nls
	run make -j$CONCURRENCY
	run make install-strip
	rpath_id liblzma.5.dylib
	run test -x "$RUNTIME_DIR/bin/xzcat"
}
