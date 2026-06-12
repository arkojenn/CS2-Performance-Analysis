CREATE PROCEDURE usp_WinTieRate_PhilliesHomeAway
AS
BEGIN
    SELECT
        CASE 
            WHEN p.Away = 'Home' THEN 'Phillies Home Game'
            WHEN p.Away = 'Away' THEN 'Phillies Away Game'
        END AS Game_Location,
        COUNT(*) AS CS_Games_Played,
        SUM(CASE WHEN m.Game_Outcome IN ('Win', 'Forfeit (winning)', 'Tie') THEN 1 ELSE 0 END) AS CS_Wins_And_Ties,
        CAST(
            SUM(CASE WHEN m.Game_Outcome IN ('Win', 'Forfeit (winning)', 'Tie') THEN 1.0 ELSE 0 END)
            / NULLIF(COUNT(*), 0) * 100
        AS DECIMAL(5,2)) AS CS_Win_Tie_Rate_Pct
    FROM Match_Info m
    JOIN Phillies_2026 p ON m.Date = p.Date
    GROUP BY p.Away
    ORDER BY p.Away
END
GO