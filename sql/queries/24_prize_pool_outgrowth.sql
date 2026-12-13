-- 24. Турниры, чей призовой фонд больше суммы призовых всех предыдущих.
-- Предыдущие — со строго меньшим started_at, сравнение строгое; у первого турнира
-- prev_total и prev_count нули, не NULL; matches_played — число матчей турнира.
--
-- Колонки: tournament, started_at, prize_pool, prev_total, prev_count, matches_played
-- Порядок: started_at по возрастанию
-- Строк:   2

WITH prev AS (
    SELECT
        t.tournament_id,
        t.name,
        t.prize_pool,
        t.started_at,
        (SELECT COUNT(*) FROM tournaments t2 WHERE t2.tournament_id <> t.tournament_id AND t2.started_at < t.started_at) AS prev_count,
        (SELECT COALESCE(SUM(prize_pool), 0) FROM tournaments t2 WHERE t2.tournament_id <> t.tournament_id AND t2.started_at < t.started_at) AS prev_total,
        (SELECT COUNT(*) FROM matches m WHERE m.tournament_id = t.tournament_id) AS matches_played
    FROM tournaments t
)
SELECT
    name AS tournament,
    started_at,
    prize_pool,
    prev_total,
    prev_count,
    matches_played
FROM prev
WHERE prize_pool > prev_total
ORDER BY started_at;