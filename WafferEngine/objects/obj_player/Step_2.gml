if prev_intransfo != inTransfo {
	fmod_play_quick(inTransfo ? "event:/SFX/misc/intransfo" : "event:/SFX/misc/detransfo")
	if irandom(100) <= 70
		fmod_instance_play(inTransfo ? sounds.intransfo : sounds.outtransfo)		
}