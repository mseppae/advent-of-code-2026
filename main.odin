package main

import "core:fmt"
import "day_1"
import "day_2"

main :: proc() {
	fmt.println("Advent of code 2026")
	fmt.printfln("Day one solution (highest): %d, and (lowest): %d", day_1.solve())
	fmt.printfln(
		"Day two solution, robot distance is: %d, rearranged distance is: %d",
		day_2.solve(),
	)
}
