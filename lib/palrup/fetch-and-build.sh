#!/bin/bash

source ../base-build-functions.sh
dirname="PalRUP-Check"

branchorcommit="4921fe4d498fcecd44a9daa4b9165dc8aced88fc" # .vg support
fetch_and_extract $dirname CMakeLists.txt https://github.com/Seva-Vaskin/PalRUP-Check/archive/${branchorcommit}.zip

sed -i 's/-Werror//g' CMakeLists.txt

echo "[$dirname] Building ..."
mkdir -p build
cd build
cmake .. -DCMAKE_BUILD_TYPE=RELEASE
make -j
chmod +x pal_launcher.sh
chmod +x pal.sh
cd ..
echo "[$dirname] Build complete"

if ! [ -z "$1" ]; then
    echo "[$dirname] cp compress-proof.sh $1/"
    cp compress-proof.sh "$1/"
fi
