alarm[0] = 60;
timer--;
if timer <= 0 {
	postDestroy()
	instance_destroy()
}
