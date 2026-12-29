add_stages = function() {
	for (var i = 0; i < argument_count; i++) {
		var _entry = argument[i]
		var _dat
		var _info 
		var q 
		if !string_pos("boss", _entry) {
			_dat = get_level_data(_entry)
			_info = get_level(_entry)
			q = {
				revealed : has_level_data(_entry),
				name : _entry,
				hasSecrets : _info.has_secrets,
				hasToppins: _info.has_toppins,
				hasTreasure : _info.has_treasure,
				secrets : _dat.secrets,
				treasure: _dat.treasure,
				toppins : _dat.toppins,
				rank: _dat.rank,
				icon : _info.icon,
			};
		} else {
			_dat = get_boss_data(_entry)
			_info = get_level(_entry)
			q = {
				revealed : has_boss_data(_entry),
				name : _entry,
				rank: _dat.rank,
				icon : _info.icon,
			};
		}
		array_push(levelarray, q);
	}
}
levelarray = [];
show = false;
text_xscale = (960 - 64) / sprite_get_width(spr_tutorialbubble);
text_yscale = 2;
text_y = -(sprite_get_height(spr_tutorialbubble) * text_yscale);
text_sprite_height = sprite_get_height(spr_tutorialbubble);
text_xpad = 0;
text_state = 0;
text_ystart = 16;
text_vsp = 0;
text_wave_x = 0;
text_wave_y = 0;
tex_x = 0;
surfclip = noone;
surffinal = noone;
depth = 0;
wave_timer = 0;
