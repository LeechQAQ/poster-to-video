#!/usr/bin/env sh
set -eu

SOURCE_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)/skills/poster-to-video"
TARGET_ROOT="${CODEX_SKILLS_DIR:-$HOME/.codex/skills}"
TARGET_DIR="$TARGET_ROOT/poster-to-video"

mkdir -p "$TARGET_ROOT"
rm -rf "$TARGET_DIR"
cp -R "$SOURCE_DIR" "$TARGET_DIR"

printf 'Installed poster-to-video skill to: %s\n' "$TARGET_DIR"
printf 'Invoke it with: $poster-to-video\n'
