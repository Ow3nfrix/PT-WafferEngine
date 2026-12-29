function create_collect(_x, _y, _spr, _val) {
	with obj_hud {
		array_push(collects, {
			x : _x - camera_get_view_x(view_camera[0]),
			y : _y - camera_get_view_y(view_camera[0]),
			sprite_index : _spr,
			image_index : 0,
			value : _val,
		})	
	}
}