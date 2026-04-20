timer--;
if (timer <= 0)
{
    if (phase == 0)
    {
        phase = 1;
        timer = game_get_speed(gamespeed_fps) * 7;
        layer_set_visible("Overlay", false);
    }
    else
    {
        room_goto(rm_welcome);
    }
}
