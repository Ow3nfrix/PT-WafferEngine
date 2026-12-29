if image_alpha != 1
	exit;

if object_index == obj_escapecollect
    fmod_play_quick3D("event:/sfx/misc/escapecollect", x, y);
else if object_index == obj_escapecollectbig
    fmod_play_quick3D("event:/sfx/misc/escapecollectbig", x, y);
else if object_index == obj_bigcollect
	fmod_play_quick3D("event:/sfx/misc/bigcollect", x, y);
else
	fmod_play_quick3D("event:/sfx/misc/collect", x, y);

if is_callable(got)
	got()

global.combo.time = min(global.combo.time + combo_add, 60);
global.points += value;
if visible
	create_collect(x, y, sprite_index, value);
with instance_create_depth(x + 16, y, -100, obj_smallnumber)
    number = string(other.value)
instance_destroy();