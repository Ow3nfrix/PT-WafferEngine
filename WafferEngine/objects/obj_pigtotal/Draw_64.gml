if instance_exists(obj_achievementviewer)
	exit;
if !global.options.hud
	exit;
draw_set_font(global.moneyfont);
draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_set_color(c_white);
if (state == -1 || state == 1)
	draw_text_color(x, y + add_y, string_concat("$", global.currency_total_add), c_lime, c_lime, c_lime, c_lime, 1);
draw_sprite(spr_pigtotal, -1, x, y);
draw_text(x, y, string_concat("$", string(global.currency_total - global.currency_reduction - global.currency_total_add)));
draw_reset_props()