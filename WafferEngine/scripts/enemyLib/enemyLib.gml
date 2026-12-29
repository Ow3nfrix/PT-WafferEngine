function enemyInit(_move, _stun, _scared, _dead, _hitbox = noone) {
	hitbox = attachHitbox(_hitbox, noone)
	if instance_exists(hitbox) {
		array_push(hitbox.targets, [obj_player, function() {
			with obj_player
				receiveDamage()
		}])
	}
	steppy = false
	collision_init()
	states = new am_statemachine()
	enemyNormal()
	enemyScared()
	enemyStun()
	enemyGrabbed()
	enemyBlown()
	enemyAttack()
	xscale = image_xscale
	image_xscale = 1
	movespeed = 0
	xscale = 1
	targetMovespeed = 2
	depth = 0
	og_depth = depth
	
	blur = 0
	stunned = 0
	stomped = 0
	scared = 0
	attackCooldown = 0
	stuntouch = 0
	hitstun = 0
	provoked = 0	
	stunbirdImg = 0
	
	thrownAtHitstun = false
	supertaunted = false
	spr = {
		move : _move,
		stun : _stun,
		dead : _dead,
		scared : _scared,
	}
	can = {
		grab : true,
		scare : sprite_exists(spr.scared),
		stomp : true,
		stun : true,
		kill : true,
		stunAtSpawn : true,
		shakestun : true,
		destroy_oob: true, // destroy out of bounds
		killothers : false,
		supertauntkill : true,
		provoked : true,
	}
	timers = {
		stomp : 0,
		scared : 0,
		invincible : 0,
	}
	invtime = 0
	
	hp = 1
	receiveDamage = function(_finalhsp = 0, _finalvsp = 0) {
		hp--
		if hp == 0 {
			instance_destroy()
			exit;
		}
		// stun enemy if its still alive
	}
	

	states.set(normalState)
}
function collisionBoxUpdate(_player) {
	struct_foreach(timers, function(_name, _value) { timers[$ _name] = max(timers[$ _name] - 1, 0) })
	stomped = max(stomped - 1, 0)
	stunned = max(stunned - 1, 0)
	stuntouch = max(stuntouch - 1, 0)
	attackCooldown = max(attackCooldown - 1, 0)
	invtime = max(invtime - 1, 0)
	with _player {
		var _enemy = other.id
		var _is_boss = false
		if !place_meeting(x, y, other)
			exit;
		if _enemy.states.state == _enemy.grabbedState
			exit;
		if _enemy.states.state == _enemy.blownState
			exit;
		if _enemy.hitstun
			exit;
		// Stomp
		if y < _enemy.y && states.check(normalState, carryState) && vsp >= 0 && !grounded && !_enemy.timers.stomp && _enemy.can.stomp && !anim_is(spr.piledriver, spr.piledriverland) {
			vsp = -11
			jumpstop = true
			create_particle(x, y + 50, PARTICLE.STOMP)
			fmod_play_quick3D("event:/SFX/misc/stompenemy")
			if states.state == normalState
				anim_set(spr.stompprep)
			with _enemy {
	            if other.x != x
					xscale = -sign(x - other.x);      
	            hsp = other.xscale * 5;                
				states.set(stunState)
				if grounded
					vsp = -5
				timers.stomp = 15
				stunned = max(stunned, 100)				
			}
		}
		// Carry
		if states.state == grabdashState && _enemy.can.grab && !_enemy.invtime  {
			carryID = _enemy.id
			states.set(carryState)
			if up.held {
				vsp = -14;
				fmod_play_quick3D("event:/SFX/player/groundpound/prep")
                anim_set(spr.piledriver)
			} else {
				anim_set(movespeed <= 10 ? spr.haulingstart : spr.swingding)
				if !grounded
					vsp = -6		
			}
			with _enemy
				states.set(grabbedState)
		}
		// Stun
		if _enemy.states.check(_enemy.normalState, _enemy.stunState) && states.check(machState, machslideState, machrollState) && !_enemy.stuntouch && _enemy.can.stun && !_enemy.invtime {
			with _enemy {
				stuntouch = 15
				invtime = 5
				states.set(stunState)
				stunned = 100
				hsp = other.xscale * 12
				vsp = (other.y - 180 - y) / 60;
				xscale = -other.xscale
			}
			global.combotimepause = 15;
			repeat 2
				create_debris(_enemy.x, _enemy.y, spr_slapstar).vsp = irandom_range(-6, -11);
		}
		if instakill && _enemy.can.kill && !hitstun {
			hitstun = 5
			with _enemy {
				hitstun = 5
				hsp = other.xscale * (other.movespeed + 2)
				if abs(hsp) < 10
					hsp = xscale * 10
				vsp = -5
				invtime = 20
			}
			playerAtIntakill(_enemy)
		}
	}
}
function playerAtIntakill(_hit_id) {
	if states.state == mach3State && !anim_is(spr.Sjumpcancel)
		anim_set(spr.mach3hit)
	if (jump.buffer > 0 || jump.held) && !grounded && states.state != groundpoundState {
		vsp = -11
		jump.buffer = 0
	}
	global.combo.time = 60
	fmod_play_quick3D("event:/SFX/player/punch")
	smallCamShake	
	with _hit_id {
		xscale = -other.xscale
		
		with create_debris(x, y, spr_slapstar) {
			vsp = -irandom_range(8, 11);
			hsp = -irandom_range(-11, 11);
		}
		with create_debris(x, y, spr_baddiegibs) {
			vsp = -irandom_range(8, 11);
			hsp = -irandom_range(-11, 11);
		}
		create_particle_front(x, y, PARTICLE.PARRY)
	}
}