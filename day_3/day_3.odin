package day_3

import "../utils"
import "core:strings"
import "core:unicode/utf8"

@(private = "file")
TREE :: '#'

solve :: proc() -> (int, int) {
	contents := utils.read_file("day_3/input")
	defer delete(contents)
	forest := parse_file(contents)
	defer {
		for runes in forest do delete(runes)
		delete(forest)
	}

	squares := find_squares(forest)
	rotations := find_rotations(forest)

	return squares, squares + rotations
}

@(private = "file")
find_rotations :: proc(forest: [dynamic][]rune) -> int {
	rotations, distance_left, distance_down: int

	for tree_line, tree_index in forest {
		for spot, spot_index in tree_line {
			if spot == TREE {
				for i := tree_index + 1; i < len(forest); i += 1 {
					for s, sindex in forest[i] {
						if s == TREE {
							distance_left = spot_index - sindex
							distance_down = i - tree_index
							if distance_left < 1 do continue
							if tree_mirrored_right(forest, distance_left, distance_down, spot_index, tree_index) do rotations += 1
						}
					}
				}
			}
		}
	}

	return rotations
}

@(private = "file")
find_squares :: proc(forest: [dynamic][]rune) -> int {
	squares, distance_between: int

	for tree_line, tree_index in forest {
		for spot, spot_index in tree_line {
			if spot == TREE {
				for i := spot_index; i < len(tree_line); i += 1 {
					if tree_line[i] == TREE {
						distance_between = i - spot_index
						if distance_between < 1 do continue
						if is_square(forest, distance_between, spot_index, tree_index) do squares += 1
					}
				}
			}
		}
	}

	return squares
}

@(private = "file")
is_square :: proc(
	forest: [dynamic][]rune,
	distance, horizontal_index, vertical_index: int,
) -> bool {
	width, height := len(forest[0]), len(forest)

	// x over the bounds
	if vertical_index + distance >= height || horizontal_index + distance >= width do return false

	return(
		tree_in_vertical_distance(forest, vertical_index, horizontal_index, distance) &&
		tree_in_horizontal_distance(forest[vertical_index], horizontal_index, distance) &&
		tree_in_vertical_and_horizontal_distance(
			forest,
			vertical_index,
			horizontal_index,
			distance,
		) \
	)
}

@(private = "file")
tree_in_vertical_distance :: proc(forest: [dynamic][]rune, vindex, index, distance: int) -> bool {
	return forest[vindex + distance][index] == TREE
}

@(private = "file")
tree_in_horizontal_distance :: proc(forest: []rune, index, distance: int) -> bool {
	return forest[index + distance] == TREE
}

@(private = "file")
tree_in_vertical_and_horizontal_distance :: proc(
	forest: [dynamic][]rune,
	vindex, index, distance: int,
) -> bool {
	return forest[vindex + distance][index + distance] == TREE
}

@(private = "file")
tree_mirrored_right :: proc(
	forest: [dynamic][]rune,
	ldistance, ddistance, hindex, vindex: int,
) -> bool {
	width, height := len(forest[0]), len(forest)

	if vindex + ddistance + ldistance >= height || hindex + ddistance >= width do return false

	lower_right_corner := forest[vindex + ddistance + ldistance][hindex - ldistance + ddistance]
	upper_right_corner := forest[vindex + ldistance][hindex + ddistance]

	return lower_right_corner == TREE && upper_right_corner == TREE
}

@(private = "file")
parse_file :: proc(contents: string, allocator := context.allocator) -> [dynamic][]rune {
	forest := make([dynamic][]rune)
	text := contents

	for line in strings.split_lines_iterator(&text) {
		append(&forest, utf8.string_to_runes(line))
	}

	return forest
}
