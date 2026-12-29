function playerCrouch() {	
crouchSpeed = 4
crouchState = new am_statemachineState("crouch")
crouchState.start = function() {
	anim_set(spr.crouchstart)
	mask_index = spr_player_crouchmask
}
crouchState.step = function() {
	var _move = right.held - left.held
	hsp = crouchSpeed * _move
	if _move != 0
		xscale = _move
	image_speed = 0.35
	if grounded {
		anim_set(_move != 0 ? spr.crouchmove : spr.crouch)	
	} else {
		anim_set_if_ended(spr.crouchjump, spr.crouchfall)
		if !anim_is(spr.crouchjump)
			anim_set(spr.crouchfall)	
	}
	doJumpStop()
	if doJump() {
		vsp = -8
		anim_set(spr.crouchjump)
	}
	if !down.held && grounded && scr_can_uncrouch() {
		states.set(normalState)
	}
}
crouchState.finish = function() {
	mask_index = spr_player_mask
}
}