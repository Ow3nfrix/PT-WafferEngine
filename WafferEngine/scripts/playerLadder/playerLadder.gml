function playerLadder() {
	ladderbuffer = 0
	ladderState = new am_statemachineState("ladder")
	ladderCheck = function() {
		with instance_place(x, y, obj_ladder) {
			with other {
				if up.held && ladderbuffer <= 0 {
					jump.buffer = 0;
					states.set(ladderState)
					x = other.x + 16;
					y = floor(y);
					if (y % 2) == 1
						y -= 1;
					return true;
				}
			}
		}
	
	}
	eventFrames.set_event(spr.laddermove, [3, 7], function() {
		create_particle(x, y + 43, PARTICLE.CLOUDEFFECT, 0);
		fmod_instance_play(sounds.step)
	})
	with ladderState {
		start = function() {
			vsp = 0
			hsp = 0
			movespeed = 0
		}
		step = function () {
			if up.held {
				anim_set(spr.laddermove);
				vsp = -6;
				image_speed = 0.35;
			} else if down.held {
				sprite_index = spr.ladderdown;
				vsp = 10;
				image_speed = 0.35;
			} else {
				sprite_index = spr.ladder;
				vsp = 0;
			}
			if !place_meeting(x, y, obj_ladder) {
				states.set(normalState)
				if vsp < 0 {
					var _y = y;
					var i = 0;
					while !scr_solid(x, y + 1) {
						y++;
						if scr_solid(x, y) {
							y--;
							break;
						}
						i++;
						if i > 32 {
							y = _y;
							break;
						}
					}
				}
				vsp = 0;
				ladderbuffer = 5;
				exit;
			}
			if jump.buffer {
				jump.buffer = 0
				states.set(normalState)
				anim_set(spr.jump)
				ladderbuffer = 20;
				vsp = down.held ? 5 : -9;
				exit;
			}
			if down.held && grounded && !place_meeting(x, y, obj_platform) {
				states.set(normalState)
				exit;
			}	
		}
	}
}