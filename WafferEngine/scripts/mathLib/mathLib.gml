function wave(_from, _to, _length, _offset, _time = noone) {
	var a4 = (_to - _from) * 0.5;
	var t = _time != noone ? _time : current_time;
	return _from + a4 + (sin((((t * 0.001) + (_length * _offset)) / _length) * (2 * pi)) * a4);
}