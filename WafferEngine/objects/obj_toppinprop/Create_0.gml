image_speed = 0.35;
state = 0
image_xscale = choose(-1, 1);
alarm[0] = 80 + irandom(70);
idlespr = spr_toppincheese;
movespr = spr_toppincheese_run;
tauntspr = 300;
xscale = image_xscale
tauntID = noone
while scr_solid(x, y)
	y--;