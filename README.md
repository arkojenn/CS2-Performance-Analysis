# CS2 Performance Analysis

## Overview
Personal analysis project using SQL Server and Power BI to analyze 231 competitive CS2 matches. Includes correlation analysis with teammates and Philadelphia Phillies game results.

## Tools Used
- **SQL Server 2025** — data storage and querying
- **Power BI** — data visualization
- **Excel** — raw data formatting and import preparation

## Data Sources
- Personal CS2 match history (231 matches, March–June 2026)
- 2026 Philadelphia Phillies schedule and results

## Key Insights

### Overall Performance
- 42% win/tie rate across 231 competitive matches
- Win/tie rate has declined in recent weeks correlating with reduced play time

### Map Performance
- 78% of matches played on Dust II and Mirage
- 5% higher win/tie rate on Dust II versus overall average

### Friend Analysis
- 5% higher win/tie rate when playing solo versus playing with friends
- Notably good map/friend pairing: Nick H on Mirage at 64% win/tie rate
- Notably poor map/friend pairing: Nick D on Mirage at 12.5% win/tie rate
- Higher win/tie rate and average score when Nick H plays on his secondary account, likely due to lower-ranked opponents closer to my skill level
- Lowest win/tie rates with newer players: 13% with Ben, 0% with Ed — likely reflecting a less competitive mindset rather than skill dependency, given the higher solo win rate

### Phillies Game Day Correlation
- 15% higher win/tie rate on days the Phillies win vs lose
- 13% higher win/tie rate on Phillies home game days vs away — plausibly explained by attending games in person as a season ticket holder, reducing multitasking during CS sessions

## Repository Structure
- `/sql/schema` — database schema and table definitions
- `/sql/procedures` — stored procedures for repeatable analysis
- `/sql/queries` — ad hoc analysis queries
- `/screenshots` — Power BI dashboard visuals
- `/dashboard` — Power BI dashboard PDF and pbix files

## Dashboard
[Download Power BI File](dashboard/CS_Performance_Analysis_Dashboard.pbix) — requires Power BI Desktop (free)

[Download PDF Export](dashboard/CS_Performance_Analysis_Dashboard.pdf)

## Visuals
![Performance Overview](screenshots/CS_Project_PerformanceOverview.png)
![Performance with Friends](screenshots/CS_Project_PerformanceWithFriends.png)
![Phillies Correlation](screenshots/CS_Project_CorrelationToPhilliesPage.png)