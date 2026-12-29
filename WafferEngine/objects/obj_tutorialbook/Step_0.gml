if global.escape.active && !donepanic {
	donepanic = true;
	text = "GET OUTTTTTT GEEET OUUUUUUUUT";
	compileText()
}
text_xscale = (960 - 64) / sprite_get_width(spr_tutorialbubble);
wave_timer += 20;
if showgranny {
	if (voicecooldown > 1)
		voicecooldown--;
	else if !place_meeting(x, y, obj_player) {
		voicecooldown = 0;
	}
	if place_meeting(x, y, obj_player) {
		sprite_index = spr_tutorialgranny_talk;
		if voicecooldown == 0 {
			fmod_play_quick3D("event:/SFX/misc/pizzagranny")
			voicecooldown = 100;
		}
	} else {
		sprite_index = spr_tutorialgranny_sleep;
	}
}
var _hide = false;
with (obj_grannypizzasign) {
	if (text_state != 0)
		_hide = true;
}

switch text_state {
	case 0:
		repeat _hide + 1
			text_y = approach(text_y, -(text_sprite_height * text_yscale), 5);
		if (obj_player.states.state != obj_player.actorState && place_meeting(x, y, obj_player) && !_hide) {
			text_state = 1;
			text_vsp = 0;
			if (object_index == obj_tutorialbook && ds_list_find_index(global.saveroom, id) == -1) {
				ds_list_add(global.saveroom, id);
				notification_push(NOTIF.GRANNY_INTERACTION, [lang_name]);
			}
		}
		break;
	case 1:
		text_y += text_vsp;
		if (text_vsp < 20)
			text_vsp += 0.5;
		if (text_y > text_ystart)
			text_state = 0;
		break;
	case states.normal:
		text_y = approach(text_y, text_ystart, 2);
		if (!place_meeting(x, y, obj_player) || _hide)
			text_state = 0;
		break;
}
text_wave_x = wave(-5, 5, 2, 10, wave_timer);
text_wave_y = wave(-1, 1, 4, 0, wave_timer);
