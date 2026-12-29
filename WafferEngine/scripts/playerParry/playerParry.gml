function playerParry() {
	parry_lethal = 0
	parry_count = 0
	parry_max = 8
	parry_count_max = 8
	
	parryState = new am_statemachineState("parry") 
	with parryState {
		step = function() {
			if animationEnd() {
				states.set(normalState);
				exit;
			}
			image_speed = 0.5;
			hsp = -xscale * movespeed;
			movespeed = max(movespeed - 0.5, 0);
			if parry_count > 0  /*&&parry_lethal*/ {
				parry_count--;
				var parry_threshold = 84;
				with par_enemy {
					if (other.parryID == id || distance_to_object(other) <= parry_threshold) && !states.check(grabbedState, stunState, blownState) {
						
						notification_push(NOTIF.PARRIED_ENEMY, [id, object_index, room]);
						
						other.xscale = -xscale;
						other.hitstun = 5
						hitstun = 5
						
						if hp > 1 {
							thrownAtHitstun = true
							blownSpeed.x = other.xscale * 25;
							blownSpeed.y = 0;
						}
						//if (!important)
							global.combo.time = 60;
						create_particle(x, y, PARTICLE.PARRY)
						create_particle(x, y, PARTICLE.BANG)
						repeat 3 {
							create_debris(x, y, spr_slapstar)
							create_debris(x, y, spr_baddiegibs)
						}
						smallCamShake
						stunned = 100;
						/*
						other.hithsp = -other.xscale * 6;
						other.hsp = -other.xscale * 6;
						if !other.grounded {
							other.vsp = -6;
							other.hitvsp = -6;
						}
						*/
					}
				}
			}			
		}
	}
}