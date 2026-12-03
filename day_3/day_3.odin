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

	return squares, 0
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
parse_file :: proc(contents: string, allocator := context.allocator) -> [dynamic][]rune {
	forest := make([dynamic][]rune)
	text := contents

	for line in strings.split_lines_iterator(&text) {
		append(&forest, utf8.string_to_runes(line))
	}

	return forest
}
