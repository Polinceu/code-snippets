#!/bin/bash
# 查星期几：输入日期，输出它是星期几。
#
# 用法: bash weekday.sh [YYYY-MM-DD，默认今天]
d="${1:-$(date +%Y-%m-%d)}"
if ! date -d "$d" +%Y-%m-%d >/dev/null 2>&1; then
  echo "日期格式错误，用 YYYY-MM-DD"
  exit 1
fi
echo "$d 是$(date -d "$d" +%A)"
