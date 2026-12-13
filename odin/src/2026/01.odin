package main

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"


main :: proc() {
	fmt.println("example:")
	solve_for_file("../../../inputs/2026/01_example.txt")
	fmt.println("------")
	fmt.println("real:")
	solve_for_file("../../../inputs/2026/01_input.txt")
	fmt.println("------")
}

solve_for_file :: proc(path: string) {
	nums, ok := read_lines_uint(path)
	if !ok {
		fmt.eprintfln("read_lines_uint failed")
		return
	}
	defer delete(nums)

	count_dic := create_count_dic(nums[:])
	defer delete(count_dic)

	top_3 := find_top_3(count_dic)
	fmt.println("TOP 3: ", top_3, mult_array(top_3))
	bot_3 := find_bottom_3(count_dic)
	fmt.println("BOTTOM 3: ", bot_3, mult_array(bot_3))
}

create_count_dic :: proc(nums: []uint) -> map[uint]uint {
	count_dic := make(map[uint]uint)
	for n in nums {
		count_dic[n] += 1
	}
	return count_dic
}

find_top_3 :: proc(count_dic: map[uint]uint) -> [3]uint {
	top_3: [3]uint // the key of the top counts
	for key, val in count_dic {
		for i in 0 ..< 3 {
			if val > count_dic[top_3[i]] {
				for j := 2; j > i; j -= 1 do top_3[j] = top_3[j - 1] // shift down
				top_3[i] = key
				break
			}
		}
	}
	return top_3
}

find_bottom_3 :: proc(count_dic: map[uint]uint) -> [3]uint {
	bot_3: [3]uint // the key of the bottom counts
	for key, val in count_dic {
		for i in 0 ..< 3 {
			// NOTE: if the dic return 0 val, we consider this a 'no-op' so we replace this slot with our value
			// i.e. we don't support zero value count
			if count_dic[bot_3[i]] == 0 || val < count_dic[bot_3[i]] {
				for j := 2; j > i; j -= 1 do bot_3[j] = bot_3[j - 1] // shift down
				bot_3[i] = key
				break
			}
		}
	}
	return bot_3
}

mult_array :: proc(arr: [3]uint) -> uint {
	result: uint = 1
	for el in arr {
		result *= el
	}
	return result
}


read_lines_uint :: proc(filepath: string) -> ([dynamic]uint, bool) {
	data, err := os.read_entire_file(filepath, context.allocator)
	if err != nil {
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
