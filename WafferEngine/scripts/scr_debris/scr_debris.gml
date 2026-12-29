function create_debris(_x, _y, _spr) {
	var _debris = {
		x : _x,
		y : _y,
		sprite_index : _spr,
		image_index : irandom(sprite_get_number(_spr) - 1),
		image_blend : c_white,
		image_angle : irandom(270),
		image_speed : 0,
		image_alpha : 1,
		image_xscale : 1,
		image_yscale : 1,
        hsp: random_range(-4, 4),
        vsp: random_range(-5, -2),
		grav : 0.4,
		animated : false,
	}
	if _debris.animated {
		_debris.image_index = 0	
	}
	ds_list_add(global.debrisList, _debris)
	return _debris;
}