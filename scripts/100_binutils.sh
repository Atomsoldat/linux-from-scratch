#!/bin/bash
set -euo pipefail

build_dir=$(mktemp -d)
sources_dir='./sources/13.0'
package='binutils-2.46.0'
archive="${package}.tar.xz"

trap "rm -rf ${build_dir}" EXIT

if [[ ! -d "$sources_dir" ]]; then
    true
    # TODO: this
    # handle fetching / unpacking the sources tarball
fi

cp "${sources_dir}"/"${archive}" "${build_dir}"
cd "${build_dir}"
tar -xJf "${archive}"
cd binutils-2.46.0

# building in a subdir is recommended by the upstream
mkdir -v build
cd build

echo "INFO: Running configure script for binutils..."
../configure --prefix=$LFS/tools \
    --with-sysroot=$LFS \
    --target=$LFS_TGT \
    --disable-nls \
    --enable-gprofng=no \
    --disable-werror \
    --enable-new-dtags \
    --enable-default-hash-style=gnu

echo "INFO: Compiling binutils..."
make

echo "INFO: Installing binutils..."
make install
echo "INFO: binutils script executed SUCCESFULLY"

