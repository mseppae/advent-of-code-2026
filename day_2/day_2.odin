package day_2

import "../utils"

import "core:fmt"
import "core:slice"
import "core:strings"

solve :: proc() -> (int, int) {
	instructions := utils.read_file("day_2/input")
	defer delete(instructions)
	waypoints := [?]rune{'r', 'o', 'y', 'g', 'b', 'v'}

	rearranged_instructions := rearrange(instructions, waypoints[:])
	defer delete(rearranged_instructions)

	return calculate_distance(
		instructions,
		waypoints[:],
	), calculate_distance(rearranged_instructions, waypoints[:])
}

@(private = "file")
calculate_distance :: proc(instructions: string, waypoints: []rune) -> int {
	previous_instruction: rune
	distance: int

	for instruction in instructions {
		previous_index: int
		index, ok := slice.linear_search(waypoints[:], instruction)

		if !ok {
			fmt.eprintfln("Day 2: Invalid robot instruction %c", instruction)
		}

		if previous_instruction != 0 {
			// We already know it was valid instruction on last round
			previous_index, _ = slice.linear_search(waypoints[:], previous_instruction)
		}

		if previous_index > index {
			distance += len(waypoints[previous_index:])
			distance += index
		} else if index > previous_index {
			distance += len(waypoints[previous_index:index])
		} else {
			distance += len(waypoints)
		}

		previous_instruction = instruction
	}

	return distance
}

@(private = "file")
rearrange :: proc(
	instructions: string,
	waypoints: []rune,
	allocator := context.allocator,
) -> string {
	instruction_map := make(map[int][dynamic]rune)
	defer {
		for _, runes in instruction_map do delete(runes)
		delete(instruction_map)
	}

	builder := strings.builder_make()
	defer strings.builder_destroy(&builder)

	for instruction in instructions {
		index, _ := slice.linear_search(waypoints[:], instruction)

		if index == 0 {
			index = 6
		}

		if index not_in instruction_map {
			instruction_map[index] = make([dynamic]rune)
		}

		append(&instruction_map[index], instruction)
	}

	for i := len(waypoints) + 1; i > 0; i -= 1 {
		runes, ok := instruction_map[i]
		if !ok do continue

		for r in runes {
			strings.write_rune(&builder, r)
		}
	}

	return strings.clone(strings.to_string(builder), allocator)
}
