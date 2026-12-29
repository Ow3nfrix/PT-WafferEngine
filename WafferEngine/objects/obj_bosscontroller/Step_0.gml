with bosshp {
	realhp = instance_exists(other.bossID) ? other.bossID.hp : 0
	update()
}
with playerhp {
	if other.state != 1
		realhp = global.hp - array_length(other.hp_effects)
	update()	
}
switch state {
	case 0:
		var _can_do_victory = true // mod this as u wish
		var _player_can_victory
		with obj_player 
			_player_can_victory = grounded && !states.check(animState, actorState)
		if _can_do_victory && !instance_exists(bossID) && _player_can_victory && room != rank_room {
			notification_push(NOTIF.BOSS_DEFEAT, room);
			alarm[0] = 480;
			with (obj_player) {
				fmod_instance_play(global.music_bossbeaten);
				cutscene_create(cutsceneBossdefeat)
			}

			with obj_hppickup
				event_perform(ev_collision, obj_player)
			stop_music()
		}
		break;
	case 1:
		if victory_buffer {
			victory_buffer--;
		} else { 
			if (playerhp.hp > 0) {
				victory_buffer = 25;
				playerhp.realhp--;
			} else if array_length(hp_effects) == 0 && !instance_exists(obj_endlevelfade) {
				with (obj_player)
					scr_do_rank(false, true);
			}
		}
		break;
}