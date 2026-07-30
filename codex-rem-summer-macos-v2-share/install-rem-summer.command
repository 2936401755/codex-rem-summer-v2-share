#!/bin/bash

set -euo pipefail

script_dir="$(cd -- "$(dirname -- "$0")" && pwd)"
source_dir="$script_dir/rem-summer"
source_manifest="$source_dir/pet.json"
source_spritesheet="$source_dir/spritesheet.webp"
codex_home="${CODEX_HOME:-$HOME/.codex}"
target_base="$codex_home/pets"
target_dir="$target_base/rem-summer"
expected_hash="4344B826DA93FFF53F50705B6BE0B1FD33BAC338891C314078F9450608007468"

fail() {
  printf "\n安装失败：%s\n" "$1" >&2
  exit 1
}

file_hash() {
  if command -v shasum >/dev/null 2>&1; then
    shasum -a 256 "$1" | awk '{print toupper($1)}'
  elif command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$1" | awk '{print toupper($1)}'
  else
    fail "系统中未找到 shasum 或 sha256sum。"
  fi
}

[ -f "$source_manifest" ] || fail "安装包缺少 rem-summer/pet.json。"
[ -f "$source_spritesheet" ] || fail "安装包缺少 rem-summer/spritesheet.webp。"

grep -Eq '"id"[[:space:]]*:[[:space:]]*"rem-summer"' "$source_manifest" ||
  fail "pet.json 中的宠物 ID 不正确。"
grep -Eq '"spriteVersionNumber"[[:space:]]*:[[:space:]]*2' "$source_manifest" ||
  fail "pet.json 中的精灵图版本不正确。"
grep -Eq '"spritesheetPath"[[:space:]]*:[[:space:]]*"spritesheet.webp"' "$source_manifest" ||
  fail "pet.json 中的精灵图路径不正确。"

actual_hash="$(file_hash "$source_spritesheet")"
[ "$actual_hash" = "$expected_hash" ] ||
  fail "精灵图校验失败，文件可能不完整或已被修改。"

mkdir -p "$target_base"

if [ -e "$target_dir" ]; then
  timestamp="$(date '+%Y%m%d-%H%M%S')"
  backup_dir="$target_base/rem-summer.backup-$timestamp-$$"
  mv "$target_dir" "$backup_dir"
  printf "已备份旧版本：%s\n" "$backup_dir"
fi

cp -R "$source_dir" "$target_dir"

installed_hash="$(file_hash "$target_dir/spritesheet.webp")"
[ "$installed_hash" = "$expected_hash" ] ||
  fail "复制后的文件校验失败。"

printf "\n夏日蕾姆安装成功。\n"
printf "安装位置：%s\n" "$target_dir"
printf "请使用 Command + Q 完全退出并重新打开 Codex，然后进入 Settings → Pets 选择夏日蕾姆。\n"
printf "选择后输入 /pet，或在命令菜单中选择 Wake Pet。\n\n"

if [ "${CODEX_PET_INSTALL_NONINTERACTIVE:-0}" != "1" ]; then
  read -r -p "按回车键关闭…" _
fi
