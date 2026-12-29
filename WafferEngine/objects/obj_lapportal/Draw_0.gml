if sprite_index == spr_pizzaportal_outline {
	draw_sprite_ext(sprite_index, image_index, x, y + wave(-2, 2, 1, 5), image_xscale, image_yscale, image_angle, image_blend, image_alpha);
	exit;
}
draw_self();
draw_sprite(spr_lap2warning, 0, x, y + wave(-5, 5, 0.5, 5));
