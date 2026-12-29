event_inherited();
bossInit(
	spr_bossfight_pepperhp,
	spr_bluperman_idle,
	spr_bluperman_stun,
	spr_bluperman_scared,
	spr_bluperman_intro1,
	spr_bluperman_intro2,
	spr_bluperman_intro3,
	spr_bluperman_intro3loop,
	spr_bluperman_intro3end
)

walktime = 0
jumptime = 0
movespeed = 0

var _debug_fight = true 
if _debug_fight {
	set_hp(3, true)
	add_attack(3, { state : "jump" })	
	add_attack(2, { state : "walk" })
	add_attack(1, { state : "jump" })
	add_phase(function () {
		set_hp(6)
		add_attack(6, { state : "jump" })
		add_attack(5, { state : "jump" })
		add_attack(4, { state : "jump" })
		add_attack(3, { state : "walk" })
		add_attack(2, { state : "walk" })
		add_attack(1, { state : "walk" })
		
	})	
} else {
	add_phase(function () {
		set_hp(6)
		add_attack(6, { state : "jump" })
		add_attack(5, { state : "jump" })
		add_attack(4, { state : "jump" })
		add_attack(3, { state : "walk" })
		add_attack(2, { state : "walk" })
		add_attack(1, { state : "walk" })
	})
	add_phase(function () {
		set_hp(3)
		add_attack(3, { state : "walk" })
		add_attack(2, { state : "walk" })
		add_attack(1, { state : "walk" })
	})	
}
switchattack = function(info) {
	switch info.state {
		case "jump":
			image_speed = 0.35
			states.set(jumpState)
			jumptime = 100
			vsp = -11
			anim_set(spr_bluperman_rolling)
			break;
		case "walk":
			image_speed = 0.35
			states.set(walkState)
			walktime = 60 * 5
			anim_set(spr_bluperman_shoulderloop)
			break;		
	}
}
walkState = new am_statemachineState("walk")
with walkState {
	start = function() {
		hsp = 12	
	}
	step = function() {
		hurt = true
		hit_H = function() {
			xscale *= -1
			hsp *= -1
		}
		movespeed = 12
		
		walktime = max(walktime - 1, 0)
		if walktime == 0 {
			hsp = 0
			set_vulnerable(300)
		}
	}
	finish = function() { hit_H = -1 }	
}

jumpState = new am_statemachineState("jump")
with jumpState {
	step = function() {
		hurt = true
		hit_H = function() { xscale *= -1 }
		movespeed = 6
		hsp = movespeed * xscale
		jumptime = max(jumptime - 1, 0)
		if grounded {
			if !jumptime {
				hsp = 0
				set_vulnerable(300)
			} else {
				vsp = -11
				image_index = 0
			}
		}
	}
	finish = function() { hit_H = -1 }
}
