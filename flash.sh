#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"
./build.sh

# -x: start the program right after loading
~/.pico-sdk/picotool/2.3.1/picotool/picotool load -x build/picoboo.uf2
