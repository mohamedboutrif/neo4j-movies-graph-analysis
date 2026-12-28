// Neo4j Movies Project
// Author: MOHAMED SEDDIK BOUTRIF
// Run each numbered query separately in Neo4j Query.

// Question 1: How many movies are in the database?
MATCH (m:Movie)
RETURN count(m) AS movie_count;

// Question 2: How many actors and actresses are in the database?
MATCH (p:Person)-[:ACTED_IN]->(:Movie)
RETURN count(DISTINCT p) AS actor_count;

// Question 3: Who acted in The Matrix?
MATCH (p:Person)-[:ACTED_IN]->(:Movie {title: "The Matrix"})
RETURN DISTINCT p.name AS actor
ORDER BY actor;

// Question 4: Who directed The Matrix?
MATCH (p:Person)-[:DIRECTED]->(:Movie {title: "The Matrix"})
RETURN DISTINCT p.name AS director
ORDER BY director;

// Question 5: In how many movies did Tom Hanks appear?
MATCH (p:Person {name: "Tom Hanks"})-[:ACTED_IN]->(m:Movie)
RETURN count(DISTINCT m) AS movie_count;

// Question 6: Which movies featured both Tom Hanks and Meg Ryan?
MATCH (:Person {name: "Tom Hanks"})-[:ACTED_IN]->(m:Movie)<-[:ACTED_IN]-(:Person {name: "Meg Ryan"})
RETURN DISTINCT m.title AS movie
ORDER BY movie;

// Question 7: Which actors appeared with Tom Hanks in more than one movie?
MATCH (:Person {name: "Tom Hanks"})-[:ACTED_IN]->(m:Movie)<-[:ACTED_IN]-(p:Person)
WHERE p.name <> "Tom Hanks"
WITH p, count(DISTINCT m) AS shared_movies
WHERE shared_movies > 1
RETURN p.name AS actor, shared_movies
ORDER BY shared_movies DESC, actor;

// Question 8: Which movies were directed by Lana Wachowski?
MATCH (:Person {name: "Lana Wachowski"})-[:DIRECTED]->(m:Movie)
RETURN DISTINCT m.title AS movie
ORDER BY movie;

// Question 9: Who are the five actors with the most movie appearances?
MATCH (p:Person)-[:ACTED_IN]->(m:Movie)
WITH p, count(DISTINCT m) AS movie_count
RETURN p.name AS actor, movie_count
ORDER BY movie_count DESC, actor
LIMIT 5;

// Question 10: Which movies can be recommended based on actors from The Matrix?
MATCH (:Movie {title: "The Matrix"})<-[:ACTED_IN]-(p:Person)-[:ACTED_IN]->(rec:Movie)
WHERE trim(toLower(rec.title)) <> "the matrix"
RETURN DISTINCT rec.title AS recommended_movie
ORDER BY recommended_movie;
