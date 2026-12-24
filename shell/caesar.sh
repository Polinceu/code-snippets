#!/bin/bash
# 凯撒密码：对字母按指定位数移位加密（只处理英文字母）。
#
# 用法: bash caesar.sh <文本> <位数>
if [ $# -ne 2 ]; then
  echo "用法: $0 <文本> <位数>"
  exit 1
fi
text="$1"
shift_n="$2"
echo "$text" | tr 'a-zA-Z' "$(python3 -c "
import string
n = $shift_n % 26
low = string.ascii_lowercase
up = string.ascii_uppercase
print(low[n:] + low[:n] + up[n:] + up[:n])
")"
