
if sprite_exists(spr_palette) {
	if sprite_exists(pattern)
		draw_pattern(spr_palette, 1, paletteselect, pattern, 0, sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha)
	pal_swap_set(spr_palette, paletteselect, 0)
}
draw_self()
if sprite_exists(spr_palette)
	pal_swap_reset()