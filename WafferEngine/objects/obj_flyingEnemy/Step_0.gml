if vsp < 20
    vsp += grav;
if buffer > 0
    buffer--;

x += hsp;
y += floor(vsp);

if buffer
	exit
if obj_player.instakill && place_meeting(x, y, obj_player) {
    vsp = random_range(-10, -18);
    hsp = sign(x - obj_player.x) * random_range(10, 18);
    grav = 0.4;
    angle = 0;
    spinspeed = choose(0, 0, 0, 10, 20);
    alarm[0] = 5;
    cigar = false;
    stomped = false;
    create_particle(x, y, PARTICLE.BANG);
    buffer = 10
    if x != obj_player.x
        image_xscale = -sign(x - obj_player.x);
}

