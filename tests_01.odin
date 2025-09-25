package test

import "core:fmt"

print :: fmt.println

main :: proc() {
	// --- Your Original Example (with a fix for printing addresses) ---
	fmt.println("--- Array Copying (Value Type Behavior) ---")
	a_list := [?]int{1, 2, 3, 4, 5}
	b_list := a_list // This CREATES A COPY of a_list.

	// To get the memory address, cast the pointer to `rawptr`
	// You can take the address of the whole array `&a_list`
	// or just its first element `&a_list[0]`, which is more common.
	fmt.println("Address of a_list:", rawptr(&a_list[0]))
	fmt.println("Address of b_list:", rawptr(&b_list[0]))
	fmt.println("Notice the addresses are different!")

    print("")
	fmt.println("ID of a_list:", id(&a_list))
	fmt.println("ID of b_list:", id(&b_list))

	b_list[0] = 100 // This only modifies the copy, `b_list`.

	fmt.println("a_list after change:", a_list) // Unchanged: [1, 2, 3, 4, 5]
	fmt.println("b_list after change:", b_list) // Changed:   [100, 2, 3, 4, 5]

	fmt.println("---------------------------------------------")

	// --- How to Make a Reference Using a Pointer ---
	fmt.println("\n--- Pointer Reference (Reference Type Behavior) ---")
	c_list := [?]int{10, 20, 30}
	
	// `d_ptr` does not hold the array, it holds the MEMORY ADDRESS of `c_list`.
	d_ptr := &c_list

	fmt.println("Address of c_list:", rawptr(&c_list[0]))
	fmt.println("Address stored in d_ptr:", rawptr(d_ptr))
	fmt.println("Notice the addresses are the same!")

	print(id(&c_list)) // 0xC3284FF638
	print(id(d_ptr))   // 0xC3284FF638 (same address! Address may be different per run)

	// When you modify through the pointer, you change the original data.
	// Odin lets you use array-like index access directly on a pointer to an array.
	d_ptr^[0] = 999 

	fmt.println("c_list after change via pointer:", c_list) // Changed: [999, 20, 30]
	// Printing `d_ptr` directly would show the address, to see the data you "dereference" it with `^`.
	fmt.println("Data at d_ptr:", d_ptr^) // Changed: [999, 20, 30]
}


