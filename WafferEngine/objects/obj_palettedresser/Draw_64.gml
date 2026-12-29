if !global.options.hud
	exit;

if alpha == 0
	exit;
var text = string_concat(lang_get("dresser_" + palettes[paletteselect].name), "\n", lang_get("dresser_" + palettes[paletteselect].name + "_desc"));
draw_set_font(global.creditsfont);
draw_set_halign(fa_center);
draw_set_valign(fa_bottom);
draw_text_color(960 / 2, 540 - 16, text, c_white, c_white, c_white, c_white, alpha);