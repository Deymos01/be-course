-- 15. Сколько донатов собрал каждый стример.
-- В ответе все стримеры: без донатов donations = 0 и total_amount = 0.00;
-- team — команда с left_at IS NULL, иначе пусто.
--
-- Колонки: streamer, platform, team, donations, total_amount
-- Порядок: total_amount по убыванию, при равенстве streamer по возрастанию
-- Строк:   40

SELECT 
    s.nickname AS streamer,
    p.name AS platform,
    t.name AS team,
    COUNT(donation_id) AS donations,
    SUM(sd.amount) AS total_amount
FROM streamers s
    JOIN platforms p ON p.platform_id = s.platform_id
    LEFT JOIN team_members tm ON s.player_id = tm.player_id AND tm.left_at IS NULL
    LEFT JOIN teams t ON t.team_id = tm.team_id
    LEFT JOIN streams ON streams.streamer_id = s.streamer_id
    LEFT JOIN stream_donations sd ON sd.stream_id = streams.stream_id
GROUP BY streamer, platform, team
ORDER BY total_amount DESC, streamer ASC;