if do_rank {
	with instance_create_depth(room_width / 2, room_height / 2, -8, obj_rank) {
		toppinvisible = other.toppinvisible;
		if !toppinvisible {
			array_delete(text, 0, 1);
			array_pop(text);
		}
		depth = other.depth - 1;
		bit_foreach(global.prevtoppins, TOPPINS.ALL, function(_bit, _index) {
			if has_bit(global.toppins, _bit) {
				if !has_bit(global.prevtoppins, _bit)
					toppin[_index] = 1
				else
					toppin[_index] = 2
			} else {
				toppin[_index] = 0
			}
		})
	}
} else {
	
	instance_create_depth(0, 0, -300, obj_endgamefade);
	alarm[1] = 120;
}

obj_player.visible = false