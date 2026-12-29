
if flash && flashTime == -1 {
	flashTime = 5
}
if flashTime > 0
	flashTime--
else {
	flashTime = -1
	flash = false
}
updateSounds()
if hitstun {
	if hitstun > 0
		hitstun--	
	if hitstun == 0 {
		if is_callable(atHitstun) {
			atHitstun()
			atHitstun = noone	
		}
	}
	image_index -= image_speed
	exit;
}
ladderbuffer = max(ladderbuffer - 1, 0)
invtime = max(invtime - 1, 0)
if superchargecount > 9 {
	if !supercharged {
        create_transformation_tip("[updown][U]+[T] Supertaunt", "supertaunt");
        fmod_play_quick3D("event:/SFX/player/gotsupertaunt");
		supercharged = true
	}
}
if supercharged && states.state != actorState {
    if superchargeeffect > 0
        superchargeeffect--;
    else if states.check(normalState, machState, mach3State) {
        superchargeeffect = 4;
		create_particle_front_ranged(x, y, choose(PARTICLE.SUPERTAUNT1, PARTICLE.SUPERTAUNT2, PARTICLE.SUPERTAUNT3, PARTICLE.SUPERTAUNT4, PARTICLE.SUPERTAUNT5), 50, 50)
    }
}
carry_x += pushHsp
carry_y += pushVsp
carry_x += walloffset
pushHsp = approach(pushHsp, 0, 0.5)
walloffset = approach(walloffset, 0, 0.5)
eventFrames.update()

if sprite_index == spr.winding && states.state != normalState
	windingAnim = 0;
if states.check(mach3State, machState, climbwallState) {
	if windingAnim < 2000
		windingAnim = min(windingAnim + 1, 2000)
}

if movespeed > 12 && abs(hsp) > 12 && states.state == mach3State {
	speedlines = true
	speedlines_img += 0.5
	speedlines_img %= sprite_get_number(spr_speedlines)
} else {
	speedlines = false	
}

if mach3effect {
	if mach3afterimage > 0
		mach3afterimage--
	else {
		with new createAfterimage(AFTERIMAGE.MACH)
			image_xscale = other.xscale	
		mach3afterimage = 5
	}
} else {
	mach3afterimage = 0
}
mach3effect = false

if blureffect {
	if blurafterimage > 0
		blurafterimage--
	else {
		with new createAfterimage(AFTERIMAGE.BLUR)
			image_xscale = other.xscale		

		blurafterimage = 5
	}
}
blureffect = false
// Le coyote time :sparkleemoji:
coyote = max(0, coyote - 1)

// Collision
prevgrounded = grounded
collision_update()
//collision_update()

if !grounded && prevgrounded && vsp >= 0
	coyote = 8
if grounded && vsp >= 0 && jumpstop
	jumpstop = false

states.update()


if (y > (room_height + 300) || y < -800) && !place_meeting(x, y, obj_verticalHallway) && !instance_exists(obj_cutscene) && room != timesuproom && room != rank_room {
	notification_push(NOTIF.TECHNICALDEIFFICULTY, states.state.name);
	cutscene_create(cutsceneTechnicaldiiff)
	smallCamShake
	fmod_play_quick3D("event:/SFX/player/groundpound/hit", x, room_height - 100);
}
