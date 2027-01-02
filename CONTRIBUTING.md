# Contributing

[Back to the README](README.md)

Mazes, themes, micromouse maps and experiments are all welcome.

## Add a file

1. **Make it** in [amazeing](https://amazeing-maze.github.io/amazeing/), or by hand:
   - Maze: draw or generate one, then **File ▸ Save as…**.
   - Micromouse map: the same with a flat square maze, saved as `.txt`.
   - Theme: copy one from [`themes/`](https://github.com/amazeing-maze/amazeing-gallery/tree/master/themes) and change its
     colours.
     [Making a theme](https://amazeing-maze.github.io/amazeing/docs/reference/themes.html#making-a-theme) lists
     them all.
   - Experiment: copy one from [`experiments/`](https://github.com/amazeing-maze/amazeing-gallery/tree/master/experiments).
     [Write your own experiment](https://amazeing-maze.github.io/amazeing/docs/reference/gui.html#write-your-own-experiment)
     explains each line. One language is enough.
2. **Open it** in amazeing, to see that it works. The [README](README.md#use-a-file) says how. The app lists a broken
   experiment with what is wrong and on which line.
3. **Name it** as below.
4. **Send it** as a pull request. Without git: open the folder on GitHub, choose **Add file ▸ Upload files**, drop your
   file and follow the page; GitHub makes the copy and the pull request for you.

## Names

Lowercase letters, digits and hyphens.

| Folder | Name | Such as |
|---|---|---|
| `mazes/` | `shape-kind-ROWSxCOLS.maze`, the size of the file's grid | `hexagon-perfect-250x350.maze` |
| `themes/` | `name.toml` | `ocean-night.toml` |
| `mms/` | `name.txt` | `loops-16x16.txt` |
| `experiments/` | `question.exp`, in a word or two | `both-ends.exp` |

At most 1 MB a file, and nothing else: no pictures, archives or programs.

## Whose work

- Your own, or work whose licence allows sharing it under the AGPL-3.0. Say in the pull request who made it, and link to
  it. Many contest mazes state no licence: those cannot be taken.
- By contributing, you agree that your file is released under the [AGPL-3.0](LICENSE).

## Files built into the app

They are copies here. To suggest a change to one,
[open an issue](https://github.com/amazeing-maze/amazeing-gallery/issues) instead of a pull request.

## What is checked

Before a pull request is merged: folder, name and size, and that amazeing can read every maze, map and theme.
Experiments are opened by hand.
