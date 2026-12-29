if global.escape.active {
	instance_destroy();
	exit;
}
if room == rm_test
	add_stages("testlevel", "testboss")

level_xpad = (sprite_get_width(spr_tutorialbubble) * text_xscale) / (array_length(levelarray) + 1);