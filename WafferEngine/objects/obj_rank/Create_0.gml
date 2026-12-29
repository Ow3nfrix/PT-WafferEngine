image_speed = 0.5;
sprite_index = obj_player.spr[$ "rank" + string_upper(get_rank())]
draw_rank_test = function() {
	if floor(image_index) == image_number - 1 && get_rank() != "p"
		draw_sprite(asset_get_index("spr_rank" + string_upper(get_rank()) + "_text"), 0, x, y)		
}
toppinvisible = true;
toppin[0] = 0;
toppin[1] = 0;
toppin[2] = 0;
toppin[3] = 0;
toppin[4] = 0;
createmoney[0] = false;
createmoney[1] = false;
createmoney[2] = false;
createmoney[3] = false;
createmoney[4] = false;
var yy = 540 + 121;
x = camera_get_view_x(view_camera[0]) + (camera_get_view_width(view_camera[0]) / 2);
y = camera_get_view_y(view_camera[0]) + (camera_get_view_height(view_camera[0]) / 2);
toppin_y[0] = yy + 150;
toppin_y[1] = yy;
toppin_y[2] = yy;
toppin_y[3] = yy;
toppin_y[4] = yy;
toppin_yscale[0] = 1;
toppin_yscale[1] = 1;
toppin_yscale[2] = 1;
toppin_yscale[3] = 1;
toppin_yscale[4] = 1;
scorewins = noone;
scorewins_show = false;
scorepos_x = 0;
scorepos_y = 0;
text = [
	[false, string_concat(("HIGHSCORE: "), global.points)],
	[false, string_concat(("TIME: "), scr_get_timer_string(global.leveltime, false))],
	[false, string_concat(("DAMAGE: "), global.hurtcount_ingame)],
	[false, string_concat(("HIGHEST COMBO: "), global.combo.highest)]
];

text_pos = 0;
toppin_index = 0;
toppin_state = 0;
toppin_buffer = 0;
brown = false;
brownfade = 0;
alarm[2] = 400;

