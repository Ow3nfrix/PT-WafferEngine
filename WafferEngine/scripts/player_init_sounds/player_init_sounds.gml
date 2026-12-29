function player_init_sounds() {
	sounds = {
		mach : fmod_instance_create("event:/SFX/player/mach"),
		grabdash : fmod_instance_create("event:/SFX/player/grabdash"),
		idle : fmod_instance_create("event:/SFX/player/voice/idle"),
		hurt : fmod_instance_create("event:/SFX/player/voice/hurt"),
		intransfo : fmod_instance_create("event:/SFX/player/voice/intransfo"),
		outtransfo : fmod_instance_create("event:/SFX/player/voice/outtransfo"),
		dive : fmod_instance_create("event:/SFX/player/dive"),
		rollgetup : fmod_instance_create("event:/SFX/player/rollgetup"),
		dashpad : fmod_instance_create("event:/SFX/misc/dashpad"),
		crouchslide : noone,
		uppercut : fmod_instance_create("event:/SFX/player/uppercut"),
		groundpound : fmod_instance_create("event:/SFX/player/groundpound/loop"),
		roll : fmod_instance_create("event:/SFX/player/machroll"),
		superjumploop : fmod_instance_create("event:/SFX/player/superjump/loop"),
		taunt : fmod_instance_create("event:/SFX/player/taunt"),
		step : fmod_instance_create("event:/SFX/player/step"),
		superjumprelease : fmod_instance_create("event:/SFX/player/superjump/release"),
		superjumpprep : fmod_instance_create("event:/SFX/player/superjump/prep"),
		superjumpcancel : fmod_instance_create("event:/SFX/player/superjump/cancel"),
		parry : fmod_instance_create("event:/SFX/player/parry"),
		jump : fmod_instance_create("event:/SFX/player/jump"),
		ok : fmod_instance_create("event:/SFX/player/voice/ok")
	}
	updateSounds = function() {
		struct_foreach(sounds, function(_name, _val) {
			if _val != noone {
				var _cond = false
				var _is_loop = false
				switch _name {
					case "superjumploop":
						_is_loop = true
						_cond = states.state == superjumpprepState && !anim_is(spr.superjumpprep)
						break;
					case "groundpound": 
						_is_loop = true
						_cond = (states.state == groundpoundState && vsp > 0) || (states.state == carryState && anim_is(spr.piledriver)) && vsp > 0
						break;
					case "mach":
						_is_loop = true
						var _param = 0
						if states.state == climbwallState {
							_cond = true
							_param = 2
						}
						if states.state == machState {
							_cond = true
							if grounded {
								if anim_is(spr.mach1)
									_param = 1
								if anim_is(spr.mach2)
									_param = 2
							}
						}
						if states.state == mach3State {
							_cond = true
							if anim_is(spr.mach4)
								_param = 4
							else
								_param = 3
						}		
						fmod_instance_set_parameter(_val, "state", _param)
						break;
					case "roll":
						_is_loop = true
						_cond = grounded && states.state == machrollState && anim_is(spr.machroll)
						break;
				}
				fmod_instance_move(_val)
				if _is_loop {
					if _cond && !fmod_instance_isplaying(_val)
						fmod_instance_play(_val)
					if !_cond && fmod_instance_isplaying(_val)
						fmod_instance_stop(_val, true)
				}
			}
			
		})
	}
}