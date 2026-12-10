// Positions
var _centerX = obj_hand.x;
var _centerY = obj_hand.y;

var _radius = point_distance(_centerX, _centerY, mouse_x, mouse_y);

// Follows the mouse
var _mouseAngle = point_direction(_centerX, _centerY, mouse_x, mouse_y);
x = _centerX + lengthdir_x(_radius, _mouseAngle);
y = _centerY + lengthdir_y(_radius, _mouseAngle);