#!/usr/bin/env bash
# 一键跑全部 期/父目录/工程：先编辑器导入（class_name 工程必需），再无头跑 40 帧看有没有脚本错误
# 用法: bash tools/run-all.sh /path/to/Godot_v4.x-stable_linux.x86_64
set -u

GODOT="${1:-}"
if [ -z "$GODOT" ] || [ ! -x "$GODOT" ]; then
  echo "用法: bash tools/run-all.sh /path/to/Godot_v4.x-stable_linux.x86_64"
  echo "Godot 下载: https://github.com/godotengine/godot/releases"
  exit 1
fi

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ok=0; bad=0; failed=""

"$GODOT" --version

for phase_dir in "$ROOT"/[0-9][0-9]/; do
  [ -d "$phase_dir" ] || continue
  phase="$(basename "$phase_dir")"
  for parent_dir in "$phase_dir"*/; do
    [ -d "$parent_dir" ] || continue
    parent="$(basename "$parent_dir")"
    for dir in "$parent_dir"*/; do
      [ -f "${dir}project.godot" ] || continue
      name="$(basename "$dir")"
      label="$phase/$parent/$name"
      project_dir="${dir%/}"
      # 用到 class_name 的工程必须先在编辑器里导入一次，否则首次运行报 Could not find type
      if grep -rq '^class_name' "$project_dir" --include='*.gd'; then
        "$GODOT" --headless --path "$project_dir" --editor --quit >/dev/null 2>&1
      fi

      out="$("$GODOT" --headless --path "$project_dir" --quit-after 40 2>&1)"
      # 过滤掉引擎版本行、空行、TODO 警告（那是故意留的）、回溯缩进行
      err="$(printf '%s\n' "$out" | grep -viE "^Godot Engine|^$|WARNING: TODO|at: push_warning|GDScript backtrace|^\s+\[[0-9]+\]" | grep -iE "ERROR|SCRIPT ERROR|Parse Error|Invalid")"

      if [ -n "$err" ]; then
        bad=$((bad + 1)); failed="$failed $label"
        echo "✗ $label"
        printf '%s\n' "$err" | head -8 | sed 's/^/    /'
      else
        ok=$((ok + 1))
        echo "✓ $label"
      fi
    done
  done
done

echo
echo "通过 $ok / $((ok + bad))"
if [ "$bad" -gt 0 ]; then
  echo "有问题:$failed"
  echo "注意：尚未实现 TODO 的地方只应出现 WARNING: TODO，不应出现 SCRIPT ERROR。"
  exit 1
fi
echo "全部无脚本错误。TODO 还没写完的工程照样会通过——这只证明「骨架能跑」。"
