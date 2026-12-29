image_speed = 0.1;
if (instance_number(object_index) > 1)
{
	instance_destroy();
	exit;
}
depth = 101;
state = 0;
x = 960 - 100;
y = 540 - 100;
add_y = -150;
global.currency_total = 0;
global.currency_reduction = 0;
if global.currency_total_add > 0 {
	alarm[0] = 100;
	state = -1
}
