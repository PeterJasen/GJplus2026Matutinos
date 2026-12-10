// Variables
var _hX = obj_hand.x
var _hY = obj_hand.y
var _vhX = obj_valve_handle.x
var _vhY = obj_valve_handle.y
var _orDir = 0
var _dirToHandle = (point_direction(mouse_x, mouse_y, _vhX, _vhY) - 90)
var _diffAngleHandler = (angle_difference(_dirToHandle, image_angle))

image_speed = 0

// State switch

switch (state) {
	case HandState.Free:
		image_index = 0
		image_angle = 0
		obj_valve_handle.is_dragging = false
				
		// Checks for unused assets
		if instance_exists(obj_indicator) {
			instance_destroy(obj_indicator)
		};
			
		// Hand angle
		if point_distance(mouse_x, mouse_y, _vhX, _vhY) < 160 {
			var _oldIm = image_angle
			if 60 <= image_angle {
				image_angle = min(60, image_angle)
			}
			else if -60 >= image_angle {
				image_angle = max(-60, image_angle)
			}
			else {
				image_angle += _diffAngleHandler * 0.1
			};
	
		} else { 
			image_angle = lerp(image_angle, _orDir , 0.2)
		};

		// Check for follow
		if point_distance(mouse_x, mouse_y, _vhX, _vhY) < 80 {
			obj_hand.x = lerp(_hX, _vhX, 0.4)
			obj_hand.y = lerp(_hY, _vhY, 0.4)
			if mouse_check_button_pressed(mb_left) {
				state = HandState.Holding
			};
		} else {
			obj_hand.x = lerp(_hX, mouse_x, 0.4)
			obj_hand.y = lerp(_hY, mouse_y, 0.4)	
		};
	break;
	
	case HandState.Holding:
		image_index = 1
		obj_valve_handle.is_dragging = true
		
		// Create indicator
		if !instance_exists(obj_indicator) {
			instance_create_layer(mouse_x, mouse_y, "Instances", obj_indicator)
		};
		
		// Check
		if mouse_check_button_released(mb_left) {
			state = HandState.Free
		};
		if point_distance(mouse_x, mouse_y, _vhX, _vhY) < 210 {
			obj_hand.x = lerp(mouse_x, _vhX, 0.97)
			obj_hand.y = lerp(mouse_y, _vhY, 0.97)
			} else {
				state = HandState.Free
		};
	break;
}