-- 26. Нарастающая сумма донатов внутри каждого стрима Вжлинка за 2021 год.
-- Стримы Вжлинка, начавшиеся в 2021 году по UTC, строка на каждый донат; running_total —
-- нарастающая сумма донатов своего стрима по sent_at_sec.
--
-- Колонки: stream_id, title, sent_at_sec, donor, amount, running_total
-- Порядок: stream_id по возрастанию, внутри стрима sent_at_sec по возрастанию
-- Строк:   192

SELECT
    s.stream_id,
    s.title,
    sd.sent_at_sec,
    sd.nickname AS donor,
    sd.amount,
    SUM(sd.amount) OVER (PARTITION BY sd.stream_id ORDER BY sd.sent_at_sec ASC) AS running_total
FROM streams s
    JOIN streamers sr ON s.streamer_id = sr.streamer_id
    JOIN stream_donations sd ON sd.stream_id = s.stream_id
WHERE sr.nickname = 'Вжлинк'
    AND EXTRACT(YEAR FROM s.started_at AT TIME ZONE 'UTC') = 2021;