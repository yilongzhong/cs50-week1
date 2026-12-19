SELECT name FROM people
WHERE id IN (
    SELECT person_id FROM stars
    JOIN movies ON stars.movie_id = movies.id
    WHERE movies.id IN (
        SELECT movie_id FROM stars
        WHERE person_id = (
            SELECT id FROM people WHERE name = 'Kevin Bacon'
        )
    )
)
AND name != 'Kevin Bacon';
