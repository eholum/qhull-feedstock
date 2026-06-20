#!/bin/sh

CMAKE_GENERATOR="Unix Makefiles"

cmake ${CMAKE_ARGS} -G "$CMAKE_GENERATOR" \
    -DCMAKE_BUILD_TYPE:STRING=Release \
    -DCMAKE_INSTALL_PREFIX:PATH=${PREFIX} \
    -DBUILD_STATIC_LIBS=OFF

make -j${CPU_COUNT}
make install

# The qhull-static build provides the full set of cmake configs, so let that handle
# the exports
rm -rf ${PREFIX}/lib/cmake/Qhull
