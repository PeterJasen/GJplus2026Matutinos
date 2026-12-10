// Random seed
randomize();

// Variables
var room_middle_x = room_width / 2
var room_middle_y = room_height / 2

// Minigames states
enum Minigame {
	SpinEngine,
};

minigame_chosen = noone

// Handler
if (minigame_chosen = Minigame.SpinEngine) {
		
	// Variables tests
	global.currentSteam = irandom_range(5, 155);
	global.goalSteam = irandom_range(255, 355);
	global.radius = 240;
	
	var _xHandle = room_middle_x + lengthdir_x(global.radius, global.currentSteam);
	var _yHandle = room_middle_y + lengthdir_y(global.radius, global.currentSteam);
	var _xObjective = room_middle_x + lengthdir_x(global.radius, global.goalSteam);
	var _yObjective = room_middle_y + lengthdir_y(global.radius, global.goalSteam);
	
	// Creates and handles instances
	if (!instance_exists(obj_valve)) {
		instance_create_layer(room_middle_x, room_middle_y, "Instances", obj_valve)
	};
	
	if (!instance_exists(obj_valve_handle)) {
		instance_create_layer(_xHandle, _yHandle, "Instances", obj_valve_handle)
	};
	
	if (!instance_exists(obj_hand)) {
		instance_create_layer(room_middle_x, room_middle_y, "Instances", obj_hand)
	};

} else { currentGame = noone } ;