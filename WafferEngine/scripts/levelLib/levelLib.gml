function levelPreset(_name, _room, _escape_time, _s_rank, _gate_sprite, _titlecard, _titlecard_jingle, _texture_groups, _icon_spr, _treasure) constructor {
	name = _name
	targetRoom = _room
	srank = _s_rank
	icon = _icon_spr
	escapeTime = _escape_time[1] * 60 + (( _escape_time[0] * 60) * 60)
	gate = _gate_sprite
	include_in_percent = true
	titlecard = _titlecard
	titlecard_jingle = _titlecard_jingle
	has_toppins = true
	has_treasure = true
	has_secrets = true
	music = noone
	treasure_spr = _treasure
	texturegroups = is_string(_texture_groups) ? [_texture_groups] : _texture_groups
	array_push(global.levels, self)
	return self;
}
function bossPreset(_name, _s_rank, _room, _gate_sprite, _vs_spr, _vs_title, _icon_spr, _texture_groups) constructor {
	name = _name
	targetRoom = _room
	srank = _s_rank
	icon = _icon_spr
	gate = _gate_sprite
	include_in_percent = true
	vsspr = _vs_spr
	vstitlespr = _vs_title
	texturegroups = is_string(_texture_groups) ? [_texture_groups] : _texture_groups
	array_push(global.levels, self)	
	return self
}
function get_level(_entry) {
	for (var i = 0; i < array_length(global.levels); ++i) {
	    if global.levels[i].name == _entry
			return global.levels[i]
	}
	throw "NO LEVEL FOUND"
}
function is_boss(_stage = global.currentLevel) { return string_pos("boss", _stage); }

function save_get_percent(_save) {
	var _max_percent = 0
	var _output_percent = 0
	var _extra_per = 0
	var p_rank_chain = 0
	var _achievement_chain = true
	
	with _save {
		for (var i = 0; i < array_length(global.levels); ++i) {
			with global.levels[i] {
				if !include_in_percent
					continue;
				var _data = other.read(name + "_info", {
					rank : "d",
					highscore : 0,
					treasure : false,
					secrets : 0,
					toppins : 0,
				})
			
				if is_boss(name) {
					_data = other.read(name + "_info", { rank : "d" })
					_max_percent += 4
					_output_percent += min(string_pos(_data.rank, "dcbasp"), 5) - 1 // d doesnt count as progress, get better!!!	
					if _data.rank != "p"
						p_rank_chain = false
					continue;
				}
		
				_max_percent += 4
				_output_percent += min(string_pos(_data.rank, "dcbasp"), 5) - 1 // d doesnt count as progress, get better!!!
				if has_secrets {
					_max_percent += 3
					_output_percent += _data.secrets				
				}			
				if has_toppins{
					_max_percent += count_bits(TOPPINS.ALL)
					_output_percent += count_bits(_data.toppins)	
				}
				if has_treasure {
					_max_percent++
					_output_percent += _data.treasure
				}
			}
		}
		var _names = struct_get_names(global.achievements)
		for (var i = 0; i < array_length(_names); ++i) { // find for a NON unlocked achievement
			if string_pos("palette", _names[i])
				continue;
			if read("achievement_" + _names[i], false)
				continue;
			_achievement_chain = false
		}
	
		if _achievement_chain && p_rank_chain
			_extra_per++
	
		return remap(_output_percent, 0, _max_percent, 0, 100) + _extra_per;
	}
}