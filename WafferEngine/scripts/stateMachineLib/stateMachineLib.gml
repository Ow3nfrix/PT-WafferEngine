function am_statemachine() constructor {
	state = -4
	prevstate = -4
	owner = other.id
	static update = function() {
		if state == -4
			exit;
		state.step()
	}
	static check = function() {
		for (var i = 0; i < argument_count; i++) {
			if state == argument[i]
				return true;
		}
		return false;
	}
	static set = function(st) {
		var prev = state
		prevstate = prev
		with owner {
			if is_struct(prev) {
				if is_callable(prev.finish)
					prev.finish()
			}
		}
		state = st	
		if method_get_self(state.step) != owner && method_get_self(state.step) != undefined
			state.step = method(owner, state.step)
		if method_get_self(state.start) != owner && method_get_self(state.start) != undefined
			state.start = method(owner, state.start) 
		if method_get_self(state.finish) != owner && method_get_self(state.finish) != undefined
			state.finish = method(owner, state.finish)
		with owner {
			if is_struct(st) {
				if is_callable(st.start)
					st.start()
			}
		}
	}
}
function am_statemachineState(nm) constructor {
	name = nm
	start = -4
	step = -4
	finish = -4
}