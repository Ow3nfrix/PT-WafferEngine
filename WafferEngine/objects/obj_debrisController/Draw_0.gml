for (var i = 0; i < ds_list_size(global.debrisList); i++) {
	with global.debrisList[| i]
		draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha)
}