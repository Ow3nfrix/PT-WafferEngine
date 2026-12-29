x = 960 - 120;
y = 540 + 200;
finish = false;
movespeed = 5;
paletteselect = 1;
spr_palette = noone;
texture = noone;
previousID = noone;
if (instance_number(obj_cheftask) > 1) {
	var b = instance_find(obj_cheftask, instance_number(obj_cheftask) - 2);
	if instance_exists(b)
		previousID = b;
}
