CREATE TABLE matches (
    id SERIAL PRIMARY KEY,
    home_team VARCHAR(100),
    away_team VARCHAR(100),
    home_score INT,
    away_score INT,
    home_penalty INT,
    away_penalty INT,
    attendance INT,
    venue VARCHAR(150),
    round VARCHAR(50),
    match_date DATE,
    referee VARCHAR(100),
    host VARCHAR(100),
    tournament_year INT
);