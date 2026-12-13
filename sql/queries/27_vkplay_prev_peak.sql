-- 27. Пик онлайна против пика предыдущего эфира того же стримера.
-- Только площадка 'VK Play Live'; prev_peak — пик предыдущего по started_at эфира того
-- же стримера, delta — их разность; первый эфир каждого стримера не выводится.
--
-- Колонки: streamer, followers, started_at, title, peak_viewers, prev_peak, delta
-- Порядок: followers по убыванию, внутри стримера started_at по возрастанию
-- Строк:   592

WITH vk_streams AS (
    SELECT
        st.nickname AS streamer,
        st.followers,
        s.started_at,
        s.title,
        s.peak_viewers,
        LAG(s.peak_viewers) OVER (PARTITION BY s.streamer_id ORDER BY s.started_at) AS prev_peak
    FROM streams s
        JOIN streamers st ON st.streamer_id = s.streamer_id
        JOIN platforms p ON p.platform_id = st.platform_id
    WHERE p.name = 'VK Play Live'
)
SELECT
    streamer,
    followers,
    started_at,
    title,
    peak_viewers,
    prev_peak,
    peak_viewers - prev_peak AS delta
FROM vk_streams
WHERE prev_peak IS NOT NULL
ORDER BY followers DESC, started_at ASC;