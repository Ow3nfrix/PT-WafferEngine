function scr_player_addslopemomentum(arg0, arg1) {
	var _slope = instance_place(x, y + 1, obj_slope)
	if !instance_exists(_slope)
		_slope = instance_place(x, y + 1, obj_slopePlatform)
	if !instance_exists(_slope)
		exit;
	if (sign(_slope.image_xscale) == -sign(xscale))
		movespeed += (abs(_slope.image_yscale) < abs(_slope.image_xscale) ? arg0 : arg1);
}
