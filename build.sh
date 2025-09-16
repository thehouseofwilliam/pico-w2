#!/bin/bash

mkdir -p build
cmake -B build
make -C build -j4
cp build/main.uf2 /Volumes/RP2350/