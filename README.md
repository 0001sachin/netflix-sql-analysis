# 📊 Netflix Data Analysis Using SQL

This project analyzes the **Netflix Titles dataset** to answer business and content-related questions using SQL Server.  
It includes 23 queries exploring trends in movies, TV shows, genres, countries, actors, and directors.

---

## 📂 Dataset
- **Source**: [Netflix Titles Dataset on Kaggle](https://www.kaggle.com/shivamb/netflix-shows)
- **Size**: ~8,800 rows
- **Columns**: `title`, `type`, `director`, `cast`, `country`, `date_added`, `release_year`, `rating`, `duration`, `listed_in`, `description`

---

## 🛠 Tools & Technologies
- **Database**: Microsoft SQL Server
- **Language**: SQL
- **Functions Used**: `GROUP BY`, `JOIN`, `WITH`, `STRING_SPLIT`, `DATEADD`, `DATEDIFF`, `ROW_NUMBER`, CTEs

---

## 📌 Queries Included
1. Movies vs TV Shows count
2. Top 10 countries producing the most content
3. Most common ratings
4. Titles added each year
5. Top 10 directors
6. Longest movies (by minutes)
7. TV Shows with most seasons
8. Top 10 genres
9. Year with most releases
10. Ratings & Type combinations
11. Most frequent actors
12. Top countries for TV Shows
13. Top countries for Movies
14. Titles added in last 5 years
15. Longest-running TV Shows
16. Directors working with most actors
17. Average movie duration by country
18. Countries with highest TV vs Movie ratio
19. Popular actor-director collaborations
20. Monthly trends (last 3 years)
21. Dominant genres by country
22. Multi-country productions count
23. Director with longest career gap

---

## 🚀 How to Run
1. Create a table `netflix_titles` in SQL Server.
2. Import the dataset.
3. Run the queries from `netflix_queries.sql`.

---

## 📊 Example Output
**Movies vs TV Shows**
| Type    | Count |
|---------|-------|
| Movie   | 6131  |
| TV Show | 2676  |

**Top 5 Countries by Content**
| Country      | Count |
|--------------|-------|
| United States| 2818  |
| India        | 972   |
| United Kingdom| 419  |

---

## 📜 License
This project is open-source under the MIT License.
