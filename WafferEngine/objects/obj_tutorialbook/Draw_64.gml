if !global.options.hud
	exit;
if (text_state == 0 && text_y <= -(text_sprite_height * text_yscale))
	exit;
if !font_exists(font)
	exit;

if (showgranny) {
	draw_sprite(spr_tutorialbubble_rope, 0, 64 + text_wave_x, text_y + text_wave_y);
	draw_sprite(spr_tutorialbubble_rope, 0, (960 - 64) + text_wave_x, text_y + text_wave_y);
}
var xx = text_borderpad + text_wave_x;
var yy = text_y + text_wave_y;
tex_x -= 0.5;
scr_draw_granny_texture(xx, yy, text_xscale, text_yscale, tex_x, tex_x, background_spr, bubble_spr);
draw_sprite_ext(bubble_spr, 0, xx, yy, text_xscale, text_yscale, 0, c_white, 1);
text_arr.color = text_color
text_arr.draw(xx + text_contentpad, yy + text_contentpad)