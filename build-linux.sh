#!/usr/bin/env bash
# Builds the 32-bit Linux plugin into build-linux/.
set -euo pipefail
cd "$(dirname "$0")"

HL2SDKCSS="${HL2SDKCSS:-$PWD/hl2sdk-css}"
OUT=build-linux
mkdir -p "$OUT"

g++ -m32 -std=gnu++11 -O2 -fPIC -fpermissive -w \
	-DPOSIX -DLINUX -D_LINUX -DGNUC -DNDEBUG -DCOMPILER_GCC -DCOMPILER_GCC32 -DSOURCE_ENGINE=6 \
	-I"$HL2SDKCSS/public" -I"$HL2SDKCSS/public/tier0" -I"$HL2SDKCSS/public/tier1" -Isourcehook_source \
	-shared -static-libstdc++ -static-libgcc \
	-o "$OUT/tickrate_enabler.so" \
	serverplugin_empty.cpp sourcehook_source/*.cpp \
	-L"$HL2SDKCSS/lib/public/linux" -l:tier1_i486.a -ltier0_srv -lvstdlib_srv -lm -ldl

cp tickrate_enabler.vdf "$OUT/"
