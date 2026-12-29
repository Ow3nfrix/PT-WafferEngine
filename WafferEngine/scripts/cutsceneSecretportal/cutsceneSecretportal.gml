function cutsceneSecretportal() {
	with obj_player {
		states.set(actorState)
		hsp = 0
		movespeed = 0
		vsp = 0
		useCollision = false
		anim_set(spr.hurt)
	}
	if (variables.eye.secret)
		notification_push(NOTIF.SECRET_ENTER, room);
	else
		notification_push(NOTIF.SECRET_EXIT, room, variables.targetRoom);

	fmod_play_quick("event:/SFX/secretportal/enter")
	add_scene(function() {
		var _rm = variables.targetRoom
		var _eye = variables.eye
		obj_player.xscale = approach(obj_player.xscale, 0, 0.05)
		obj_player.yscale = abs(obj_player.xscale)
		with _eye {
			obj_player.x = x
			obj_player.y = y - 10
			if animationEnd() {
				image_index = image_number - 1
				image_speed = 0
				addToSaveroom()
				with instance_create_depth(0, 0, -998, obj_roomTrans)
					targetRoom = _rm
				other.waitingForRoomstart = true
				return true;
			}
		}
	})
	add_scene(function() {
		
		if variables.secret {
			fmod_play_quick("event:/SFX/misc/secretfound")
			global.secrets++
		}
		with obj_player {
			obj_secretportalStart.visible = true
			x = obj_secretportalStart.x
			y = obj_secretportalStart.y - 10
			with obj_camera
				event_perform(ev_step, ev_step_normal)
		}
		return true;
	})
	add_scene(function() {
		with obj_player {
			xscale = approach(xscale, 1, 0.05)
			yscale = abs(xscale)
			with obj_secretportalStart {
				addToSaveroom()
				if animationEnd() {
					fmod_play_quick("event:/SFX/secretportal/exit")
					with other {
						xscale = 1
						yscale = 1
						useCollision = true
						anim_set(spr.bodyslamstart)
                        states.set(groundpoundState)
                        groundpoundcharge = 0; // they all use diff values
                        vsp = 10;
					}
					anim_set(spr_secretportal_spawnidle)	
					alarm[0] = 80
					return true;
				}
			}
		}
		
	})
}