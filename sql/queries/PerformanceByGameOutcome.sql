SELECT
    COUNT(*) AS Total_Games,
    SUM(CASE WHEN Game_Outcome IN ('Win', 'Forfeit (winning)') THEN 1 ELSE 0 END) AS Wins,
    SUM(CASE WHEN Game_Outcome = 'Tie' THEN 1 ELSE 0 END) AS Ties,
    SUM(CASE WHEN Game_Outcome IN ('Loss', 'Forfeit (losing)') THEN 1 ELSE 0 END) AS Losses,
    CAST(
        SUM(CASE WHEN Game_Outcome IN ('Win', 'Forfeit (winning)', 'Tie') THEN 1.0 ELSE 0 END)
        / COUNT(*) * 100
    AS DECIMAL(5,2)) AS Win_Tie_Rate_Pct
FROM Match_Info