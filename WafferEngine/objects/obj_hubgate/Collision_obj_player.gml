with other {
	if up.pressed && grounded && states.state == normalState && !instance_exists(obj_cutscene) {
		var _info = {
			gate : other.id,
			texturegroups : get_level(other.level).texturegroups
		}
		with _info {
			if is_boss(gate.level) {
				level = gate.level
				boss = true
				targetRoom = get_level(gate.level).targetRoom
			} else {
				level = gate.level
				titlecard = get_level(level).titlecard
				boss = false
				targetRoom = get_level(level).targetRoom
				if get_level(level).titlecard_jingle != noone
					jingle = fmod_instance_create(get_level(level).titlecard_jingle)		
				else
					jingle = noone
			}
		}
		ds_queue_enqueue(obj_game.roomstartQueue, function() {
			instance_destroy(obj_pigtotal)	
		})
		cutscene_create(cutsceneStartgate, _info)
	}
}