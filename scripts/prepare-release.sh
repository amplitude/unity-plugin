#!/bin/sh
# Stage the reviewed files locally. Publishing is a separate step.
set -eu

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <reviewed-commit>" >&2
    exit 1
fi

commit=$(git rev-parse --verify --end-of-options "$1^{commit}")
set -- amplitude-unity.unitypackage \
       amplitude-unity-all.unitypackage \
       amplitude-unity-no-edm-and-dep.unitypackage

dir=$(mktemp -d "${TMPDIR:-/tmp}/unity-release.XXXXXXXX")
trap 'rm -rf -- "$dir"' EXIT
for file in "$@"; do
    git cat-file blob "$commit:$file" > "$dir/$file"
    if [ ! -s "$dir/$file" ]; then
        echo "Empty package at $commit: $file" >&2
        exit 1
    fi
done

(
    cd "$dir"
    printf 'Packages from commit %s\n\n## SHA-256\n\n```text\n' "$commit"
    shasum -a 256 "$@"
    printf '```\n'
) > "$dir/notes.md"
trap - EXIT
printf '%s\n' "$dir"
