## Database Schema
A single table `matches` with columns: `id` (surrogate primary key), `home_team`, `away_team`, `home_score`, `away_score`, `home_penalty`, `away_penalty`, `attendance`, `venue`, `round`, `match_date`, `referee`, `host`, `tournament_year`

## Key Questions Answered
- Total matches played and total goals scored
- Teams with the highest number of wins (home + away combined)
- Average goals per match by tournament round
- Venues that hosted the most matches, and their average attendance
- Teams with the highest average home-goals-per-match (minimum match threshold applied)
- Total goals scored per tournament year
- Highest-scoring individual matches
- Host countries with the highest average attendance
- Teams with the most penalty shootout wins
- Total goals scored by team (home + away combined), ranked
- Cumulative goals scored across tournament years
- Top venues hosting matches within each host country
- Teams that played but never recorded a win
- Average attendance by match round (group stage vs knockout)
- Referees who officiated the most matches

## Skills Demonstrated
- Schema design with a surrogate primary key
- Selective column import from a wide, complex source dataset
- Data cleaning using DELETE to filter dataset scope
- Aggregations (COUNT, SUM, AVG)
- UNION ALL to combine data split across two columns (home/away)
- HAVING clause for filtering aggregated results
- CASE WHEN conditional logic
- Window functions (RANK, PARTITION BY, running totals)
- Common Table Expressions (CTEs), including anti-join patterns (NOT IN)

## Roadmap
- [ ] Add 2026 tournament data once available (schema already supports this via `tournament_year`)
- [ ] Incorporate player-level data (top scorers, assists)
- [ ] Build Power BI dashboard for visual summary
- [ ] Add Excel-based supplementary pivot summaries


## Dataset Source
[Kaggle: Football - FIFA World Cup, 1930-2026](https://www.kaggle.com/datasets/piterfm/fifa-football-world-cup)

## Author
Sammed Duradundi ([GitHub](https://github.com/Jdsammed))