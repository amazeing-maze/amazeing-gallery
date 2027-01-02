# amazeing gallery

Mazes, themes, micromouse maps and experiments for [amazeing](https://amazeing-maze.github.io/amazeing/), free to
download, use and share.

<!-- gallery: start, written by cargo gallery -->

| | Files | |
|---|---:|---|
| [Mazes](docs/mazes/README.md) | [106](https://github.com/amazeing-maze/amazeing-gallery/tree/master/mazes) | Mazes of many cell shapes and sizes, `.maze` |
| [Themes](docs/themes/README.md) | [21](https://github.com/amazeing-maze/amazeing-gallery/tree/master/themes) | Colours for the maze and the window, `.toml` |
| [Micromouse maps](docs/mms/README.md) | [25](https://github.com/amazeing-maze/amazeing-gallery/tree/master/mms) | Text maps, as micromouse contests use them, `.txt` |
| [Experiments](docs/experiments/README.md) | [8](https://github.com/amazeing-maze/amazeing-gallery/tree/master/experiments) | A question, a maze and two solvers, `.exp` |

<a href="docs/mazes/"><img src="docs/mazes/images/medium-penrose-perfect-65x144.svg" alt="Mazes" height="150"></a>
<a href="docs/themes/"><img src="docs/themes/images/fjord.svg" alt="Themes" height="150"></a>
<a href="docs/mms/"><img src="docs/mms/images/loops-16x16.svg" alt="Micromouse maps" height="150"></a>
<a href="docs/experiments/"><img src="docs/experiments/images/longer-route.svg" alt="Experiments" height="150"></a>

<!-- gallery: end -->

## Use a file

Pick one from the lists above: on GitHub choose **Download raw file**, on the site save it. Or take
[everything as a ZIP](https://github.com/amazeing-maze/amazeing-gallery/archive/refs/heads/master.zip). Then, in the
[amazeing](https://amazeing-maze.github.io/amazeing/) desktop app:

- **Maze:** **File ▸ Open…**, or drop it on the window. To list the whole folder: **File → Library → Mazes…**, type its
  path in **Folder** and press `Enter`.
- **Micromouse map:** **File ▸ Open…**, or drop it on the window.
- **Experiment:** **File → Library → Experiments…**, type the path of the `experiments` folder in **Folder** and press
  `Enter`.
- **Theme:** start the app with it from a terminal:

  ```sh
  amazeing --colors themes/fjord.toml
  ```

The [web app](https://amazeing-maze.github.io/amazeing/app/) opens mazes and micromouse maps too. It has the built-in
themes and experiments only.

## Licence

All files are under the [GNU AGPL-3.0](LICENSE), as amazeing is: use, change and share them, also commercially. If you
share a file or a changed version, keep it under the same licence and say what you changed.

## Contribute

Your mazes, themes, maps and experiments are welcome, and need no git: the [guide](CONTRIBUTING.md) says how.
