if (minigame_chosen = Minigame.SpinEngine) {
	// Variables
	var _roomMid_x = room_width / 2;
	var _roomMid_y = room_height / 2;
	var _fixX = 450;
	var _fixY = 260;
	var _barW = 60;
	var _barH = 500;

	var _topleftX  = _roomMid_x + _fixX;
	var _topleftY  = _roomMid_y - _fixY;
	var _botrightX = _topleftX + _barW;
	var _botrightY = _topleftY + _barH;

	var _fillY = relerp(5, 355, global.currentSteam, _botrightY, _topleftY);

	var _objtleftX = _topleftX - 1;
	var _objFillY = relerp(5, 355, global.goalSteam, _botrightY, _topleftY);
	var _objrightY = _objFillY + 25;

	show_debug_message(_objFillY);

	draw_rectangle(_topleftX, _topleftY, _botrightX, _botrightY, true);  // Outline
	draw_rectangle(_topleftX, _fillY, _botrightX, _botrightY, false);    // Fill

	draw_rectangle_colour(_objtleftX, _objFillY, _botrightX, _objrightY, c_red, c_red, c_red, c_red, false) //Objective

	// Check for valve range
	if (_fillY > _objFillY) && (_fillY < _objFillY + 30) {
		obj_valve.atRange = true
	}
	else obj_valve.atRange = false
};