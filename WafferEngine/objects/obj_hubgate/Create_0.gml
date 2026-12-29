pizza = false
depth = 100
image_speed = 0
image_index = 0
xscroll = 0
scr_create_uparrowhitbox();
drawParallax = function() {
	if string_pos("boss", level) {
		var _x = x + remap(camera_get_view_x(view_camera[0]) + (960 * 0.5), x - (960 * 0.5), x + (960 * 0.5), -30, 30)
		draw_sprite(sprite_index, 2, _x - sprite_width, y)	
		draw_sprite(sprite_index, 2, _x, y)	
		draw_sprite(sprite_index, 2, _x + sprite_width, y)	
		exit;
	}
	for (var i = 0; i < 3; i++) {
		var _scroll = (xscroll * (0.1 * (i + 1)))
		_scroll %= sprite_width
		var _xx = x + _scroll
		draw_sprite(sprite_index, 2 + i, _xx - sprite_width, y)		
		draw_sprite(sprite_index, 2 + i, _xx, y)	
		draw_sprite(sprite_index, 2 + i, _xx + sprite_width, y)	
	}
}