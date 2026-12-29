if !obj_game.isSecret() && global.escape.active 
	shake_cam(2, 0.3)
if shake_mag > 0
	shake_mag = approach(shake_mag, 0, shake_mag_acc)