var _time    = current_time / 500;
var _amp     = 22;
var _scale   = 0.048;
var _spacing = 34;
var _count   = 24;

for (var i = 0; i < _count; i++) {
    var _x = i * _spacing + 8;

    var _y1 = 430 + _amp * sin(i * 0.55 + _time);
    draw_sprite_ext(spr_ball, 0, _x, _y1, _scale, _scale, 0, c_white, 1);

    var _y2 = 520 + _amp * sin(i * 0.55 - _time);
    draw_sprite_ext(spr_ball, 0, _x, _y2, _scale, _scale, 0, c_white, 1);
}

draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_black);
draw_text(400, 400, "PRESS SPACE TO PLAY");
draw_set_halign(fa_left);
draw_set_valign(fa_top);
