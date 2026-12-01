package day_1

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"

read_entries :: proc(sort: proc(a, b: slice.Map_Entry(string, int)) -> bool) -> [dynamic]int {
	file_content, read_error := os.read_entire_file("day_1/input", context.allocator)
	defer delete(file_content)

	if read_error != nil {
		fmt.eprintln("Day 1: reading the input file failed", read_error)
		os.exit(1)
	}

	text := string(file_content)
	counted := make(map[string]int)
	defer delete(counted)

	for line in strings.split_lines_iterator(&text) {
		counted[line] = counted[line] + 1
	}

	entries, err := slice.map_entries(counted)
	defer delete(entries)
	if err != nil {
		fmt.eprintln("Day 1: mapping file entries failed", err)
		os.exit(1)
	}

	slice.sort_by(entries, sort)

	sorted_entries := make([dynamic]int)

	for entry in entries[:3] {
		key := parse_to_int(entry.key)
		append(&sorted_entries, key)
	}

	return sorted_entries
}

parse_to_int :: proc(a: string) -> int {
	parsed, ok := strconv.parse_int(a)

	if !ok {
		fmt.eprintln("Day 1: failed to convert string")
		os.exit(1)
	}

	return parsed
}

highest :: proc() -> int {
	sort_order := proc(a, b: slice.Map_Entry(string, int)) -> bool {
		return a.value > b.value
	}
	entries := read_entries(sort_order)
	defer delete(entries)

	return entries[0] * entries[1] * entries[2]
}

lowest :: proc() -> int {
	sort_order := proc(a, b: slice.Map_Entry(string, int)) -> bool {
		return a.value < b.value
	}
	entries := read_entries(sort_order)
	defer delete(entries)

	return entries[0] * entries[1] * entries[2]
}
