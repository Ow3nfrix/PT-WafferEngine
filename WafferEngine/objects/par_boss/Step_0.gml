if hitstun {
	if fmod_instance_isplaying(bossvulnerable_snd)
		fmod_instance_stop(bossvulnerable_snd)
	if hitstun > 0 {
		if blackout {
			if flashbuffer > 0 {
				flashbuffer--;
			} else if flashbuffer == 0 {
				flashbuffer = -1;
				with obj_player {
					create_particle_front(x - (xscale * 61), y - 21, choose(PARTICLE.BLACKOUT1, PARTICLE.BLACKOUT2))
					fmod_play_quick("event:/SFX/boss/blockoutstar")
				}
			}
			camera_set_view_size(view_camera[0], 960 * obj_camera.zoom, 540 * obj_camera.zoom);
			var _x = clamp(x - ((960 * obj_camera.zoom) / 2), 0, room_width - (960 * obj_camera.zoom));
			var _y = clamp(y - ((540 * obj_camera.zoom) / 2), 0, room_height - (540 * obj_camera.zoom));
			camera_set_view_pos(view_camera[0], _x, _y);
		}
		hitstun--
	}
	if hitstun == 0 {
		if blackout {
			instance_destroy(obj_blackout)
			instance_destroy(obj_blackoutline)
			instance_destroy(obj_superattackhud)
			camera_set_view_size(view_camera[0], 960, 540);
			obj_camera.lock = false
			obj_camera.targetzoom = 1
			blackout = false
		}
		if is_callable(atHitstun) {
			atHitstun()
			atHitstun = noone	
		}
	}
	exit;
}
stuntouch = max(stuntouch - 1, 0)
if states.state == -4 {
	do_boss_intro()	
} else {
	states.update()
}
collision_update()
// vulnerable
if vulnerable && vulnerable_flick_info.doSound {
	if !fmod_instance_isplaying(bossvulnerable_snd)
		fmod_instance_play(bossvulnerable_snd)
	fmod_instance_move(bossvulnerable_snd)
} else {
	fmod_instance_stop(bossvulnerable_snd)
}
with vulnerable_flick_info {
	if useFlash && other.vulnerable {
		time = max(time - 1, 0)
		if time <= 0 {
			time = enabled ? 20 : 5
			enabled = !enabled
		}
	} else {
		time = 0
		enabled = false
	}
}
