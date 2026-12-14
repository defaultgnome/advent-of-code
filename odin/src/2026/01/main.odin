package main

import "core:fmt"
import "core:slice"
import "core:strconv"
import "core:strings"

EXAMPLE :: #load("../../../../inputs/2026/01_example.txt", string)
INPUT :: #load("../../../../inputs/2026/01_input.txt", string)

main :: proc() {
	fmt.println("example:")
	solve_for_file(EXAMPLE)
	fmt.println("------")
	fmt.println("real:")
	solve_for_file(INPUT)
	fmt.println("------")
}

solve_for_file :: proc(data: string) {
	nums, ok := parse_uints(data)
	if !ok {
		fmt.eprintfln("read_lines_uint failed")
		return
	}
	defer delete(nums)

	counts := make(map[uint]uint)
	for n in nums {
		counts[n] += 1
	}
	defer delete(counts)

	entries, _ := slice.map_entries(counts)
	defer delete(entries)
	slice.sort_by(entries, proc(a, b: slice.Map_Entry(uint, uint)) -> bool {
		return a.value > b.value
	})
	top := entries[:3]
	bot := entries[len(entries) - 3:]

	fmt.println("TOP 3:", prod_keys(top))
	fmt.println("BOTTOM 3:", prod_keys(bot))
}

prod_keys :: proc(entries: []slice.Map_Entry(uint, uint)) -> uint {
	p: uint = 1
	for e in entries do p *= e.key
	return p
}

parse_uints :: proc(s: string) -> (nums: [dynamic]uint, ok: bool) {
	defer if !ok do delete(nums)
	it := s
	for line in strings.split_lines_iterator(&it) {
		append(&nums, strconv.parse_uint(line) or_return)
	}
	return nums, true
}
