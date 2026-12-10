// Positions
var _handX = obj_hand.x;
var _handY = obj_hand.y;

// Move while holding
if (is_dragging) {
    var _mouseAngle = clamp(point_direction(obj_valve.x, obj_valve.y, _handX, _handY), 5, 355);
	
    x = obj_valve.x + lengthdir_x(global.radius, _mouseAngle);
    y = obj_valve.y + lengthdir_y(global.radius, _mouseAngle);

    global.currentSteam = _mouseAngle;
}
