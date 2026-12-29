function add_bit(mask) {
	for (var i = 1; i < argument_count; i++)
		mask = mask | argument[i]
	return mask;
}
function remove_bit(mask) {
	for (var i = 1; i < argument_count; i++)
		mask = mask & ~argument[i]
	return mask;
}
function toggle_bit(mask) {
	for (var i = 1; i < argument_count; i++)
		mask = mask ^ ~argument[i]
	return mask;
}
function has_bit(mask, bit) {
	return (mask & bit) != 0;
}
function has_all_bits(mask, bits) {
	return (mask & bits) == bits;
}
function count_bits(value) {
	var c = 0
	for (var mask = value; mask > 0; mask = mask >> 1) {
		if has_bit(mask, 00000001)
			c++	
	}
	return c;
}
function bit_foreach(bits, maxBits, func) {
	for (var i = 00000001; i < maxBits ; i = i << 1) 
		func(i, bit_index(i), has_bit(bits, i))
}
function bit_index(val) {
	var i = 0
	var base = 00000001
	while base > 0 {
		if has_bit(base, val)
			return i;
		i++
		base = base << 1
	}
	return 0;
}
function bits_to_string(value, maxValue) {
	var output = ""
	while value > 0 {
		output += has_bit(value, 00000001) ? "1" : "0"
		value = value >> 1
	}
	while string_length(output) != count_bits(maxValue)
		output += "0"
	return output
}
