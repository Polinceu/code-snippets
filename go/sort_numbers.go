// 把命令行给的数字从小到大排序
// 用法: go run sort_numbers.go 5 2 8 1
package main

import (
	"fmt"
	"os"
	"sort"
	"strconv"
)

func main() {
	nums := []float64{}
	for _, a := range os.Args[1:] {
		if v, err := strconv.ParseFloat(a, 64); err == nil {
			nums = append(nums, v)
		}
	}
	if len(nums) == 0 {
		nums = []float64{5, 2, 8, 1}
	}
	sort.Float64s(nums)
	fmt.Println(nums)
}
