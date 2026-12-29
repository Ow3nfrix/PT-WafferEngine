if vulnerable_flick_info.enabled || flash
	gpu_set_fog(true, c_white, 0, 1)
else if sprite_exists(spr_palette)
	pal_swap_set(spr_palette, paletteindex, false)
draw_sprite_ext(sprite_index, image_index, x, y, xscale, 1, 0, c_white, 1)
if vulnerable_flick_info.enabled || flash
	gpu_set_fog(false, c_white, 0, 1)
else if sprite_exists(spr_palette)
	pal_swap_reset()