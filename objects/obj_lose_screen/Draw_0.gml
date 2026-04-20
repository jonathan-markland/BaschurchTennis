var _spr    = spr_computer_wins;
var _sw     = sprite_get_width(_spr);
var _sh     = sprite_get_height(_spr);
var _scale  = min(room_width / _sw, room_height / _sh);
var _ox     = (room_width  - _sw * _scale) * 0.5;
var _oy     = (room_height - _sh * _scale) * 0.5;

draw_set_color(c_black);
draw_rectangle(0, 0, room_width, room_height, false);
draw_sprite_ext(_spr, 0, _ox, _oy, _scale, _scale, 0, c_white, 1);

