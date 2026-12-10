// Creates sprite
var xShake = obj_valve.orX - obj_valve._xval
var yShake = obj_valve.orY - obj_valve._yval

draw_sprite(sprt_valve_hold, 0, x + (xShake), y + (yShake));