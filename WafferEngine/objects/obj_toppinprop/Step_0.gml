if obj_player.states.state == obj_player.tauntState && state != 2 {
	storedstate = state;
	storedsprite = sprite_index;
	state = 2;
	tauntID = instance_create_depth(x, y, 1, obj_tinytaunteffect)
	tauntID.baddieID = id;
	sprite_index = tauntspr;
	image_index = irandom(sprite_get_number(tauntspr) - 1);
}
switch state {
	case 0:
		sprite_index = movespr;
		hsp = image_xscale * 2;
		if scr_solid(x + sign(hsp), y) {
			image_xscale *= -1;
			hsp *= -1;
		} else if (!(scr_solid(x + (image_xscale * 32), y + 31) || place_meeting(x + (image_xscale * 32), y + 31, obj_platform))) {
			image_xscale *= -1;
			hsp *= -1;
		}
		x += hsp;
		break;
	case 1:
		sprite_index = idlespr;
		hsp = 0;
		break;
	case 2:
		hsp = 0;
		vsp = 0;
		image_speed = 0
		if (obj_player.states.state != obj_player.tauntState) {
			instance_destroy(tauntID)
			image_speed = 0.35
			state = storedstate;
			sprite_index = storedsprite;
		}
		break;
}
vsp = 0;
xscale = image_xscale
