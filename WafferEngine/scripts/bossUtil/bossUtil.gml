function bossInit(_bossHp_spr, _idle, _stun, _hurt, _intro1, _intro2, _intro3, _intro3loop, _intro3end) {
	spr = {
		idle : _idle,
		stun : _stun,
		hurt : _hurt,
		intro1 : _intro1,
		intro2 : _intro2,
		intro3 : _intro3,
		intro3end : _intro3end,
		intro3loop : _intro3loop,
		hp : _bossHp_spr,
	}

	phases = []
	attacks =  []
	hp = 6
	maxHp = 6
	destroy = -1
	switchattack = function(_attack) { } // executed when choosing an attack from add_atack
	
	/* example syntax
		destroy = function() {
			// what you want to happen when the boss dies
		}
		switchattack = function(_info) {
			switch _info.state {
				case "jump":
					// do this
					break;
				case "walk":
					// do that
					break;

			}
		}
		set_hp(6, true)
		add_attack(6, { state : "jump" })	
		add_attack(5, { state : "walk" })
		add_attack(4, { state : "jump" })
		add_attack(3, { state : "jump" })	
		add_attack(2, { state : "walk" })
		add_attack(1, { state : "jump" })	
		
		add_phase(function () {
			// for phases, you can stack them up too but dont go too far lol
			// These are executed when you take out all of the boss hp (transitions to the black out punch thingy)
			set_hp(6)
			add_attack(6, { state : "jump" })
			add_attack(5, { state : "jump" })
			add_attack(4, { state : "jump" })
			add_attack(3, { state : "walk" })
			add_attack(2, { state : "walk" })
			add_attack(1, { state : "walk" })
		})	
		
		
	*/
	function add_phase(_func) {
		array_push(phases, _func)
		return other;			
	}
	function add_attack(HP, _data) {
		if attacks[HP - 1] == undefined
			attacks[HP - 1] = []
		array_push(attacks[HP - 1], _data)	
	}
	function set_hp(HP, instant = false)  {
		maxHp = HP
		hp = HP
		superattack_stored_hp = HP
		attacks = array_create(HP, undefined)
		with obj_bosscontroller {
			bosshp = hp_struct(bossID.maxHp, floor(bossID.maxHp / 2))
			bosshp.ID = bossID
			if instant {
				bosshp.prevhp = bossID.hp
				bosshp.hp = bossID.hp
				bosshp.realhp = bossID.hp
			}
		}
	}
	function choose_next_attack() {
		switchattack(attacks[hp - 1][irandom(array_length(attacks[hp - 1]) - 1)])
	}
	function set_vulnerable(time) {
		vulnerabletime = time
		vulnerable = true
		states.set(vulnerableState)
	}	
	

	with instance_create_depth(0, 0, -900, obj_bosscontroller) {
		bossID = instance_find(par_boss, 0)
		bosshp = hp_struct(bossID.maxHp, floor(bossID.maxHp / 2))
		bosshp.ID = bossID
		bosshp.prevhp = bossID.hp
		bosshp.hp = bossID.hp
		bosshp.realhp = bossID.hp
	
		playerhp = hp_struct(global.maxhp, 3)
		playerhp.ID = obj_player.id
		playerhp.prevhp = global.hp
		playerhp.hp = global.hp	
		playerhp.realhp = global.hp		
	}


	vulnerable = false
	vulnerabletime = 0
	vulnerable_flick_info = {
		useFlash : true,
		doSound : true,
		time : 0,
		enabled : false,
	}

	
	
	killSelf = function() {
		if is_callable(destroy)
			destroy()
		instance_destroy()
	}
}
function do_boss_intro(_introbuffer = 30) {
	if instance_exists(obj_cutscene)
		exit;
	if skipintro {
		if (sprite_index != spr.idle) {
			sprite_index = spr.idle;
			introbuffer = _introbuffer;
		}
		if (introbuffer > _introbuffer)
			introbuffer = _introbuffer;
		with obj_player {
			states.set(actorState)
			hsp = 0;
			movespeed = 0
			flash = false
			xscale = -other.xscale
			sprite_index = spr.idle;
		}
		if introbuffer {
			introbuffer--;
		} else {
			choose_next_attack()
			spotlightID.expand = true;
			with obj_player
				states.set(normalState)
			
		}
		exit;
	}
	image_speed = 0.35;
	with (obj_player) {
		states.set(actorState)
		hsp = 0;
		movespeed = 0;
		flash = false
		xscale = -other.xscale;
		if animationEnd() {
			if sprite_index == spr.intro2
				image_index = image_number - 1;
			else if sprite_index == spr.intro3 {
				anim_set(spr.intro3loop)
			}
		}
	}
	if introbuffer {
		introbuffer--;
		if (animationEnd() && sprite_index == spr.intro2)
			image_index = image_number - 1;
	} else if (sprite_index == spr.intro1) {
		anim_set(spr.intro2)
		introbuffer = 70;
		with (obj_player)
			anim_set(spr.intro2)
	} else if (sprite_index == spr.intro2) {
		anim_set(spr.intro3)
		with obj_player {
			fmod_play_quick("event:/SFX/player/voice/bossscream");
			anim_set(spr.intro3)
		}
	} else if animationEnd() {
		switch sprite_index {
			case spr.intro3:
				sprite_index = spr.intro3loop;
				introbuffer = 130;
				break;
			case spr.intro3loop:
				sprite_index = spr.intro3end;
				break;
			case spr.intro3end:
				choose_next_attack()
				spotlightID.expand = true;
				with obj_player
					anim_set(spr.intro3end)
				break;
		}
	}

}
