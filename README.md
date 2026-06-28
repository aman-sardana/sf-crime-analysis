# San Francisco Crime Trends - SQL and Python Case Study

An exploratory data analysis project using **MySQL** and **Python** to investigate
crime trends in San Francisco from 2024 to 2025, with an extended historical
analysis covering 2018, 2020, and 2022, and a comparison to Los Angeles.

---

## Dataset

**Source:** San Francisco Police Department Incident Reports (DataSF Open Data Portal)

- Primary analysis: 2024 and 2025 SF crime incident reports
- Extended analysis: 2018, 2020, and 2022 SF crime incident reports
- Bonus comparison: 2024 Los Angeles crime incident reports
- Incidents were counted using distinct IncidentID to avoid double-counting
  supplemental reports filed for the same case

---

## Key Findings

**Overall trend (2024 to 2025)**
Total unique incidents dropped from 89,730 to 71,224, a decrease of 20.6%.
2025 had lower crime than 2024 in every single month.

**Crime by category**
Larceny Theft and Assault were consistently the most common categories in both
years. Most categories declined from 2024 to 2025, with Larceny Theft seeing
the biggest drop. Drug Offenses and Warrants were exceptions that actually
increased.

**Crime by neighborhood**
Tenderloin, Mission, and South of Market had the highest incident counts in
both years by a significant margin. Presidio and Seacliff had the lowest counts,
though raw incident counts do not account for population size or crime severity.

**Time-based patterns**
Crime peaked in summer months (July and August). Friday consistently had the
highest incident count of any day of the week. Among major holidays, 4th of
July and Halloween had the highest counts while Christmas had the lowest.

**Case resolution**
The vast majority of cases remained Open or Active in both years. Most resolved
cases ended with a Cite or Arrest Adult. Despite the drop in total incidents,
the average number of reports per incident increased slightly from 2024 to 2025,
suggesting individual cases may be growing more complex.

**Historical trends (2018, 2020, 2022, 2024)**
Crime dropped sharply from 2018 to 2020 by over 24,000 incidents, likely due
to COVID-19 lockdowns reducing public activity. It rebounded in 2022 after
restrictions lifted, then declined again by 2024. The pandemic had a temporary
but significant impact on crime volume.

**SF vs LA comparison (2024)**
LA reported more total incidents than SF in 2024, but this comparison is limited
because LA has a much larger population (3.88 million vs 827,526) and uses a
different crime reporting system, making a direct comparison unreliable.

---

## Limitations

- Multiple rows per incident due to supplemental reports required using
  distinct IncidentID instead of row count
- No population data available, making per capita crime rate calculations
  difficult
- Differences in reporting systems between SF and LA limit cross-city comparison
- The sfcrime2025 table contained some 2026 data that had to be filtered out
  in every query

---

## Files

| File | Description |
|---|---|
| `Aman_Sardana_casestudy3.sql` | SQL queries for EDA and trend analysis |
| `Aman_Sardana_casestudy3.ipynb` | Python notebook with visualizations |
| `Aman_Sardana_casestudy3_report.pdf` | Written report with findings and all plots |
| `sf_crime_heatmap.html` | Interactive crime heatmap for San Francisco |
| `la_crime_heatmap.html` | Interactive crime heatmap for Los Angeles |

---

## Tech Stack

- MySQL
- Python
- pandas, matplotlib
- Folium (interactive heatmaps)

---

## Author

Aman Sardana