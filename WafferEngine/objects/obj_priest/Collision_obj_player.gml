var _transfo = false;
var _state = other.states.state.name;
with other {
	if inTransfo && states.state != actorState  {
		if hsp != 0 
			xscale = sign(hsp)
		if hsp == movespeed
			hsp = xscale * abs(movespeed)
		states.set(normalState)
		dir = xscale;
		_transfo = true;
		create_particle_front(x, y, PARTICLE.POOFEFFECT)
	}
}
if (_transfo) {
	fmod_play_quick("event:/SFX/misc/pray")
	var p = other.id;
	instance_create_depth(other.x - 540, camera_get_view_y(view_camera[0]) - 100, -99, obj_priestangel).priestID = id;
	anim_set(spr_priest_pray);
	if ds_list_find_index(global.saveroom, id) != -1
		exit;
	if !collect
		exit;
	notification_push(NOTIF.PRIEST, [room, id, _state]);
	addToSaveroom()
	var val = 500;
	global.points += val;
	global.combo.time = 60;
	with instance_create_depth(x + 16, y, -100, obj_smallnumber)
		number = string(val);
	fmod_play_multiple("event:/SFX/misc/collect", x, y);
	var d = round(val / 16);
	for (var i = 0; i < val; i += d)
		create_collect(other.x + irandom_range(-60, 60), other.y + irandom_range(-60, 60), choose(spr_shroomcollect, spr_tomatocollect, spr_cheesecollect, spr_sausagecollect, spr_pineapplecollect), d);
}