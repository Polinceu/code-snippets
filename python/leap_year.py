#!/usr/bin/env python3
"""判断某年是不是闰年。

用法:
    python3 leap_year.py <年份>
"""
import sys


def is_leap(year):
    return year % 4 == 0 and (year % 100 != 0 or year % 400 == 0)


def main():
    if len(sys.argv) != 2:
        print(f"用法: {sys.argv[0]} <年份>")
        sys.exit(1)
    try:
        year = int(sys.argv[1])
    except ValueError:
        print("请输入一个年份")
        sys.exit(1)
    print(f"{year} 是闰年" if is_leap(year) else f"{year} 不是闰年")


if __name__ == "__main__":
    main()
