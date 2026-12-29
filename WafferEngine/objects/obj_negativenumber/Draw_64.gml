if !global.options.hud
	exit;

draw_set_font(global.moneyfont);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);
draw_set_alpha(image_alpha);
draw_set_color(c_red);
draw_text(x, y + obj_hud.hud_posY, number);
draw_reset_props()