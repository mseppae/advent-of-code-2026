package utils

import "core:fmt"
import "core:os"
import "core:strings"

read_file :: proc(path: string, allocator := context.allocator) -> string {
	file_content, read_error := os.read_entire_file(path, allocator)
	defer delete(file_content)

	if read_error != nil {
		fmt.eprintln("Reading the input file failed", read_error)
		os.exit(1)
	}

	return strings.clone(strings.trim_space(string(file_content)), allocator)
}
