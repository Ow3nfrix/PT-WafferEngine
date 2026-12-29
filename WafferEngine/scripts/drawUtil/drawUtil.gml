function draw_set_props(h, v, font = -1, col = c_white, a = 1) {
	draw_set_font(font)
	draw_set_halign(h)
	draw_set_valign(v)
	draw_set_color(col)
	draw_set_alpha(a)
}
function draw_set_props_ext(info) {
	draw_set_font(info.font)
	draw_set_halign(info.halign)
	draw_set_valign(info.valign)
	draw_set_color(info.color)
	draw_set_alpha(info.alpha)
}
function draw_get_props() {
	return {
		font : draw_get_font(),
		halign : draw_get_halign(),
		valign : draw_get_valign(),
		color : draw_get_color(),
		alpha : draw_get_alpha()
	}
}
function draw_reset_props() {
	draw_set_font(-1)
	draw_set_halign(0)
	draw_set_valign(0)
	draw_set_color(c_white)
	draw_set_alpha(1)
}