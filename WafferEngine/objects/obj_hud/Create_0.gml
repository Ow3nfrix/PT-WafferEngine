function tv_do_expression(_spr, _time) {
	with tv {
		if state == 4
			exit;
		if state != 2 && sprite_exists(queuedExpression)
			exit;
		if _spr == spr_player_tv_exprcollect {
			if irandom(100) <= 50
				fmod_instance_play(obj_player.sounds.ok)
		}
		queuedExpression = _spr
		whitenoise_img = 0
		expressionTime = _time
		state = 3
		stored_sprite_index = sprite_index		
	}
}
hud_posY = 0
tv_posY = 0
tv = {
	state : -1,
	sprite_index : spr_player_tv_off,
	image_index : 0,
	x : 833,
	y : 90,
	targetY : 90,
	
	whitenoise_img : 0,
	stored_sprite_index : noone,
	queuedExpression : false,
	expressionTime : 0,
}
combo = {
	motion : 0,
	state : 0,
	y : 0,
	vsp : 0,
	fill : 0,
	text : "0",
}
pizzascore = {
	x : 130,
	y : 88,
	text : "0",
	previousrank : 0,
	rank_scale : 1,
	alpha : 1,
	image_index : 0,
	collect_shake : 0,
	prevpoints : 0,
}
collects = []
timer = {
	john_sprite : spr_timer_johnface,
	john_ix : 0,
	pizzaface_sprite : spr_timer_pizzaface1,
	pizzaface_ix : 0,
	fillscroll : 0,
	ystart : 0,
	yend : 0,
	x : (960 * 0.5) - 153,
	showtime : 100,
}
with timer {
	ystart = 540 - 76
	yend = ystart + 212
	y = yend
}
