function playerMachslide() {
machslideDeccel = 0.4
dashcloud2_img = 0
machslideState = new am_statemachineState("machslide")
machslideState.start = function() {
	hit_H = function() {
		if anim_is(spr.machslide, spr.machslidestart) {
			anim_set(spr.wallsplat)
			states.set(bumpState)
		}	
	}
}
machslideState.finish = function() {
	hit_H = -4
}
machslideState.step = function() {
    hsp = xscale * movespeed;

    var _move = right.held + left.held;
    movespeed = approach(movespeed, 0, machslideDeccel)
    
	anim_set_if_ended(spr.machslidestart, spr.machslide)
	image_speed = 0.35
    if anim_ended(spr.machslideboost, spr.machslideboost3) {
        if !grounded {
            if (sprite_index == spr.machslideboost)
                sprite_index = spr.machslideboostfall;
            else if (sprite_index == spr.machslideboost3)
                sprite_index = spr.machslideboostfall3;
        }
    }
    
    if floor(movespeed) <= 0 && anim_is(spr.machslide, spr.crouchslip) {
        states.set(normalState)   
		anim_set(spr.machslideend)
        movespeed = 0
    }
    
    if anim_ended(spr.machslideboost) || (anim_is(spr.machslideboostfall) && grounded) {
        hsp = 0
        xscale *= -1
        movespeed = 8
		states.set(machState)
		anim_set(spr.mach2)
		exit;
    }
    if anim_ended(spr.machslideboost3) || (anim_is(spr.machslideboostfall3) && grounded) {
        hsp = 0
        xscale *= -1
        movespeed = 12
		states.set(mach3State)
		anim_set(spr.mach3)
		exit;
    }   

    dashcloud2_img += 0.4
	if dashcloud2_img > sprite_get_number(spr_dashcloud2) - 1 && grounded {
		create_particle(x, bbox_bottom, PARTICLE.DASHCLOUD2, xscale)	
		dashcloud2_img = 0
	}
}
}