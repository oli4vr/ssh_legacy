#!/bin/bash
# Set version and paths
OPENSSL_VERSION=3.0.19
CDIR=$(pwd)
ROOT_DIR="/opt/ssh-legacy"
BUILD_DIR="${CDIR}/build"
DIST_DIR="${CDIR}/dist"

mkdir -p "$ROOT_DIR" "$BUILD_DIR" "$DIST_DIR"

# Download and build OpenSSL statically
if [ ! -f "$DIST_DIR/openssl-$OPENSSL_VERSION.tar.gz" ]; then
  curl -L -o "$DIST_DIR/openssl-$OPENSSL_VERSION.tar.gz" \
    "https://www.openssl.org/source/openssl-$OPENSSL_VERSION.tar.gz"
fi

tar -xzf "$DIST_DIR/openssl-$OPENSSL_VERSION.tar.gz" -C "$BUILD_DIR"
cd "$BUILD_DIR/openssl-$OPENSSL_VERSION"

# Configure for static linking (no shared libraries)
./config --prefix="$ROOT_DIR" --openssldir="$ROOT_DIR" no-shared no-tests -fPIC

make -j $(nproc)
make install   

