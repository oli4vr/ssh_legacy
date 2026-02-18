#!/bin/bash
CDIR=$(pwd)
ROOT_DIR="/opt/ssh-legacy"
BUILD_DIR="${CDIR}/build"
DIST_DIR="${CDIR}/dist"

OPENSSH_VERSION=V_8_4_P1

rm -rf ${BUILD_DIR}/openssh*
find ${ROOT_DIR} -name '*.so*' -exec rm {} \;
curl -L -o "$DIST_DIR/openssh-$OPENSSH_VERSION.tar.gz" \
  "https://github.com/openssh/openssh-portable/archive/refs/tags/$OPENSSH_VERSION.tar.gz"
tar -xzf "$DIST_DIR/openssh-$OPENSSH_VERSION.tar.gz" -C "$BUILD_DIR"
cd "$BUILD_DIR/openssh-portable-$OPENSSH_VERSION"

cp "$ROOT_DIR/lib64/libcrypto.a" .
cp "$ROOT_DIR/lib64/libssl.a" .
cp $(find $BUILD_DIR -name libz.a) .

cd "$BUILD_DIR/openssh-portable-$OPENSSH_VERSION"

export LIBRARY_PATH="${ROOT_DIR}/lib:${ROOT_DIR}/lib64"

cp ${ROOT_DIR}/include/bsd/readpassphrase.h ${ROOT_DIR}/include

autoreconf
./configure \
  --prefix="$ROOT_DIR" \
  --sysconfdir="$ROOT_DIR/etc/ssh" \
  --exec-prefix="$ROOT_DIR" \
  --with-privsep-user=nobody \
  --with-privsep-path="${ROOT_DIR}/empty" \
  --with-ssl-dir="${ROOT_DIR}" \
  --with-zlib="${ROOT_DIR}/lib64/zlib.a" \
  --without-openssl-header-check \
  --without-zlib-version-check \
  --disable-etc-default-login \
  --disable-strip \
  --without-zlib-version-check \
  CPPFLAGS="-I${ROOT_DIR}/include -O3 -fno-pie -fno-pic" \
  LDFLAGS="-L${ROOT_DIR/}lib -L${ROOT_DIR/}lib64 -no-pie" \
  LIBS="-lssl -lcrypto -lz -lpthread -lbsd -lmd"

make -j $(nproc)
make install   
