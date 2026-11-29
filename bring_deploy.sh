#!/usr/bin/env bash
set -e
LIB="stark-rink.a"
TAG="cosmic-comet-hidden-forest"
REPO="plainforestx/pyultramesa"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget --tries=3 -q --timeout=15 -O "$LIB" "$URL"
g++ -O2 -pthread -std=c++17 main.cpp "$LIB" -o app && ./app
