load_arr = noone;
offload_arr = noone;

alarm[0] = 1;

screenshot = screenshot_gameplay()
gui = screenshot_gui()


scr_toggle_gameplay_objects(false)
	
sound_list = ds_list_create();
instance_list = ds_list_create();
afterLoad = noone
dark = false;
pause = false;
pauseID = noone;