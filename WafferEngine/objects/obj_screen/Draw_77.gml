var ww = window_get_width()
var wh = window_get_height()

var sc = min(ww / 960, wh / 540);
if scaleMode == 1
	sc = 1
	
if sc <= 0
	exit;



draw_rectangle_color(0, 0, ww, wh, c_black, c_black, c_black, c_black, false)

gpu_push_state();
gpu_set_blendenable(false);

if global.texfilter && frac(sc) > 0
	gpu_set_texfilter(global.texfilter)

draw_surface_ext(application_surface,
	(ww * 0.5	) - ((surface_get_width(application_surface) * sc) * 0.5),
	(wh * 0.5	) - ((surface_get_height(application_surface) * sc) * 0.5),
	sc,
	sc,
	0, c_white, 1)
gpu_pop_state();


