vines.y = lerp(vines.y, pause ? 0 : -sprite_get_height(spr_pause_vine), 0.1)
border.x = lerp(border.x, pause ? 960 : 960 + 100, 0.1)
border.y = lerp(border.y, pause ? 540 : 540 + 96, 0.1)
cursorPos.x = lerp(cursorPos.x, cursorPos.target_x, 0.1)
cursorPos.y = lerp(cursorPos.y, cursorPos.target_y, 0.1)
pausealpha = approach(pausealpha, pause, 0.1)

if instance_exists(obj_options)
	exit;
if instance_exists(obj_achievement_pause)
	exit;

if !pause
	optionSelect = 0
if global.currentLevel != ""
	optionArray = [doResume, goToOptions, doRetry, goToCheftasks, exitLevel]
else
	optionArray = [doResume, goToOptions, goToTitlescreen]
var _move_v = inputIsPressed(inputVerb.MENU_DOWN) - inputIsPressed(inputVerb.MENU_UP)
var _can_pause = !instance_exists(obj_cutscene) && !instance_exists(obj_endlevelfade) && room != rank_room && room != timesuproom && room != rm_mainmenu
if _move_v != 0 && pause {
	fmod_play_quick("event:/SFX/ui/move")
	optionSelect = clamp(optionSelect + _move_v, 0, array_length(optionArray) - 1)	
}
with optionArray[optionSelect] {
	if method_get_self(func) != other.id
		func = method(other.id, func)
}
if pause {
	if inputIsPressed(inputVerb.MENU_ACCEPT) {
		optionArray[optionSelect].func()
		exit;
	}
}
if inputIsPressed(inputVerb.PAUSE) && (pause || _can_pause) {
	pause = !pause
	if pause {
		inputGroupBlock(inputGroup.PLAYER, true, false)
		fmod_instance_play(pausetheme)
		fmod_studio_bus_set_paused(fmod_studio_system_get_bus("bus:/music"), true)
		fmod_studio_bus_set_paused(fmod_studio_system_get_bus("bus:/sfx"), true)
		
		
        cursorPos.y = -100
		cursorPos.x = 200
		
		scr_toggle_gameplay_objects(false)
		screenshot = screenshot_gameplay()
		GUIscreenshot = screenshot_gui()
	
	} else {
		sprite_delete(screenshot)
		sprite_delete(GUIscreenshot)
		
		doResume.func()
	}
	
}