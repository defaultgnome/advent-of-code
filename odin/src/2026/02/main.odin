package main

import "core:fmt"

WAYPOINT_PATTERN :: "roygbv" // this loop ad-infinum

INPUT_PROGRAM :: #load("../../../../inputs/2026/02_input.txt", string)


main :: proc() {
	fmt.println("examples:")
	fmt.println("roygbv -", solve_travel_distance("roygbv")) // solution: 11
	fmt.println("vbgyor -", solve_travel_distance("vbgyor")) // solution: 30
	fmt.println("vvvvvv -", solve_travel_distance("vvvvvv")) // solution: 35
	fmt.println("------")
	fmt.println("real:")
	fmt.println(solve_travel_distance(INPUT_PROGRAM))
	fmt.println("------")
}

solve_travel_distance :: proc(program: string) -> uint {
	pos: uint = 1 // start at 1 "red"
	for instruction in program {
		if instruction == '\n' {continue}
		assert(
			instruction == 'r' ||
			instruction == 'o' ||
			instruction == 'y' ||
			instruction == 'g' ||
			instruction == 'b' ||
			instruction == 'v',
			"must be one of valid rune value",
		)
		for { 	// advance until we arrive to target instruction
			pos += 1
			if get_instruction_from_pos(pos) == instruction {
				break
			}
		}
	}
	return pos
}

get_instruction_from_pos :: proc(pos: uint) -> rune {
	pattern := WAYPOINT_PATTERN
	return rune(pattern[pos % len(pattern)])
}
