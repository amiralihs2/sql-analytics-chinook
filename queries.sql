
-- Example analytics queries (feel free to extend)
-- 1) Top artists by number of tracks
SELECT a.Name AS Artist, COUNT(t.TrackId) AS TrackCount
FROM artists a
JOIN albums al ON a.ArtistId = al.ArtistId
JOIN tracks t ON al.AlbumId = t.AlbumId
GROUP BY a.Name
ORDER BY TrackCount DESC;

-- 2) Average track length (seconds) by album
SELECT al.Title AS Album, ROUND(AVG(t.Milliseconds)/1000.0, 1) AS AvgSeconds
FROM albums al
JOIN tracks t ON al.AlbumId = t.AlbumId
GROUP BY al.Title
ORDER BY AvgSeconds DESC;

-- 3) Revenue estimate by album (sum of UnitPrice)
SELECT al.Title AS Album, ROUND(SUM(t.UnitPrice), 2) AS EstRevenue
FROM albums al
JOIN tracks t ON al.AlbumId = t.AlbumId
GROUP BY al.Title
ORDER BY EstRevenue DESC;

-- 4) Window function: rank albums by avg track length
SELECT Album, AvgSeconds,
       RANK() OVER (ORDER BY AvgSeconds DESC) AS RankByLength
FROM (
    SELECT al.Title AS Album, AVG(t.Milliseconds)/1000.0 AS AvgSeconds
    FROM albums al
    JOIN tracks t ON al.AlbumId = t.AlbumId
    GROUP BY al.Title
);
