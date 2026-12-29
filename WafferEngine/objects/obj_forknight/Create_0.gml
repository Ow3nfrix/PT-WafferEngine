enemyInit(spr_forknight_walk, spr_forknight_stun, spr_forknight_scared, spr_forknight_dead, spr_forkhitbox)
hitbox.condition = function() {
	return states.state == normalState;	
}