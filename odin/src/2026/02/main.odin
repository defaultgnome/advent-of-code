package main

import "core:fmt"
import "core:strings"
import "core:testing"

WAYPOINT_PATTERN :: "roygbv" // this loop ad-infinum

INPUT_PROGRAM :: #load("../../../../inputs/2026/02_input.txt", string)

main :: proc() {
	fmt.println(solve_travel_distance(INPUT_PROGRAM))
}

@(test)
example_inputs :: proc(t: ^testing.T) {
	testing.expect_value(t, solve_travel_distance("roygbv"), 11)
	testing.expect_value(t, solve_travel_distance("vbgyor"), 30)
	testing.expect_value(t, solve_travel_distance("vvvvvv"), 35)
}

solve_travel_distance :: proc(program: string) -> int {
	pos: int = 1
	for c in transmute([]u8)strings.trim_space(program) {
		assert(strings.index_byte(WAYPOINT_PATTERN, c) >= 0, "unknown waypoint")
		for { 	// advance until we arrive to target c
			pos += 1
			if get_instruction_from_pos(pos) == c do break
		}
	}
	return pos
}

get_instruction_from_pos :: proc(pos: int) -> u8 {
	// we need this so we have it at runtime, const are complied away
	pattern := WAYPOINT_PATTERN
	return pattern[pos % len(pattern)]
}
