function scr_draw_bar(_x, _y, _dx, _dy, _side, _count, _sprite)
{
    var _w     = sprite_get_width(_sprite);
    var _h     = sprite_get_height(_sprite);
    var _scale = _side / max(_w, _h);

    for (var i = 0; i < _count; i++)
    {
        draw_sprite_ext(
            _sprite, 0,
            _x + i * _dx,
            _y + i * _dy,
            _scale, _scale,
            0, c_white, 1
        );
    }
}
