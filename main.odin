package main

import "core:fmt"
import "core:mem"
import "day_1"
import "day_2"
import "day_3"

main :: proc() {
	when ODIN_DEBUG {
		track: mem.Tracking_Allocator
		mem.tracking_allocator_init(&track, context.allocator)
		context.allocator = mem.tracking_allocator(&track)

		defer {
			if len(track.allocation_map) > 0 {
				fmt.eprintf("=== %v allocations not freed: ===\n", len(track.allocation_map))
				for _, entry in track.allocation_map {
					fmt.eprintf("- %v bytes @ %v\n", entry.size, entry.location)
				}
			}
			mem.tracking_allocator_destroy(&track)
		}
	}

	fmt.println("Advent of code 2026")
	fmt.printfln("Day one solution (highest): %d, and (lowest): %d", day_1.solve())
	fmt.printfln(
		"Day two solution, robot distance is: %d, rearranged distance is: %d",
		day_2.solve(),
	)
	fmt.printfln("Day three solution (squares): %d, and (squares + rotations): %d", day_3.solve())
}
