package main

import "core:fmt"
import "core:slice"
import "core:strings"
import "core:testing"

WAYPOINT_PATTERN :: "roygbv" // this loop ad-infinum
WAYPOINT_PATTERN_DIST_SORT :: "rvbgyo" // derviced from pattern

INPUT_PROGRAM :: #load("../../../../inputs/2026/02_input.txt", string)

main :: proc() {
	fmt.println("Part 1:")
	fmt.println(solve_travel_distance(INPUT_PROGRAM))
	fmt.println("Part 2:")
	fmt.println(solve_travel_distance_rearranged(INPUT_PROGRAM))
}

@(test)
example_inputs :: proc(t: ^testing.T) {
	testing.expect_value(t, solve_travel_distance("roygbv"), 11)
	testing.expect_value(t, solve_travel_distance("vbgyor"), 30)
	testing.expect_value(t, solve_travel_distance("vvvvvv"), 35)
}

@(test)
example_inputs_rearrange :: proc(t: ^testing.T) {
	testing.expect_value(t, solve_travel_distance_rearranged("vrvbvg"), 33)
	testing.expect_value(t, solve_travel_distance_rearranged("groovyyoyo"), 55)
	testing.expect_value(t, solve_travel_distance_rearranged("roygbvroygbvroygbv"), 103)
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

solve_travel_distance_rearranged :: proc(program: string) -> int {
	bytes := slice.clone(transmute([]u8)program, context.temp_allocator)
	slice.sort_by(bytes, proc(a, b: u8) -> bool {
		return(
			strings.index_byte(WAYPOINT_PATTERN_DIST_SORT, a) <
			strings.index_byte(WAYPOINT_PATTERN_DIST_SORT, b) \
		)
	})
	return solve_travel_distance(string(bytes))
}

get_instruction_from_pos :: proc(pos: int) -> u8 {
	// we need this so we have it at runtime, const are complied away
	pattern := WAYPOINT_PATTERN
	return pattern[pos % len(pattern)]
}
