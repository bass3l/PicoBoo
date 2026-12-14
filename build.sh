#!/usr/bin/env bash
set -e

# Tools installed in ~/.pico-sdk are expected
TOOLS=~/.pico-sdk
export PATH=$TOOLS/toolchain/15_2_Rel1/bin:$TOOLS/cmake/v4.3.4/bin:$TOOLS/ninja/v1.13.2:$TOOLS/picotool/2.3.1/picotool:$PATH

cd "$(dirname "$0")"

if [ ! -f build/build.ninja ]; then
    cmake -S . -B build -G Ninja -Dpicotool_DIR=$TOOLS/picotool/2.3.1/picotool
fi

cmake --build build
