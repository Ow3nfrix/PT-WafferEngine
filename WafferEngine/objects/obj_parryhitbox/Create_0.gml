lethal = false
x = obj_player.x
y = obj_player.y
do_parry = function() {
	with playerID {
		parry_lethal = other.lethal
		anim_set(spr.parry1)
		movespeed = 8
		states.set(parryState)
		parry_count = parry_max;
		fmod_instance_stop(sounds.taunt)
		fmod_instance_play(sounds.parry)
		parry_inst = noone
		create_particle(x, y, PARTICLE.PARRY, xscale)
		flash = true
	}
	with other {
		
	}
	instance_destroy()
}