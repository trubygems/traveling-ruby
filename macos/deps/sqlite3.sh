# https://www.sqlite.org/download.html
NAME=sqlite3
VERSION=3550000
YEAR=2026
URL=https://www.sqlite.org/$YEAR/sqlite-autoconf-$VERSION.tar.gz
# The newest release, for scripts/update-deps.sh: <page> <regex>
LATEST='https://www.sqlite.org/download.html (?<year>\d{4})/sqlite-autoconf-(?<version>\d{7})\.tar\.gz'
SHA256=1d9c4569215c99f8e8e1c4a8aa405a89105de45bb1ce010a6bfba9dfa74049e8
DEPS=

function build()
{
	fetch
	cd sqlite-autoconf-$VERSION
	configure --disable-shared --disable-load-extension CFLAGS='-O2 -fPIC -fvisibility=hidden'
	run make -j$CONCURRENCY
	run make install
	run strip -S "$RUNTIME_DIR/lib/libsqlite3.a"
}
