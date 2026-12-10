package main

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

main :: proc() {
	nums, ok := read_lines_uint("../../../inputs/2026/01_input.txt")
	if !ok {
		return
	}
	defer delete(nums)

	count_dic := make(map[uint]uint)
	defer delete(count_dic)
	for n in nums {
		count_dic[n] += 1
	}

	top_3: [3]uint // the key of the top counts
	for key, val in count_dic {
		// does the value is bigger than top_3? if yes, replace lowest
		#reverse for top, i in top_3 {
			if (val > count_dic[top]) {
				top_3[i] = key
				break
			}
		}
	}

	result: uint = 1
	for top in top_3 {
		result *= top
	}
	fmt.println(result)
}


read_lines_uint :: proc(filepath: string) -> ([dynamic]uint, bool) {
	data, ok := os.read_entire_file(filepath, context.allocator)
	if !ok {
		fmt.eprintfln("Failed to read file: %s", filepath)
		return nil, false
	}
	defer delete(data, context.allocator)

	nums: [dynamic]uint

	it := string(data)
	for line in strings.split_lines_iterator(&it) {
		clean_line := strings.trim_right(line, "\r")
		n, ok := strconv.parse_uint(clean_line)
		if !ok {
			fmt.eprintfln("Failed to parse sting to int: %s", clean_line)
			delete(nums)
			return nil, false
		}
		append(&nums, n)
	}
	return nums, true
}
