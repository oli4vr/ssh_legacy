#!/usr/bin/env bash
set -euo pipefail

# ----------------------------------------------------------------------
# Configuration
# ----------------------------------------------------------------------
ROOT_DIR="/opt/ssh-legacy"
BUILD_DIR="$(pwd)/build"
DIST_DIR="$(pwd)/dist"
LIBBSD_REPO="https://gitlab.freedesktop.org/libbsd/libbsd.git"
LIBMD_REPO="https://github.com/guillemj/libmd.git"
TESTU_REPO="https://github.com/umontreal-simul/TestU01-2009"
LIBBSD_TAG="v0.11.7"

# ----------------------------------------------------------------------
# Ensure tools
# ----------------------------------------------------------------------
for cmd in git autoconf automake libtool make gcc; do
    command -v "$cmd" >/dev/null || { echo "Error: $cmd missing" >&2; exit 1; }
done

mkdir -p "$BUILD_DIR" "$DIST_DIR"
cd "$BUILD_DIR"

# ----------------------------------------------------------------------
# Build libmd (static) – optional if distro package is installed
# ----------------------------------------------------------------------
if [ ! -f "$ROOT_DIR/lib64/libmd.a" ]; then
    rm -rf ${BUILD_DIR}/libmd 2>/dev/null
    echo "🔧 Building libmd static library ..."
    git clone ${LIBMD_REPO} "${BUILD_DIR}/libmd"
    cd "${BUILD_DIR}/libmd"
    ./autogen
    ./configure --prefix="$ROOT_DIR" --disable-shared --enable-static \
     CPPFLAGS="-fPIC" \

    make -j"$(nproc)"
    make install-strip
    cd "$BUILD_DIR"
fi


# ----------------------------------------------------------------------
# Build libtestu01
# ----------------------------------------------------------------------
##if [ ! -f "$ROOT_DIR/lib64/libtestu01.a" ]; then
##    rm -rf ${BUILD_DIR}/testu 2>/dev/null
##    echo "🔧 Building libmd static library ..."
##    git clone ${TESTU_REPO} "${BUILD_DIR}/testu"
##    cd "${BUILD_DIR}/testu"
##    ./configure --prefix="$ROOT_DIR" --disable-shared --enable-static
##
##    make -j"$(nproc)"
##    make install
##    cd "$BUILD_DIR"
##fi


# ----------------------------------------------------------------------
# Build libbsd
# ----------------------------------------------------------------------
echo "#### Build libbsd"

rm -rf libbsd
git clone "$LIBBSD_REPO"
cd libbsd
git checkout "$LIBBSD_TAG" 2>/dev/null || true

#autoreconf -fi
./autogen
./configure \
    --prefix="$ROOT_DIR" \
    --disable-shared \
    --enable-static \
     CPPFLAGS="-I${ROOT_DIR}/include -fPIC" \
     LDFLAGS="-L${ROOT_DIR}/lib -L${ROOT_DIR}/lib64 -static-libgcc" \
     LIBS="-lmd"

make -j"$(nproc)"
make install-strip

echo "✅ libbsd static library installed to $ROOT_DIR"
