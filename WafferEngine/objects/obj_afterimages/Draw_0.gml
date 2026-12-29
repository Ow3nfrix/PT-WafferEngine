for (var i = 0; i < ds_list_size(global.afterimages); i++) {
	with global.afterimages[| i]
		draw()
}