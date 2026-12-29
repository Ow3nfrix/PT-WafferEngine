var _x = savedx - savedcx;
var _y = savedy - savedcy;
while (_x > (960 - 100))
{
    _x -= 20;
}
while (_y > (540 - 100))
{
    _y -= 20;
}
while (_x < 100)
{
    _x += 20;
}
while (_y < 100)
{
    _y += 20;
}
with instance_create_depth(_x, _y, depth, obj_shakeanddie)
    sprite_index = spr_pizzafacedead;
fmod_play_quick3D("event:/SFX/misc/explosion", _x, _y);
fmod_play_quick3D("event:/SFX/player/groundpound/hit", _x, _y);

