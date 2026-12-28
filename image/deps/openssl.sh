# https://openssl-library.org/source/ (the 3.5 series is LTS)
NAME=openssl
VERSION=3.5.10
URL=https://github.com/openssl/openssl/releases/download/openssl-$VERSION/openssl-$VERSION.tar.gz
# The newest release, for scripts/update-deps.sh: <page> <regex>
LATEST='https://api.github.com/repos/openssl/openssl/releases?per_page=100 "tag_name":\s*"openssl-(?<version>3\.5\.\d+)"'
SHA256=809c73022dfbda5dc7c6c6908cb838d59cbbace61c02f4e6b5cbf0b3c456ca03
# Built against: zlib

function build()
{
	fetch
	cd openssl-$VERSION
	# shellcheck disable=SC2086
	run ./Configure --prefix="$PREFIX" --libdir=lib --openssldir="$PREFIX/openssl" \
		threads zlib no-shared no-tests no-docs $STATICLIB_CFLAGS $LDFLAGS
	run make -j"$CONCURRENCY"
	run make install_sw

	cd "$PREFIX"
	run strip bin/openssl
	run mkdir -p /hbb/bin
	run mv bin/openssl /hbb/bin/
	run rm bin/c_rehash
	# Static libcrypto needs these libraries too
	run sed -i 's/^Libs:.*/Libs: -L${libdir} -lcrypto -lz -ldl -lpthread/' lib/pkgconfig/libcrypto.pc
	run sed -i '/^Libs.private:.*/d' lib/pkgconfig/libcrypto.pc
}
