
var _finisher_cond = obj_player.bossgrabFinisher
if _finisher_cond  {
	finisheralpha = approach(finisheralpha, 0.3, 0.1);
} else {
	finisheralpha = approach(finisheralpha, 0, 0.02);
}
draw_set_alpha(finisheralpha)
draw_set_colour(c_black)
draw_rectangle(0, 0, 960, 540, false)
draw_set_alpha(1)
draw_set_colour(c_white)
