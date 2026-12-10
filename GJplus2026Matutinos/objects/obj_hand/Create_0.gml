// Depth
depth = -201

// Hides mouse
window_set_cursor(cr_none)

// Variables
is_dragging = false

//Hand states
enum HandState {
	Free,
	Holding
}

state = HandState.Free