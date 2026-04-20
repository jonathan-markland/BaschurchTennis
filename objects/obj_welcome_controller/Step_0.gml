pan_x += pan_speed;
if (pan_x >= pan_max || pan_x <= 0) pan_speed = -pan_speed;
pan_x = clamp(pan_x, 0, pan_max);
layer_x("layer_background", -pan_x);

if (keyboard_check_pressed(vk_space)) {
    room_goto(rm_gameplay);
}
