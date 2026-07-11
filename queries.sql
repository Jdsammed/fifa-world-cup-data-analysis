delete FROM
matches where tournament_year < 2014;

SELECT min(tournament_year),max(tournament_year)
FROM matches;


--Q1: How many total matches are in the dataset (2014-2022), and what's the total number of goals scored (home + away combined)?

SELECT count(*) as total_no_matches, sum(home_score + away_score) as total_goals 
FROM matches;

--Q2: Which team has the highest number of total wins across all matches (both as home team and away team)?

select team, count(*) as total_wins
from (select home_team as team
from matches
where home_score >= away_score
UNION ALL
select away_team as team
from matches
where away_score >= home_score) as all_wins
GROUP BY team
ORDER BY  total_wins DESC
LIMIT 10;


--Q3: What is the average number of goals scored per match, broken down by tournament round (Group stage, Round of 16, Quarter-finals, etc.)?

select round, ROUND(AVG(home_score + away_score)) as avg_golas_per_match
from matches
GROUP BY round
ORDER BY avg_golas_per_match DESC
;


--Q4: Which venue hosted the most matches, and what was the average attendance at that venue?

SELECT venue, COUNT(*) AS total_matches, ROUND(AVG(attendance), 0) AS avg_attendance
FROM matches
GROUP BY venue
ORDER BY total_matches DESC
LIMIT 10;


--Q5: Rank teams by their average goals scored per match (as home team only), showing only teams that played at least 5 matches as the home team.

SELECT home_team, COUNT(*) AS home_matches_played, ROUND(AVG(home_score), 2) AS avg_goals_at_home
FROM matches
GROUP BY home_team
HAVING COUNT(*) >= 5
ORDER BY avg_goals_at_home DESC;


-- Q6: Total goals scored per tournament year
SELECT tournament_year, SUM(home_score + away_score) AS total_goals
FROM matches
GROUP BY tournament_year
ORDER BY tournament_year;


-- Q7: Rank matches by total goals scored (highest scoring matches first)
SELECT home_team, away_team, home_score, away_score, (home_score + away_score) AS total_goals, round, tournament_year
FROM matches
ORDER BY total_goals DESC
LIMIT 10;


-- Q8: Which host country's tournament had the highest average attendance?
SELECT host, ROUND(AVG(attendance), 0) AS avg_attendance
FROM matches
GROUP BY host
ORDER BY avg_attendance DESC;


-- Q9: How many matches went to penalty shootouts, and which teams won the most of them?
SELECT
    CASE WHEN home_score > away_score THEN home_team ELSE away_team END AS winning_team,
    COUNT(*) AS penalty_wins
FROM matches
WHERE home_penalty IS NOT NULL AND away_penalty IS NOT NULL
GROUP BY winning_team
ORDER BY penalty_wins DESC;


-- Q10: Rank teams by total goals scored (home + away combined) using a CTE
WITH team_goals AS (
    SELECT home_team AS team, home_score AS goals FROM matches
    UNION ALL
    SELECT away_team AS team, away_score AS goals FROM matches
)
SELECT team, SUM(goals) AS total_goals
FROM team_goals
GROUP BY team
ORDER BY total_goals DESC
LIMIT 10;


-- Q11: Running total of goals scored across tournament years
SELECT
    tournament_year,
    SUM(home_score + away_score) AS yearly_goals,
    SUM(SUM(home_score + away_score)) OVER (ORDER BY tournament_year) AS cumulative_goals
FROM matches
GROUP BY tournament_year
ORDER BY tournament_year;


-- Q12: Rank venues within each host country by number of matches hosted
SELECT *
FROM (
    SELECT
        host,
        venue,
        COUNT(*) AS matches_hosted,
        RANK() OVER (PARTITION BY host ORDER BY COUNT(*) DESC) AS venue_rank
    FROM matches
    GROUP BY host, venue
) ranked
WHERE venue_rank <= 3
ORDER BY host, venue_rank;


-- Q13: Which teams have played in this dataset but never won a match (home or away)?
WITH all_wins AS (
    SELECT home_team AS team FROM matches WHERE home_score > away_score
    UNION ALL
    SELECT away_team AS team FROM matches WHERE away_score > home_score
),
all_teams AS (
    SELECT home_team AS team FROM matches
    UNION
    SELECT away_team AS team FROM matches
)
SELECT team
FROM all_teams
WHERE team NOT IN (SELECT DISTINCT team FROM all_wins);


-- Q14: Average attendance by round (does knockout stage draw bigger crowds?)
SELECT round, ROUND(AVG(attendance), 0) AS avg_attendance
FROM matches
GROUP BY round
ORDER BY avg_attendance DESC;


-- Q15: Referees who officiated the most matches
SELECT referee, COUNT(*) AS matches_officiated
FROM matches
WHERE referee IS NOT NULL
GROUP BY referee
ORDER BY matches_officiated DESC
LIMIT 10;