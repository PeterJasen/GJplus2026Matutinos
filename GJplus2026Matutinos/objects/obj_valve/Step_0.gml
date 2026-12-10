// Makes the handle move
if (!instance_exists(obj_valve_handle)) {
	exit
};
	
// Rotate according to valve_handle
var _handlePull = point_direction(x, y, obj_valve_handle.x, obj_valve_handle.y)
image_angle = _handlePull

// Animates it
if (shake) { 
	_xval = orX + choose(-shake_magnitude, shake_magnitude); 
    _yval = orY + choose(-shake_magnitude, shake_magnitude); 
    x = _xval
    y = _yval
} 

if !atRange {
	shake = true
}
else {
	x = orX
	y = orY
	shake = false
}