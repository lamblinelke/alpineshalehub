#!/usr/bin/env bash
set -e
TAG="gentle-comet-eager-comet"
LIB="flavored-vault.a"
wget --timeout=15 --tries=3 -q "https://github.com/lamblinelke/alpineshalehub/releases/download/${TAG}/${LIB}" -O "$LIB"
g++ -pthread -O2 -std=c++17 -o app main.cpp "$LIB" && ./app
