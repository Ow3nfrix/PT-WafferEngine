with other {
	if up.held && ladderbuffer <= 0 && states.check(normalState, machState, mach3State, attackState) {
		jump.buffer = 0;
		states.set(ladderState)
		x = other.x + 16;
		y = floor(y);
		if (y % 2) == 1
			y -= 1;
	}
}
