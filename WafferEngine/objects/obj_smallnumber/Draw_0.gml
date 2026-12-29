if !global.options.hud
    exit;
draw_set_font(global.smallnumberfont);
draw_set_halign(fa_center);
var c = negative ? c_red: c_white;
draw_set_color(c);
if flash
	gpu_set_fog(true, c_white, 0, 1)
draw_text(x, y, number);
if flash
	gpu_set_fog(false, c_white, 0, 1)
draw_reset_props()