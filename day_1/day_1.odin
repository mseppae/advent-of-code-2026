package day_1

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"

solve :: proc() -> (highest: int, lowest: int) {
	file_content, read_error := os.read_entire_file("day_1/input", context.allocator)
	defer delete(file_content)

	if read_error != nil {
		fmt.eprintln("Day 1: reading the input file failed", read_error)
		os.exit(1)
	}

	highest_sort := proc(a, b: slice.Map_Entry(string, int)) -> bool {
		return a.value > b.value
	}

	lowest_sort := proc(a, b: slice.Map_Entry(string, int)) -> bool {
		return a.value < b.value
	}

	entries := read_entries(string(file_content))
	defer delete(entries)

	high := sort_entries(entries, highest_sort)
	defer delete(high)

	low := sort_entries(entries, lowest_sort)
	defer delete(low)

	return multiple(high), multiple(low)
}

@(private = "file")
read_entries :: proc(
	file_content: string,
	allocator := context.allocator,
) -> []slice.Map_Entry(string, int) {
	text := file_content
	counted := make(map[string]int, allocator)
	defer delete(counted)

	for line in strings.split_lines_iterator(&text) {
		counted[line] = counted[line] + 1
	}

	entries, err := slice.map_entries(counted, allocator)
	if err != nil {
		fmt.eprintln("Day 1: mapping file entries failed", err)
		os.exit(1)
	}

	return entries
}

@(private = "file")
sort_entries :: proc(
	entries: []slice.Map_Entry(string, int),
	sort: proc(a, b: slice.Map_Entry(string, int)) -> bool,
	allocator := context.allocator,
) -> [dynamic]int {
	slice.sort_by(entries, sort)

	sorted_entries := make([dynamic]int, allocator)

	for entry in entries[:3] {
		key := parse_to_int(entry.key)
		append(&sorted_entries, key)
	}

	return sorted_entries
}

@(private = "file")
parse_to_int :: proc(a: string) -> int {
	parsed, ok := strconv.parse_int(a)

	if !ok {
		fmt.eprintln("Day 1: failed to convert string")
		os.exit(1)
	}

	return parsed
}

@(private = "file")
multiple :: proc(entries: [dynamic]int) -> int {
	if len(entries) < 3 {
		fmt.eprintln("Day 1: input data too small")
		os.exit(1)
	}
	return entries[0] * entries[1] * entries[2]
}
