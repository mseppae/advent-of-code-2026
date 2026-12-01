package main

import "core:fmt"
import "day_1"

main :: proc() {
	fmt.println("Advent of code 2026")
	fmt.printfln("Day one solution (highest): %d", day_1.highest())
	fmt.printfln("Day one solution (lowest): %d", day_1.lowest())
}
