struct_foreach(sounds, function(_name, _val) {
	if _val != noone
		fmod_instance_kill(_val)
})