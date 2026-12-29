
achievement = global.achievements[$ achievement]
if is_undefined(achievement)
	throw "ACHIEVEMENT NOT FOUND FOR: " + string(achievement)
sprite_index = achievement.sprite
image_index = achievement.ix
if achievement.unlocked
	image_index++
index = 0;
secretplus = 3;
alpha = 0;
collision = false;
image_speed = 0;
hidden = false;
depth = 100;
