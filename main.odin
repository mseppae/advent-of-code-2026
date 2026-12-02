package main

import "core:fmt"
import "day_1"

main :: proc() {
	fmt.println("Advent of code 2026")
	fmt.printfln("Day one solution (highest): %d, and (lowest): %d", day_1.solve())
}
