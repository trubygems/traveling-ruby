# https://github.com/libffi/libffi/releases
NAME=libffi
VERSION=3.8.2
URL=https://github.com/libffi/libffi/releases/download/v$VERSION/libffi-$VERSION.tar.gz
# The newest release, for scripts/update-deps.sh: <page> <regex>
LATEST='https://api.github.com/repos/libffi/libffi/releases?per_page=100 "tag_name":\s*"v(?<version>\d+\.\d+\.\d+)"'
SHA256=a699fda2b090c4b46cb79cf60c4dacfce480eb05742c0de66acf3af174a47f92

function build()
{
	fetch
	cd libffi-$VERSION
	run ./configure --prefix="$PREFIX" --libdir="$PREFIX/lib" --disable-shared --enable-static \
		--with-pic=yes --disable-dependency-tracking --disable-docs \
		CFLAGS="$STATICLIB_CFLAGS"
	run make -j"$CONCURRENCY"
	run make install-strip
}
