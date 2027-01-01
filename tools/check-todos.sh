#!/usr/bin/env bash
# 统计每个 期/父目录/工程 里还没做的 TODO Vxx-n
# 用法: bash tools/check-todos.sh [期、父目录或工程名过滤]
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
FILTER="${1:-}"
total=0

printf '%-38s %-6s %s\n' "期/父目录/工程" "剩余" "编号"
printf '%-38s %-6s %s\n' "--------------------------------------" "------" "--------------------------------"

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
      case "$label" in
        *"$FILTER"*) ;;
        *) continue ;;
      esac
      # 只统计 .gd 脚本里的 TODO V 标记
      ids=$(grep -rhoE 'TODO V[0-9]{2}-[0-9]+' "$dir" --include='*.gd' --include='*.gdshader' 2>/dev/null | awk '{print $2}' | sort -u)
      count=$(printf '%s\n' "$ids" | grep -c . )
      if [ "$count" -gt 0 ]; then
        printf '%-38s %-6s %s\n' "$label" "$count" "$(printf '%s' "$ids" | tr '\n' ' ')"
      else
        printf '%-38s %-6s %s\n' "$label" "0" "✔ 全部完成"
      fi
      total=$((total + count))
    done
  done
done

echo
echo "剩余 TODO 合计: $total"
if [ "$total" -eq 0 ]; then
  echo "可以按 questions/self-check-anchors.md 逐条验收了。"
fi
