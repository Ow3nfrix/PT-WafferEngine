var xx = -1;
var yy = -1;
for (var i = 0; i < array_length(hats_arr); i++) {
	var x1 = x + (xx * 32);
	var y1 = y + (yy * 32);
	
	if (i < hats) {
		var y2 = y1 + hats_arr[i][1];
		player_draw_pattern(sprite_index, image_index, x1, y2, 1, 1, 0, c_white, image_alpha)
		set_playerpalette()
		draw_sprite_ext(sprite_index, image_index, x1, y2, 1, 1, 0, c_white, image_alpha);
		pal_swap_reset()
	} else {
		gpu_set_fog(true, c_black, 0, 1)
		draw_sprite_ext(sprite_index, image_index, x1, y1, 1, 1, 0, c_black, image_alpha);
		gpu_set_fog(false, c_white, 0, 1)
	}
	xx++;
	if (xx >= 2)
	{
		xx = -1;
		yy++;
	}
}
if state > 0 {
	draw_set_props(1, 0, global.smallnumberfont)
	draw_text_color(x, y + 16, string_concat("+", extrahats), c_white, c_white, c_white, c_white, image_alpha);
	draw_sprite_ext(spr_ranks_hud, rank_index, x, y + 80, rank_scale, rank_scale, 0, c_white, image_alpha);
}
draw_reset_props()