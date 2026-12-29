if inputIsPressed(inputVerb.MENU_LEFT) {
	select = 0;
} else if inputIsPressed(inputVerb.MENU_RIGHT) {
	select = 1;
}
if inputIsPressed(inputVerb.MENU_ACCEPT) {
	if select == 0 {
		alarm[0] = -1
		instance_destroy();
	} else {
		postDestroy()
		alarm[0] = -1
		instance_destroy();
	}
	
	inputClear(inputVerb.JUMP)
}
