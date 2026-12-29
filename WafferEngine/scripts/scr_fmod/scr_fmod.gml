
function fmod_print_last_result(_label) { show_debug_message(_label + ": " + string( fmod_last_result())) }
function vec3(_x = 0, _y = 0, _z = 0) {
	return { x : _x,
		y : _y,
		z : _z
	}
}
global.sounds = {}

// Smth like a cache thing
global.multipleSounds = {}
function fmod_play_multiple(_event, _x, _y) {
	if is_undefined(global.multipleSounds[$ _event])
		global.multipleSounds[$ _event] = fmod_instance_create(_event)
	if fmod_instance_isplaying(global.multipleSounds[$ _event])
		fmod_instance_stop(global.multipleSounds[$ _event], true)
	fmod_instance_move(global.multipleSounds[$ _event], _x, _y)
	fmod_instance_play(global.multipleSounds[$ _event])
}
//global.fmodSounds = {	}
function fmod_play_quick(_event) {
	//if struct_exists(global.fmodSounds, _event)
	//	fmod_instance_play(global.fmodSounds[$ _event])
	var inst = fmod_instance_create(_event)
	fmod_instance_play(inst)
	fmod_instance_destroy(inst)
}
function fmod_play_quick3D(_event, _x = x, _y = y) {
	var inst = fmod_instance_create(_event)
	fmod_instance_move(inst, _x, _y)
	fmod_instance_play(inst)
	fmod_studio_event_instance_release(inst)
}

#macro fmod_instance_destroy fmod_studio_event_instance_release
#macro	 fmod_instance_ispaused fmod_studio_event_instance_get_paused
#macro	 fmod_instance_valid fmod_studio_event_instance_is_valid
#macro	 fmod_instance_set_parameter fmod_studio_event_instance_set_parameter_by_name
#macro	 fmod_instance_get_pos fmod_studio_event_instance_get_timeline_position
function fmod_instance_play(_instance) {
	if _instance < 0 
		return false;
	return fmod_studio_event_instance_start(_instance)
}
function fmod_instance_isplaying(_instance) {
	if _instance < 0 
		return false;
	return fmod_studio_event_instance_get_playback_state(_instance) == FMOD_STUDIO_PLAYBACK_STATE.PLAYING || fmod_studio_event_instance_get_playback_state(_instance) == FMOD_STUDIO_PLAYBACK_STATE.STARTING 
}
function fmod_instance_isstopped(_instance) {
	if _instance < 0 
		return false;
	return fmod_studio_event_instance_get_playback_state(_instance) == FMOD_STUDIO_PLAYBACK_STATE.STOPPED
}
function fmod_instance_pause(_instance) {
	if _instance < 0 
		return false;
	return fmod_studio_event_instance_set_paused(_instance, true)
}
function fmod_instance_unpause(_instance) {
	if _instance < 0 
		return false;
	return fmod_studio_event_instance_set_paused(_instance, false)
}
function fmod_instance_stop(_instance, _inmediate = true) {
	if _instance < 0 
		return false;
	fmod_studio_event_instance_stop(_instance, _inmediate ? FMOD_STUDIO_STOP_MODE.IMMEDIATE : FMOD_STUDIO_STOP_MODE.ALLOWFADEOUT)
}
function fmod_instance_create(_event) {
	var event_desc = fmod_studio_system_get_event(_event)
	if !fmod_studio_event_description_is_valid(event_desc)
		throw _event + " not valid [FMOD]"
	return fmod_studio_event_description_create_instance(event_desc)
}
function fmod_instance_kill(_instance) {
	fmod_instance_stop(_instance)
	fmod_studio_event_instance_release(_instance)
}

function fmod_instance_move(_instance, _x = x, _y = y) {
	var _z = 0
	if !fmod_studio_event_description_is_3d(fmod_studio_event_instance_get_description(_instance))
		throw fmod_studio_event_description_get_path(_instance) + " not a 3d sound [FMOD]"
	fmod_studio_event_instance_set_3d_attributes(_instance, {
		position: vec3(_x, _y, _z),
		velocity: vec3(),
		forward: vec3(0, 0, 1),
		up: vec3(0, 1, 0),
	})
}
