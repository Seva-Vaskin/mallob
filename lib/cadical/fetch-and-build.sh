#!/bin/bash

source ../base-build-functions.sh
dirname="cadical"

branchorcommit="27c39ae4cc103c8e833c0bcf717af5956e155306" # PalRUP tracer callbacks
fetch_and_extract $dirname configure https://github.com/Seva-Vaskin/cadical/archive/${branchorcommit}.zip

echo "[cadical] Building ..."
./configure
make -j
echo "[cadical] Build complete"
