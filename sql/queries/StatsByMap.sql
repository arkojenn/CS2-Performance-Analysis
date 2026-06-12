SELECT
    m.Map,
    COUNT(*) AS Games_Played,
    AVG(pd.Kills) AS Avg_Kills,
    AVG(pd.Deaths) AS Avg_Deaths,
    AVG(pd.Assists) AS Avg_Assists,
    CAST(AVG(CAST(pd.Kills AS FLOAT) / NULLIF(pd.Deaths, 0)) AS DECIMAL(5,2)) AS Avg_KD_Ratio,
    AVG(pd.Score) AS Avg_Score
FROM Match_Info m
JOIN Player_Data pd ON m.Game_ID = pd.Game_ID
WHERE pd.Player = '2steadfst2furius'
GROUP BY m.Map
ORDER BY Games_Played DESC