hallwayDir = 1
verticalstate = 0
vertical_x = 0
vhallwaydirection = 0
verticalbuffer = 0
targetDoor = noone
speedlines = true
speedlines_img = 0
paletteselect = 1
pattern = noone
pattern_ix = 0
windingAnim = 0
eventFrames = new scr_frameEvent()
collision_init()
initPlayerSprites()
player_init_states()
player_init_sounds()
player_init_utils()
hitstun = 0
depth = -6
movespeed = 0
move = 0 
xscale = 1
yscale = 1
dir = 0
coyote = 0
jumpstop = false
pushHsp = 0
pushVsp = 0
roomstartInfo = noone
tauntImg = 0
instakill = false
cloudeffect = 0
chargeImg = 0
piledrivereffect = 0
blureffect = false
mach3effect = false
dashcloudImg = 0
superjumpeffect = 0
superchargeeffect = 0
doJump = function(_include_buffer = true) {
	var cond = (grounded && vsp >= 0) || coyote
	if _include_buffer {
		if jump.buffer && cond {
			jump.buffer = 0
			jumpstop = false
			return true;
		}
		return false;
	}
	if cond
		jumpstop = false
	return cond;
}
doJumpStop = function() {
	if !jump.held && !grounded && vsp < 0 && !jumpstop {
		vsp /= 20
		jumpstop = true	
	}
}
check_mach_dive = function() {
	if grounded && vsp > 0
		return down.held;
	return down.held;
}
	
	
left = inputGetVerb(inputVerb.LEFT)
right = inputGetVerb(inputVerb.RIGHT)
down = inputGetVerb(inputVerb.DOWN)
up = inputGetVerb(inputVerb.UP)
jump = inputGetVerb(inputVerb.JUMP)
mach = inputGetVerb(inputVerb.MACH)
grab = inputGetVerb(inputVerb.GRAB)
taunt = inputGetVerb(inputVerb.TAUNT)
groundpound = inputGetVerb(inputVerb.GROUNDPOUND)
superjump = inputGetVerb(inputVerb.SUPERJUMP)
mach3afterimage = 0
solidafterimage = 0
blurafterimage = 0
afterimages = {
	mach : false,
	blur : false,
	Solid : false
}
flash = 0
flashTime = -1
