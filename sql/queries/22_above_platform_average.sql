-- 22. Стримеры с подписчиками выше среднего по своей площадке.
-- Строго больше среднего по всем стримерам площадки, сам стример в среднее входит;
-- platform_avg до 2 знаков; team — тег действующей команды, иначе NULL.
--
-- Колонки: streamer, platform, followers, platform_avg, team
-- Порядок: followers по убыванию, при равенстве streamer по возрастанию
-- Строк:   16

WITH avg_followers AS (
    SELECT
        p.platform_id,
        p.name AS platform,
        AVG(s.followers) AS platform_avg
    FROM platforms p
        JOIN streamers s ON s.platform_id = p.platform_id
    GROUP BY p.platform_id, p.name
)
SELECT
    s.nickname AS streamer,
    af.platform,
    s.followers,
    ROUND(af.platform_avg, 2) AS platform_avg,
    t.tag AS team
FROM streamers s
    JOIN avg_followers af ON af.platform_id = s.platform_id
    LEFT JOIN team_members tm ON tm.player_id = s.player_id AND tm.left_at IS NULL
    LEFT JOIN teams t ON t.team_id = tm.team_id
WHERE s.followers > af.platform_avg
ORDER BY s.followers DESC, streamer ASC;