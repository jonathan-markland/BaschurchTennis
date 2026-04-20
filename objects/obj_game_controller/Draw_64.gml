var _gui_w      = display_get_gui_width();
var _gui_h      = display_get_gui_height();
var _scale      = _gui_h / 2200;
var _y          = _gui_h * 0.065;
var _lives_y    = _gui_h * 0.143;
var _lives_side = _gui_h * 0.042;

scr_draw_number(score_player,   _gui_w * 0.1, _y, 0.0, 0, _scale);
scr_draw_number(score_computer, _gui_w * 0.9, _y, 1.0, 0, _scale);

scr_draw_bar(_gui_w * 0.1,                          _lives_y,  (_lives_side + 4), 0, _lives_side, lives_player,   spr_ball);
scr_draw_bar(_gui_w * 0.9 - _lives_side, _lives_y, -(_lives_side + 4),           0, _lives_side, lives_computer, spr_ball);
