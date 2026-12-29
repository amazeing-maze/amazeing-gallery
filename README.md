# amazeing gallery

Mazes, themes, micromouse maps and experiments for [amazeing](https://github.com/amazeing-maze/amazeing), free to
download, use and share.

| Folder | Holds | File |
|---|---|---|
| [`mazes/`](mazes/) | Mazes, those built into the app included | `.maze` |
| [`themes/`](themes/) | Colour themes | `.toml` |
| [`mms/`](mms/) | Micromouse maps | `.txt` |
| [`experiments/`](experiments/) | Guided experiments: a question, a maze and two solvers | `.exp` |

## Use a file

Open the file here and choose **Download raw file**, or take everything with **Code ▸ Download ZIP**. Then, in the
[amazeing](https://github.com/amazeing-maze/amazeing#readme) desktop app:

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
