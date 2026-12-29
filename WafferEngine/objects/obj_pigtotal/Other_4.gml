if !is_hubroom() {
	instance_destroy()
	exit;	
}
if instance_number(object_index) > 1
	exit;
visible = !instance_exists(obj_achievementviewer);
if global.escape.active {
	instance_destroy();
	exit;
}
for (var i = 0; i < array_length(global.levels); i++) {
	if is_boss(global.levels[i].name)
		continue;
	if global.levels[i].has_toppins == false
		continue;
	bit_foreach(get_level_data(global.levels[i].name).toppins, TOPPINS.ALL, function(_bit, _index, _toggled) {
		if _toggled
			global.currency_total += 10
	}) 
}

// Do you reduction calculation here im not going any further
//var _worlds =
//[
//	"w1stick",
//	"w2stick",
//	"w3stick",
//	"w4stick",
//	"w5stick"
//];
//for (var i = 0; i < array_length(_worlds); i++)
//{
//	var b = _worlds[i];
//	var r = ini_read_real(b, "reduction", 0);
//	if (r > 0 && global.stickreq[i] != r)
//	{
//		ini_write_real(b, "reduction", global.stickreq[i]);
//		r = global.stickreq[i];
//	}
//	global.currency_reduction += ini_read_real(b, "reduction", 0);
//}
//if (ini_read_real("w5stick", "mooneyunlocked", false))
//{
//	instance_destroy();
//}
//ini_close();
