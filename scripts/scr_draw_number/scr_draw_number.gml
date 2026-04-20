s_digit_sprites = [];


function scr_draw_number_module_init()
{
    s_digit_sprites = [
        spr_digit_0, spr_digit_1, spr_digit_2, spr_digit_3, spr_digit_4,
        spr_digit_5, spr_digit_6, spr_digit_7, spr_digit_8, spr_digit_9
    ];
}


function scr_draw_number(score, x, y, alignx, aligny, scale)
{
    var _str  = string(max(0, floor(score)));
    var _len  = string_length(_str);
    var _step = 100 * scale;

    x -= (_len * 100) * alignx * scale;
    y -= 140 * aligny * scale;

    for (var i = 0; i < _len; i++) {
        var _digit = real(string_char_at(_str, i + 1));
        draw_sprite_ext(
            s_digit_sprites[_digit],
            0,
            x + i * _step,
            y,
            scale,
            scale,
            0,
            c_white,
            1
        );
    }
}
