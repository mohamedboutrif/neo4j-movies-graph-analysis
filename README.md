# Neo4j Movies Graph Analysis

**A Cypher project exploring films, cast members, directors, and movie recommendations**  
**Author:** Mohamed Seddik Boutrif  
**Institution:** National Higher School of Statistics and Applied Economics  
**Specialization:** Statistics and Economic Foresight

## Project Overview

This project uses Neo4j Desktop and Cypher to explore the Movies graph dataset. It examines the graph structure, counts films and actors, finds the cast and directors of *The Matrix*, identifies recurring collaborations, ranks actors by appearances, and creates a simple recommendation list based on shared cast members.

## Objectives

- Inspect the node labels, relationship types, and properties in a graph database.
- Use Cypher patterns to traverse relationships between people and movies.
- Apply counting, filtering, grouping, and sorting to answer ten analytical questions.
- Visualize the cast and directors connected to *The Matrix*.
- Generate a simple movie recommendation list from shared actors.

## Dataset and Graph Model

The project uses the Movies example dataset published in the [Neo4j Graph Examples repository](https://github.com/neo4j-graph-examples/movies). The local database dump included here is `movies-50.dump`.

| Graph element | Description | Count or types |
|---|---|---|
| `Movie` nodes | Film records | 38 |
| `Person` nodes | Actors, directors, and other people | 133 |
| Relationships | Connections between graph nodes | 253 |
| Relationship types | Work and social connections | `ACTED_IN`, `DIRECTED`, `PRODUCED`, `REVIEWED`, `WROTE`, `FOLLOWS` |

The actor count in Question 2 is **102 distinct people with an `ACTED_IN` relationship**. The full `Person` label contains 133 people, including people with other roles.

## Tools

- Neo4j Desktop 2.4.1
- Neo4j 5.26.34
- Cypher

## Graph Visualisation

The graph below shows the people connected to *The Matrix* by `ACTED_IN` and `DIRECTED` relationships.

![Neo4j graph showing actors and directors connected to The Matrix](visualisation.png)

## Questions and Results

| # | Question | Result |
|---:|---|---|
| 1 | How many movies are in the database? | 38 movies |
| 2 | How many actors and actresses are in the database? | 102 distinct people with an `ACTED_IN` relationship |
| 3 | Who acted in *The Matrix*? | Emil Eifrem, Hugo Weaving, Laurence Fishburne, Carrie-Anne Moss, and Keanu Reeves |
| 4 | Who directed *The Matrix*? | Lana Wachowski and Lilly Wachowski |
| 5 | In how many movies did Tom Hanks appear? | 12 movies |
| 6 | Which movies featured both Tom Hanks and Meg Ryan? | *Sleepless in Seattle*, *You've Got Mail*, and *Joe Versus the Volcano* |
| 7 | Which actors appeared with Tom Hanks in more than one movie? | Meg Ryan (3), Gary Sinise (2), Bill Paxton (2), and Rosie O'Donnell (2) |
| 8 | Which movies were directed by Lana Wachowski? | *Speed Racer*, *Cloud Atlas*, *The Matrix Revolutions*, *The Matrix Reloaded*, and *The Matrix* |
| 9 | Who are the five actors with the most movie appearances? | Tom Hanks (12), Keanu Reeves (7), Hugo Weaving (5), Jack Nicholson (5), and Meg Ryan (5) |
| 10 | Which movies can be recommended based on actors from *The Matrix*? | *Cloud Atlas*, *V for Vendetta*, *The Matrix Revolutions*, *The Matrix Reloaded*, *Something's Gotta Give*, *The Replacements*, *Johnny Mnemonic*, and *The Devil's Advocate* |

## How to Reproduce

1. Create a local instance in Neo4j Desktop and select **Neo4j 5.26.34**.
2. In the instance creation window, use **Load from .dump** and select `data/movies-50.dump`.
3. Set the local database password, create the instance, and start it.
4. Open **Query** in Neo4j Desktop and connect to the `Movies` instance.
5. Open `Neo4j_Movies_Queries.cypher` and run each numbered query separately.
6. Review the result tables and compare them with the results in this README and the project report.

The dump was loaded and analyzed with Neo4j 5.26.34. Keep the dump in the repository's `data` folder so the relative path in these instructions matches the repository layout.

## Project Files

```text
README.md
Neo4j_Movies_Project_Report.pdf
Neo4j_Movies_Queries.cypher
visualisation.png
data/
└── movies-50.dump
```

- `Neo4j_Movies_Project_Report.docx` — project description, method, graph image, ten questions, results, and Cypher queries.
- `Neo4j_Movies_Queries.cypher` — the ten numbered queries, ready to run individually.
- `visualisation.png` — relationship graph for *The Matrix*.
- `data/movies-50.dump` — local Neo4j database dump used for the analysis.

## Selected Findings

- The dataset contains 38 movie nodes and 133 person nodes.
- 102 people have at least one acting credit in the graph.
- Tom Hanks has the most acting appearances in this dataset, with 12 films.
- Tom Hanks and Meg Ryan appear together in three movies.
- The recommendation query returns eight other movies connected through actors from *The Matrix*.

## Limitations

This is a small example graph, so the counts describe only the included dataset. Recommendations use shared cast members only; they do not account for genre, ratings, or audience viewing history. The results should not be interpreted as representative of the film industry as a whole.

## Acknowledgement

The dataset is based on Neo4j's [Movies Graph Example](https://github.com/neo4j-graph-examples/movies). The project queries, analysis, report, and visualisation were prepared by Mohamed Seddik Boutrif for an academic Big Data project.
