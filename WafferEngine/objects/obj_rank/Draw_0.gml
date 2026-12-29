if (brownfade < 1) {
	player_draw_pattern()
	set_playerpalette()
	draw_self()
	pal_swap_reset()
	draw_rank_test()
}
if (brown) {
	color_swap(#500000, #d89060, brownfade, brownfade)
	draw_rectangle_color(0, 0, 960, 540, c_white, c_white, c_white, c_white, false);
	draw_self()
	draw_rank_test()
	shader_reset()
}
var c = c_white;
var xx = 523;
var cash_y = 0;
var sep = 89;
if toppinvisible {
	var i = array_length(toppin) - 1;
	while (i >= 0) {
		c = !toppin[i] ? c_black : c_white;
		if toppin[i] == 1 {
			switch i {
				case 0: cash_y = -60; break;
				case 1: cash_y = -40; break;
				case 2: cash_y = -22; break;
				case 3: cash_y = -52; break;
				case 4: cash_y = -46; break;
			}
			var _x = xx + (sep * i);
			var _y = toppin_y[i] + cash_y;
			draw_sprite_ext(spr_ranktoppins_cash, 0, _x, _y, 1, toppin_yscale[i], 0, c, 1);
			if createmoney[i] {
				global.currency_total_add += 10;
				createmoney[i] = false;
				with instance_create_depth(_x, _y - 50, depth - 1, obj_moneynumber)
					number = "$10";
			}
		}
		draw_sprite_ext(spr_ranktoppins, i, xx + (sep * i), toppin_y[i], 1, toppin_yscale[i], 0, c, 1);
		i--;
	}
}
draw_set_font(global.bigfont);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
for (var i = 0; i < array_length(text); i++) {
	var b = text[i];
	if (b[0])
		draw_text_color(48, 48 + (32 * i), b[1], c_white, c_white, c_white, c_white, 1);
}
draw_reset_props()