
if hitstun {
	if hitstun > 0 
		hitstun--
	if hitstun == 0 {
		if thrownAtHitstun {
			states.set(blownState)	
			thrownAtHitstun = false
		} else {
			receiveDamage()
		}
	}
	
	image_index -= image_speed	
	exit;
}
if states.state == blownState {
	if blur > 0 
		blur--
	else {
		with new createAfterimage(AFTERIMAGE.BLUR)
			image_xscale = other.xscale
		blur = 5	
	}
} else {
	blur = 0	
}
collision_update()
states.update()
collisionBoxUpdate(obj_player)
var player = instance_nearest(x, y, obj_player);
var _in_range = ((player.x > (x - 400) && player.x < (x + 400)) && (y <= (player.y + 90) && y >= (player.y - 130)) && ((player.xscale > 0 && x >= player.x) || (player.xscale < 0 && x <= player.x)))
var _collision_line = collision_line(x, y, player.x, player.y, obj_solid, false, true)
var _player_scaring = player.states.check(player.mach3State)
if states.check(normalState, stunState) && can.scare && _in_range && _player_scaring && _collision_line == -4 {  // (player.state == UnknownEnum.Value_79 && player.swingdingdash <= 0 && player.sprite_index == player.spr_swingding)))
    states.set(scaredState)
    if (x != player.x)
        xscale = -sign(x - player.x);
    scared = 100;        
	if irandom(100) <= 5
	    fmod_play_quick3D("event:/SFX/enemy/scream");           
	vsp = max(vsp, 0);
    if grounded
        vsp = -3;
}