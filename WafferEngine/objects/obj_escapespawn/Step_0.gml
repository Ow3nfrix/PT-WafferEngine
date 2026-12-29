if state == 0 || state == 1
	instance_deactivate_object(baddieID);
switch (state) {
	case 0:
		if !global.escape.active
			visible = false;
		else
			state = 1;
		break;
	case 1:
		visible = false;
		image_index = 0;
		if distance_to_pos(x, y, obj_player.x, obj_player.y, 500, 100) {
			state = 2;
			visible = true;
		}
		break;
	case 2:
		if floor(image_index) > 5 {
			instance_activate_object(baddieID);
			fmod_play_quick3D("event:/SFX/enemy/escapespawner");
			with baddieID {
				x = other.x;
				y = other.y;
				if can.stunAtSpawn {
					states.set(stunState)
					anim_set(spr.stun)
					stunned = 20;
					//if (elite)
					//	stunned *= 6;
				}
				create_particle(x, y, PARTICLE.POOFEFFECT);
			}
			baddieID = noone
			state = 3;
		}
		break;
	case 3:
		if animationEnd()
			visible = false;
		break;
}
