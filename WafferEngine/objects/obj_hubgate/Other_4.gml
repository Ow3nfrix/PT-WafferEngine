if global.escape.active {
	instance_destroy();
	//instance_create_depth(x, bbox_bottom, 0, obj_rubble);
	exit;
}
sprite_index = get_level(level).gate
rank = get_level_data(level).rank
if !is_boss(level) {
	var _data = get_level_data(level)
	highscore = _data.highscore
	bit_foreach(get_level_data(level).toppins, TOPPINS.ALL, function(_bit, _index) {
		if !has_bit(get_level_data(level).toppins, _bit)
			exit;
		var _toppinspr = [
			[spr_toppinshroom, spr_toppinshroom_run, spr_toppinshroom_taunt, -75],
			[spr_toppincheese, spr_toppincheese_run, spr_toppincheese_taunt, -35],
			[spr_toppintomato, spr_toppintomato_run, spr_toppintomato_taunt, 0],
			[spr_toppinsausage, spr_toppinsausage_run, spr_toppinsausage_taunt, 35],
			[spr_toppinpineapple, spr_toppinpineapple_run, spr_toppinpineapple_taunt, 75]
		];
		var b = _toppinspr[_index]
		with instance_create_depth(x + b[3], bbox_bottom, 1, obj_toppinprop) {
			tauntspr = b[2];
			movespr = b[1];
			idlespr = b[0];
			var _bottom = bbox_bottom
			while _bottom != other.bbox_bottom {
				y--
				_bottom--
			}
			if place_meeting(x, y, obj_platform)
				y -= 2;
		}
	})
	var _secrets = get_level_data(level).secrets
	if level != "tutorial" {
		for (var i = 1; i <= 3; i++) {
			var b = true;
			if i > _secrets
				b = false;
			with instance_create_depth(x, y + (sprite_height * 0.5), 0, obj_startgate_secreteye) {
				gateID = other.id
				last_current_time = current_time + (600000 * i * 2);
				timer = last_current_time;
				time_x += (i - 1);
				time_y += ((i - 1) * 2);
				sprite_index = b ? spr_gatesecreteyeopen : spr_gatesecreteyeclosed;
				event_perform(ev_step, ev_step_normal)

			}
		}
	}
} else {
	var _boss_data = get_boss_data(level)
	hats = 	_boss_data.hp
	extrahats = _boss_data.extrahp
}