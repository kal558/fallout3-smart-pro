#!/bin/bash
# Builds the Smart Pro program on Windows (Git Bash) with nothing but Rust and Zig on the PATH:
#   rustup target add aarch64-unknown-linux-gnu
#   bash build/build-arm.sh
set -e
cd "$(dirname "$0")/.."
export CARGO_TARGET_DIR="${CARGO_TARGET_DIR:-$PWD/target-arm}"
mkdir -p "$CARGO_TARGET_DIR"
rustc -O build/armld.rs -o "$CARGO_TARGET_DIR/armld.exe"
export CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_LINKER="$(cygpath -w "$CARGO_TARGET_DIR/armld.exe")"
export CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_RUSTFLAGS="-C target-cpu=cortex-a53"
# Fallout 3's rules (skills, levels) on top of NVForever
git -C nvforever apply --reverse --check ../build/fallout3-rules.patch 2>/dev/null || git -C nvforever apply ../build/fallout3-rules.patch
(cd newvitas && cargo build --release -p newvitas --target aarch64-unknown-linux-gnu)
mkdir -p port/fallout3
cp "$CARGO_TARGET_DIR/aarch64-unknown-linux-gnu/release/newvitas" port/fallout3/fallout3
# zig's linker has no Cortex-A53 erratum 843419 fix
python build/a53scan.py port/fallout3/fallout3 --fix
