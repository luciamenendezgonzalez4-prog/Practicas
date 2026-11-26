SELECT id, title, popularity, vote_average,
       release_date, TIME(release_date) AS release_time,
       production_countries
FROM movies
WHERE production_countries LIKE '%Japan%'
AND LENGTH(release_date) > 10
AND (TIME(release_date) >= '22:00:00'
     OR TIME(release_date) <= '05:00:00');