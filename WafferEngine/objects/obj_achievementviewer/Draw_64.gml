if alpha == 0
	exit;
var text = string_concat(achievement.title, "\n", achievement.desc);
draw_set_font(global.creditsfont);
draw_set_halign(fa_center);
draw_set_valign(fa_bottom);
draw_set_colour(c_white)
draw_set_alpha(alpha)
draw_text_ext(960 / 2, 540 - 16, text, -1, 960);
draw_reset_props()