-- 23. Игроки, поигравшие больше чем за одну команду.
-- Считаются различные team_id по всем периодам, строго больше одного; current_team —
-- название команды с пустым left_at, current_team и streamer могут быть NULL.
--
-- Колонки: player, country, teams_count, current_team, streamer
-- Порядок: teams_count по убыванию, при равенстве player по возрастанию
-- Строк:   25

WITH curr_team AS (
    SELECT
        tm.player_id,
        t.team_id,
        t.name AS team_name
    FROM team_members tm
        JOIN teams t ON t.team_id = tm.team_id
    WHERE tm.left_at IS NULL
)
SELECT
    p.nickname AS player,
    p.country,
    COUNT(DISTINCT tm.team_id) AS teams_count,
    ct.team_name AS current_team,
    s.nickname AS streamer
FROM team_members tm
    JOIN players p ON tm.player_id = p.player_id
    LEFT JOIN streamers s ON s.player_id = p.player_id
    LEFT JOIN curr_team ct ON ct.player_id = tm.player_id
GROUP BY p.player_id, ct.team_name, s.nickname
HAVING COUNT(DISTINCT tm.team_id) > 1
ORDER BY teams_count DESC, player ASC;