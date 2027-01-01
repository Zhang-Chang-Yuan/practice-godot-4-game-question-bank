#!/usr/bin/env bash
# 统计每个题目里还没做的 TODO Vxx-n
# 用法: bash tools/check-todos.sh [期或题目名过滤]
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
FILTER="${1:-}"
total=0

printf '%-36s %-6s %s\n' "questions/期/题目" "剩余" "编号"
printf '%-36s %-6s %s\n' "------------------------------------" "------" "--------------------------------"

for phase_dir in "$ROOT"/questions/[0-9][0-9]/; do
  [ -d "$phase_dir" ] || continue
  phase="$(basename "$phase_dir")"
  for dir in "$phase_dir"*/; do
    [ -f "${dir}project.godot" ] || continue
    name="$(basename "$dir")"
    label="questions/$phase/$name"
    case "$label" in
      *"$FILTER"*) ;;
      *) continue ;;
    esac
    # 只统计 .gd 脚本里的 TODO V 标记
    ids=$(grep -rhoE 'TODO V[0-9]{2}-[0-9]+' "$dir" --include='*.gd' --include='*.gdshader' 2>/dev/null | awk '{print $2}' | sort -u)
    count=$(printf '%s\n' "$ids" | grep -c . )
    if [ "$count" -gt 0 ]; then
      printf '%-36s %-6s %s\n' "$label" "$count" "$(printf '%s' "$ids" | tr '\n' ' ')"
    else
      printf '%-36s %-6s %s\n' "$label" "0" "✔ 全部完成"
    fi
    total=$((total + count))
  done
done

echo
echo "剩余 TODO 合计: $total"
if [ "$total" -eq 0 ]; then
  echo "可以按 questions/self-check-anchors.md 逐条验收了。"
fi
