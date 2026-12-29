if prev_escape != global.escape.active {
	if global.escape.active {
		if current_music != noone {
			if current_music.event > -1 {
				if global.escape.active && fmod_instance_isplaying(current_music.event) {
					fmod_instance_stop(current_music.event)	
				}
			}	
		}
		fmod_instance_play(global.snd_escaperumble);
		if escapetheme != noone
			fmod_instance_play(escapetheme)
		
		with obj_escapecollect {
		    gotowardsplayer = false;
		    movespeed = 5;
		    image_alpha = 1;
		}
		with obj_escapecollectbig
		    image_alpha = 1;
		if !instance_exists(obj_hungrypillarflash) {
			instance_create_depth(0, 0, -600, obj_hungrypillarflash)
			with obj_flyingEnemy {
				if sprite_index == spr_hungrypillar_dead
					obj_hungrypillarflash.debrisid = id
			}
		}
		instance_create_depth(x, y + 600, 0, obj_itspizzatime);
	} else {
		fmod_instance_stop(global.snd_escaperumble);
		fmod_instance_stop(escapetheme)	
		fmod_instance_set_parameter(escapetheme, "state", 0, true)	
	}
}
