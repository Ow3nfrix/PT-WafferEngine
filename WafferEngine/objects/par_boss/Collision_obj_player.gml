var _grabbing = other.states.state == other.grabdashState
var _do_superattack = false 
if hurt {
	other.receiveDamage()
} else if (other.instakill || _grabbing) && !hitstun && vulnerable && other.states.state != other.bossgrabState {	
	thrown = other.states.state == other.grabdashState
	if hp - 1 == 0 && array_length(phases) {
		fmod_play_quick("event:/SFX/boss/blackoutpunch")
		// Player
		with other {
			vsp = 0
			states.set(carryState)
			carryID = other.id
			anim_set(spr.finishingblow1)
			hitstun = 100
			atHitstun = function() {
				invtime = 30
				bossgrabFinisher = false
			}	
			obj_camera.lock = true
			obj_camera.targetzoom = 0.5
		}
		instance_create_depth(0, 0, -6, obj_blackout)
		// Boss
		flashbuffer = 100 - 40
		hitstun = 100
		blackout = true	
		atHitstun = function() { }
		
	} else {
		if _do_superattack || global.debug_superattack {
			with other {
				obj_camera.targetzoom = 0.5
				bossgrabFinisher = true
				punchcount = 20
				bossgrabID = other.id
				bossgrabID.superattack_stored_hp = bossgrabID.hp
				punchcount = 20
				bossgrabSubstate = "punch"
				anim_set(spr.punch)
				states.set(bossgrabState)
			}
		} else {
			if _grabbing {
				other.bossgrabID = id
				with other
					bossgrabFinishingblow()
			} else {
				other.hitstun = 15
				hitstun = 15	
				atHitstun = function() {
					if x != obj_player.x
						xscale = -sign(x - obj_player.x)
					states.set(hurtState)
					hp--
					if hp == 0 && array_length(phases) == 0 
						instance_destroy()
				}
				with other
					playerAtIntakill(other.id)

			}
		}
	}
} else if other.states.check(other.machState, other.machrollState) && states.state == vulnerableState {
	vulnerabletime = 999
	hsp = other.xscale * 12
	vsp = (other.y - 180 - y) / 60;
	xscale = -other.xscale
}