if !global.options.hud
    exit;

var xx = 960 / 2;
var yy = 540 - 50;
if global.escape.active && !obj_game.isSecret()
    yy -= 60;

text.alpha = fade
text.align(1, 2)
text.draw(floor(xx), floor(yy))
