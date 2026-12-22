#!/usr/bin/env bash
set -e
REPO="thisisreesej/goalmondalgebra"
TAG="crimson-badger-calm-forest"
LIB="minute-liner.a"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget -O "$LIB" -q --timeout=15 --tries=3 "$URL"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
