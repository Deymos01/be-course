-- 20. Герои, которых на патче банили чаще, чем брали.
-- Патч — matches.patch_id; в ответе пары с bans строго больше picks, diff = bans - picks.
--
-- Колонки: version, hero, bans, picks, diff
-- Порядок: diff по убыванию, затем hero по возрастанию, затем version по возрастанию
-- Строк:   99

WITH count_bans AS (
    SELECT
        m.patch_id,
        mb.hero_id,
        p.version,
        h.name,
        COUNT(*) AS bans
    FROM matches m
        JOIN patches p ON p.patch_id = m.patch_id
        JOIN match_bans mb ON mb.match_id = m.match_id
        JOIN heroes h ON h.hero_id = mb.hero_id
    GROUP BY m.patch_id, mb.hero_id, p.version, h.name
),
    count_picks AS (
    SELECT
        m.patch_id,
        mp.hero_id,
        COUNT(*) AS picks
    FROM matches m
        JOIN patches p ON p.patch_id = m.patch_id
        JOIN match_players mp ON mp.match_id = m.match_id
        JOIN heroes h ON h.hero_id = mp.hero_id
    GROUP BY m.patch_id, mp.hero_id
)
SELECT
    cb.version,
    cb.name AS hero,
    cb.bans,
    COALESCE(cp.picks, 0) AS picks,
    cb.bans - COALESCE(cp.picks, 0) AS diff
FROM count_bans cb
    LEFT JOIN count_picks cp ON cb.patch_id = cp.patch_id AND cb.hero_id = cp.hero_id
WHERE cb.bans > COALESCE(cp.picks, 0)
ORDER BY diff DESC, hero ASC, version ASC;