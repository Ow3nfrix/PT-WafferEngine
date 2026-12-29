alpha = 1
surf = -4
active = false
depth = -7;
desireddepth = -6;
var find = "Tiles_Secret"
tiles = []
var a = layer_get_all()
for (var i = array_length(a) - 1; i > -1; i--) {
	var l = a[i]
	if string_pos(find, layer_get_name(l))
		array_push(tiles, layer_get_name(l))
}
array_foreach(tiles, function(val) { layer_set_visible(val, false) })
