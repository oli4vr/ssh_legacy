#!/bin/bash
ZLIB_VERSION=1.2.3.9
ROOT_DIR="/opt/ssh-legacy"
BUILD_DIR="$(pwd)/build"
DIST_DIR="$(pwd)/dist"

mkdir -p $ROOT_DIR
mkdir -p $BUILD_DIR
mkdir -p $DIST_DIR

rm -rf $BUILD_DIR/zlib*

# Download and extract zlib
curl -L -o "$DIST_DIR/zlib-$ZLIB_VERSION.tar.gz" "https://github.com/madler/zlib/archive/refs/tags/v${ZLIB_VERSION}.tar.gz"
tar -xzf "$DIST_DIR/zlib-$ZLIB_VERSION.tar.gz" -C "$BUILD_DIR"
cd "$BUILD_DIR/zlib-$ZLIB_VERSION"

mkdir build
cmake -S . -B build -DSKIP_INSTALL_LIBRARIES=ON -DBUILD_SHARED_LIBS=OFF -DCMAKE_POSITION_INDEPENDENT_CODE=ON -DCMAKE_INSTALL_PREFIX="$ROOT_DIR"
cmake --build build --config Release
cmake --install build --config Release

mkdir ${ROOT_DIR}/lib64 2>/dev/null
cp $(find . -name 'libz.a') ${ROOT_DIR}/lib64

