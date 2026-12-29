function color_swap(outline, othercolor, alpha1 = 1, alpha2 = 1) {
	shader_set(shd_colorswap);
	var loc_black = shader_get_uniform(shd_colorswap, "u_color_black");
	var loc_other = shader_get_uniform(shd_colorswap, "u_color_other");
	var loc_black_alpha = shader_get_uniform(shd_colorswap, "u_color_black_alpha");
	var loc_other_alpha = shader_get_uniform(shd_colorswap, "u_color_other_alpha");
	shader_set_uniform_f(loc_other, color_get_red(othercolor) / 255, color_get_green(othercolor) / 255, color_get_blue(othercolor) / 255); 
	shader_set_uniform_f(loc_black, color_get_red(outline) / 255, color_get_green(outline) / 255, color_get_blue(outline) / 255);
	shader_set_uniform_f(loc_black_alpha, alpha1);
	shader_set_uniform_f(loc_other_alpha, alpha2);
}
