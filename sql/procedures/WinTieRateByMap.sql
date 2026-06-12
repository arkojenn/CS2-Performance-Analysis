CREATE PROCEDURE usp_WinTieRate_ByMap
AS
BEGIN
    SELECT
        m.Map,
        COUNT(*) AS Games_Played,
        SUM(CASE WHEN m.Game_Outcome IN ('Win', 'Forfeit (winning)') THEN 1 ELSE 0 END) AS Wins,
        SUM(CASE WHEN m.Game_Outcome = 'Tie' THEN 1 ELSE 0 END) AS Ties,
        SUM(CASE WHEN m.Game_Outcome IN ('Loss', 'Forfeit (losing)') THEN 1 ELSE 0 END) AS Losses,
        CAST(
            SUM(CASE WHEN m.Game_Outcome IN ('Win', 'Forfeit (winning)', 'Tie') THEN 1.0 ELSE 0 END)
            / NULLIF(COUNT(*), 0) * 100
        AS DECIMAL(5,2)) AS Win_Tie_Rate_Pct,
        CAST(
            SUM(CASE WHEN m.Game_Outcome IN ('Win', 'Forfeit (winning)', 'Tie') THEN 1.0 ELSE 0 END)
            / NULLIF(COUNT(*), 0) * 100
            -
            (SELECT 
                SUM(CASE WHEN Game_Outcome IN ('Win', 'Forfeit (winning)', 'Tie') THEN 1.0 ELSE 0 END)
                / NULLIF(COUNT(*), 0) * 100
             FROM Match_Info)
        AS DECIMAL(5,2)) AS Vs_Overall_Average
    FROM Match_Info m
    GROUP BY m.Map
    ORDER BY Games_Played DESC
END
GO