# Experiments

[Back to the gallery](../../README.md) · [Mazes](../mazes/README.md) · [Themes](../themes/README.md) · [Micromouse maps](../mms/README.md)

Each asks a question, then races two solvers on a maze to answer it. The pictures show the maze only.

In the desktop app: **File → Library → Experiments…**, type the path of the `experiments` folder in **Folder** and press
`Enter`.

The name leads to the file: on GitHub choose **Download raw file** there, on the site save it.

<!-- gallery: start, written by cargo gallery -->

| Picture | File | Question | Solvers |
|---|---|---|---|
| <img src="images/both-ends.svg" alt="both-ends" width="200"> | [both-ends](../../experiments/both-ends.exp) | Is it quicker to search from both ends? | bfs, bidirectional-bfs |
| <img src="images/dead-ends.svg" alt="dead-ends" width="200"> | [dead-ends](../../experiments/dead-ends.exp) | Can you find the way by only closing dead ends? | dead-end-filling, bfs |
| <img src="images/first-route.svg" alt="first-route" width="200"> | [first-route](../../experiments/first-route.exp) | Does DFS find the shortest route? | dfs, bfs |
| <img src="images/good-estimate.svg" alt="good-estimate" width="200"> | [good-estimate](../../experiments/good-estimate.exp) | Can a solver search less and still find a shortest route? | a-star, dijkstra |
| <img src="images/in-a-hurry.svg" alt="in-a-hurry" width="200"> | [in-a-hurry](../../experiments/in-a-hurry.exp) | Does A Star in a hurry still find the shortest route? | weighted-a-star, a-star |
| <img src="images/longer-route.svg" alt="longer-route" width="200"> | [longer-route](../../experiments/longer-route.exp) | Can a longer route be cheaper? | bfs, dijkstra |
| <img src="images/other-hand.svg" alt="other-hand" width="200"> | [other-hand](../../experiments/other-hand.exp) | Does it matter which hand you keep on the wall? | wall-follower, left-wall-follower |
| <img src="images/straight-ahead.svg" alt="straight-ahead" width="200"> | [straight-ahead](../../experiments/straight-ahead.exp) | Is heading straight for the goal the best plan? | greedy-best-first, a-star |

<!-- gallery: end -->
