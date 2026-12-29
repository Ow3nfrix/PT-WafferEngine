scroll--
var _move_h = inputIsPressed(inputVerb.MENU_RIGHT) - inputIsPressed(inputVerb.MENU_LEFT)
if _move_h != 0 {
	var _prev_select = ach_select
	ach_select = clamp(ach_select + _move_h, -1, array_length(achievements) - 1)
	if _prev_select != ach_select
		fmod_play_quick("event:/SFX/ui/optionmove")
}
if inputIsPressed(inputVerb.MENU_ACCEPT) && ach_select == -1 {
	instance_destroy()
	fmod_play_quick("event:/SFX/ui/menuback")
	inputClear(inputVerb.MENU_ACCEPT)
}