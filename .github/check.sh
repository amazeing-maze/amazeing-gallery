#!/usr/bin/env bash
# Checks every file of the gallery: its place, name and size, that amazeing can read it, and that the files bundled in
# amazeing are the same here. Experiments are only checked by name: no command of amazeing reads them.
# Usage: .github/check.sh AMAZEING    AMAZEING: a checkout with a release build in it
set -euo pipefail

app=$(cd "${1:?usage: .github/check.sh AMAZEING}" && pwd)
amazeing=$app/target/release/amazeing
[ -x "$amazeing" ] || { echo "$amazeing: not built" >&2; exit 2; }
cd "$(dirname "$0")/.."

MOST=1000000
word='[a-z0-9]+(-[a-z0-9]+)*'
temp=$(mktemp -d)
trap 'rm -rf "$temp"' EXIT
wrong=0
count=0
experiments=0

wrong() {
    # A line break in a name could pass for a command to GitHub.
    printf '%s: %s\n' "${1//$'\n'/?}" "$2"
    wrong=$((wrong + 1))
}

# Whether amazeing can draw the file $2 with its command $1.
draws() {
    "$amazeing" "$1" "$2" --quiet --output "$temp/picture.svg" > "$temp/said" 2>&1 && return
    wrong "$2" "$(sed -n "s/^error: //; s/^invalid .* file '.*': //; /./{p;q;}" "$temp/said")"
}

while IFS= read -r -d '' file; do
    # Deleted, but not committed yet.
    [ -e "$file" ] || [ -L "$file" ] || continue
    name=${file#*/}
    case $file in
        mazes/*) kind=maze-preview pattern="^$word-[0-9]+x[0-9]+\.maze$" like=shape-kind-ROWSxCOLS.maze ;;
        themes/*) kind=theme-preview pattern="^$word\.toml$" like=my-theme.toml ;;
        mms/*) kind=maze-preview pattern="^$word\.txt$" like=my-map.txt ;;
        experiments/*) kind='' pattern="^$word\.exp$" like=my-question.exp ;;
        docs/* | .github/* | .gitignore | LICENSE | README.md | CONTRIBUTING.md) continue ;;
        *)
            wrong "$file" "only mazes/, themes/, mms/ and experiments/ take files"
            continue
            ;;
    esac
    count=$((count + 1))
    if [ -L "$file" ] || [ ! -f "$file" ]; then
        wrong "$file" "not a plain file"
    elif ! [[ $name =~ $pattern ]]; then
        wrong "$file" "name it like $like, in lowercase with hyphens"
    elif [ "$(wc -c < "$file")" -gt "$MOST" ]; then
        wrong "$file" "larger than 1 MB"
    elif [ -n "$kind" ]; then
        draws "$kind" "$file"
    else
        experiments=$((experiments + 1))
    fi
done < <(git ls-files -z --cached --others --exclude-standard)

for pair in maze:mazes theme:themes experiment:experiments; do
    for own in "$app/assets/${pair%:*}"/*; do
        file=${pair#*:}/$(basename "$own")
        if [ ! -e "$file" ]; then
            wrong "$file" "bundled in amazeing, but missing here"
        elif ! cmp -s "$own" "$file"; then
            wrong "$file" "bundled in amazeing: open an issue instead, at https://github.com/amazeing-maze/amazeing-gallery/issues"
        fi
    done
done

echo "$count files checked, $wrong wrong; $experiments experiments to open by hand"
[ "$wrong" -eq 0 ]
