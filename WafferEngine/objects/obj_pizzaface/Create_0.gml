maxspeed = 8;
image_speed = 0.35;
savedcx = camera_get_view_x(view_camera[0]);
savedcy = camera_get_view_y(view_camera[0]);
savedx = x;
savedy = y;
x = obj_player.x;
y = obj_player.y;
alarm[1] = 10;
image_alpha = 0;
treasure = false;
snd = fmod_instance_create("event:/SFX/pizzaface/move");
fmod_instance_play(snd)