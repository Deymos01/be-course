-- 18. Призовые турниров, до которых добрались игроки команды.
-- Турнир в зачёт один раз, если игрок сыграл его матч в составе: joined_at <=
-- started_at::date < left_at (пустой left_at — сейчас); команды без турниров не выводятся.
--
-- Колонки: team, tag, tournaments, prize_total
-- Порядок: prize_total по убыванию, при равенстве team по возрастанию
-- Строк:   22

WITH team_tournaments AS (
    SELECT DISTINCT
        t.team_id,
        t.name AS team,
        t.tag,
        tou.tournament_id,
        tou.prize_pool
    FROM teams t
        JOIN team_members tm ON tm.team_id = t.team_id
        JOIN match_players mp ON mp.player_id = tm.player_id
        JOIN matches m ON m.match_id = mp.match_id
        JOIN tournaments tou ON tou.tournament_id = m.tournament_id
    WHERE tm.joined_at <= m.started_at::DATE
        AND (tm.left_at IS NULL OR m.started_at::DATE < tm.left_at)
)
SELECT
    team,
    tag,
    COUNT(*) AS tournaments,
    SUM(prize_pool) AS prize_total
FROM team_tournaments
GROUP BY team_id, team, tag
ORDER BY prize_total DESC, team ASC;