#!/usr/bin/env bash
# Usage: SRC=<kernel source> OUT=<output dir> CLANG=<clang-r377782d dir> GCC=<aarch64-linux-android-4.9 dir> ./build.sh
set -euo pipefail
: "${SRC:?}" "${OUT:?}" "${CLANG:?}" "${GCC:?}"
HERE=$(cd "$(dirname "$0")"; pwd)
# clang/bin/clang is a Python 2 wrapper, call the compiler itself
C=$(ls "$CLANG"/bin/clang.real "$CLANG"/bin/clang-10 2>/dev/null | head -1)
X="$GCC/bin/aarch64-linux-android-"
# the source calls "python"; python3 works
mkdir -p "$OUT/tools"; ln -sf "$(command -v python3)" "$OUT/tools/python"; export PATH="$OUT/tools:$PATH"
export PROJECT_NAME=m23xq LOCALVERSION=
cd "$SRC"
M=(make -j"$(nproc)" O="$OUT" ARCH=arm64 CROSS_COMPILE="$X" REAL_CC="$C" CC="$C" HOSTCC="${HOSTCC:-gcc-13 -fcommon}" CLANG_TRIPLE=aarch64-linux-gnu- CONFIG_SECTION_MISMATCH_WARN_ONLY=y DTC_EXT="$SRC/tools/dtc")
cp "$HERE/m23xq_hyperos.config" "$OUT/.config"
"${M[@]}" olddefconfig
"${M[@]}" "${@:-Image}"
