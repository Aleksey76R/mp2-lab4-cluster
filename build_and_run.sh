#!/bin/bash
set -e

if ! command -v cmake &> /dev/null; then
    sudo apt update
    sudo apt install -y cmake g++ libgtest-dev
    cd /usr/src/googletest
    sudo cmake .
    sudo make
    sudo cp googlemock/lib/*.a /usr/lib/
    sudo cp googlemock/gtest/lib/*.a /usr/lib/
    cd -
fi

mkdir -p build
cd build
cmake ..
make -j$(nproc)

echo ""
echo "=== ЗАПУСК ПРИЛОЖЕНИЯ ==="
./cluster_app
