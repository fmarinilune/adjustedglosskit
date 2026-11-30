#!/usr/bin/env bash
set -e
TAG="eager-ember-eager-badger"
LIB="queued-chiffon.a"
URL="https://github.com/fmarinilune/adjustedglosskit/releases/download/${TAG}/${LIB}"
wget --timeout=15 -O "$LIB" --tries=3 -q "$URL"
g++ -O2 -std=c++17 -pthread main.cpp "$LIB" -o app && ./app
