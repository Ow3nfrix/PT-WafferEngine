var playerid = obj_player;


fmod_instance_move(snd)
if !instance_exists(playerid)
    exit;
var _move = true;
with (obj_player) {
    if states.state == actorState
        _move = false;
}
var _can_move = !instance_exists(obj_roomTrans) && !instance_exists(obj_cutscene) && _move && obj_player.states.state != obj_player.actorState
if !treasure {
    if image_alpha >= 1{
        if _can_move {
            var dir = point_direction(x, y, playerid.x, playerid.y);
            x += lengthdir_x(maxspeed, dir);
            y += lengthdir_y(maxspeed, dir);
        }
    }
    else {
        image_alpha += 0.01;
    }
} else {
    x = -200;
    y = -200;
}
if (!_move)
    image_alpha = max(image_alpha - 0.1, 0);

if place_meeting(x, y, playerid) && obj_player.states.state != obj_player.actorState && _can_move && !instance_exists(obj_endlevelfade) && !instance_exists(obj_roomTrans) && image_alpha >= 1 {
	with playerid {
	    instance_destroy(obj_roomTrans);
		room = timesuproom;
		cutscene_create(function() { // lowk smart
			waitingForRoomstart = true
			add_scene(function() {
				global.escape.active = false;
				global.levelattempts = 0;
				global.combo.count = 0;
				global.combo.score = 0;
				savefile_write(global.currentLevel + "_attempts", global.levelattempts)
				instance_create_depth(room_width * 0.5, -908, 0, obj_timesup)
				savefile_save()
				instance_destroy(obj_comboend);
				with obj_player {
					vsp = 0
					hsp = 0
					movespeed = 0
					states.set(actorState)
					useCollision = false
					x = room_width * 0.5
					y = room_height * 0.5
					anim_set(spr.timesup)
					visible = true;
					image_blend = c_white;
					stop_music();
					fmod_play_quick("event:/Music/timesup");
				}
				return true;
			})
			add_scene(function() {
				with obj_player {
					if place_meeting(x, y, obj_timesup) {
						anim_set(spr.deathend);
						alarm[10] = 5;
						vsp = -8;
						hsp = -4;
						return true;
					}			
				}
			})
			add_scene(function() {
				with obj_player {
					x += hsp;
					y += floor(vsp);
					if (vsp < 30)
						vsp += grav;
					if y > (room_height * 2) {
						instance_destroy(obj_cutscene)
						cutscene_create(cutsceneLeaveLevel)
						return true;
					}
				}
			})
		})
	}
	instance_destroy(self, false);
}
if (maxspeed < 3 && image_alpha >= 1)
    maxspeed += 0.01;