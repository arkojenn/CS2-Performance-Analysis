CREATE PROCEDURE usp_WinTieRate_SoloVsFriends
AS
BEGIN
    SELECT
        CASE 
            WHEN m.Num_Friends_In_Game = 0 THEN 'Solo'
            WHEN m.Num_Friends_In_Game = 1 THEN 'With 1 Friend'
            WHEN m.Num_Friends_In_Game = 2 THEN 'With 2 Friends'
            WHEN m.Num_Friends_In_Game = 3 THEN 'With 3 Friends'
            ELSE 'With 4+ Friends'
        END AS Session_Type,
        COUNT(*) AS Games_Played,
        SUM(CASE WHEN m.Game_Outcome IN ('Win', 'Forfeit (winning)', 'Tie') THEN 1 ELSE 0 END) AS Wins_And_Ties,
        CAST(
            SUM(CASE WHEN m.Game_Outcome IN ('Win', 'Forfeit (winning)', 'Tie') THEN 1.0 ELSE 0 END)
            / NULLIF(COUNT(*), 0) * 100
        AS DECIMAL(5,2)) AS Win_Tie_Rate_Pct
    FROM Match_Info m
    GROUP BY m.Num_Friends_In_Game
    ORDER BY m.Num_Friends_In_Game
END
GO