if (m_frameCountdown > 0)
{
    --m_frameCountdown;
    id.sprite_index = m_sprites[(m_frameCountdown / 30) % 10];
}
else
{
    instance_destroy(id);
}
