#!/usr/bin/env bash
set -e
TAG="crimson-garden-hidden-comet"
LIB="proud-drift.a"
wget --timeout=15 --tries=3 -q "https://github.com/bodenschatzkory/libfueledslab/releases/download/${TAG}/${LIB}" -O "$LIB"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
