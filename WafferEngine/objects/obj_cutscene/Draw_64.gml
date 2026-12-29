if is_callable(draw) {
	if method_get_self(draw) != variables
		draw = method(variables, draw)
	draw()
}