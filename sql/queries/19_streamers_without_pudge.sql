-- 19. Стримеры, которые ни разу не брали Pudge.
-- Только стримеры с непустым player_id и без единой игры за 'Pudge'; team — тег
-- команды с left_at IS NULL, иначе пусто; games — все строки match_players игрока.
--
-- Колонки: streamer, platform, team, followers, games
-- Порядок: followers по убыванию, при равенстве streamer по возрастанию
-- Строк:   8

SELECT
    s.nickname AS streamer,
    p.name AS platform,
    COALESCE(t.tag, '') AS team,
    s.followers,
    COUNT(mp.match_id) AS games
FROM streamers s
    JOIN platforms p ON p.platform_id = s.platform_id
    LEFT JOIN team_members tm ON tm.player_id = s.player_id AND tm.left_at IS NULL
    LEFT JOIN teams t ON t.team_id = tm.team_id
    LEFT JOIN match_players mp ON mp.player_id = s.player_id
WHERE s.player_id IS NOT NULL
    AND NOT EXISTS (
        SELECT 1
        FROM match_players mp2
            JOIN heroes h ON h.hero_id = mp2.hero_id
        WHERE mp2.player_id = s.player_id AND h.name = 'Pudge'
    )
GROUP BY s.streamer_id, p.platform_id, t.team_id
ORDER BY s.followers DESC, s.nickname ASC;