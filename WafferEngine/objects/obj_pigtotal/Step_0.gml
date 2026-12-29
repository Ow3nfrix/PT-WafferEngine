switch (state)
{
	case 1:
		add_y += 8;
		if (add_y >= 0) {
			state++;
			y += 20;
		}
		break;
	case 2:
		y = approach(y, 540 - 100, 6);
		if y == (540 - 100) {
			state++;
			buffer = 1;
		}
		break;
	case 3:
		if global.currency_total_add > 0 {
			global.currency_total_add--;
		} else {
			state = 0;
		}
		break;
}
