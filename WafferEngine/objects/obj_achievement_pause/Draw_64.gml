draw_sprite_tiled(bg_options, 0, scroll, scroll);

draw_set_font(global.bigfont);
draw_set_halign(0);
draw_set_valign(1);
var c = c_white;
if (ach_select != -1)
	c = c_gray;
draw_text_color(52, 52, lang_get("options_back"), c, c, c, c, 1);
draw_reset_props()

if array_length(achievements) == 0 {
	draw_set_props(1, 1, global.creditsfont, c_white, 1)
	draw_text(960 * 0.5, 540 * 0.5, "NO ACHIEVEMENTS FOUND FOR THIS LEVEL OR BOSS\nCHECK OBJ_ACHIEVEMENT_PAUSE CREATE EVENT")
	draw_reset_props()
	exit;
}

draw_set_halign(1);
draw_set_valign(0);
draw_set_font(global.creditsfont)
var xpad = 100
var _xoffset = (xpad * (array_length(achievements) - 1)) * 0.5
var yy = 540 / 3;

for (var i = 0; i < array_length(achievements); i++) {
	with global.achievements[$ achievements[i]]
		draw_sprite_ext(sprite, ix + real(unlocked), (960 * 0.5) + (xpad * i) - _xoffset , yy, 1, 1, 0, c_white, (i == other.ach_select) ? 1 : 0.5);
}
if ach_select > -1 {
	with global.achievements[$ achievements[ach_select]]
		draw_text_color(960 / 2, yy + 75, string_concat(title, "\n\n", desc), c_white, c_white, c_white, c_white, 1);
}
draw_reset_props()