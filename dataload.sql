copy matches( home_team,
    away_team,
    home_score,
    away_score,
    home_penalty,
    away_penalty,
    attendance,
    venue,
    round,
    match_date,
    referee,
    host,
    tournament_year)
FROM 'C:\SQL_PROJECTS\Project_3_FIFA_Worldcup\matches_clean_13columns.csv'
DELIMITER ','
CSV HEADER;

SELECT *
FROM matches
LIMIT 20;