#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<EOF
Usage:
  $0 -t <tag_name>   Create an annotated tag with name <tag_name>
  $0 -l              List tags
  $0 -d <tag_name>   Delete a local tag
EOF
  exit 1
}

if ! git rev-parse --git-dir > /dev/null 2>&1; then
  echo "ERROR: Not a git repository." >&2
  exit 2
fi

if [ $# -eq 0 ]; then usage; fi

while (( "$#" )); do
  case "$1" in
    -t) TAG="$2"; shift 2; ACTION="create" ;;
    -l) ACTION="list"; shift ;;
    -d) TAG="$2"; shift 2; ACTION="delete" ;;
    -h|--help) usage ;;
    *) echo "Unknown arg: $1"; usage ;;
  esac
done

case "${ACTION:-}" in
  create)
    if [ -z "${TAG:-}" ]; then echo "Tag name required"; exit 1; fi
    git tag -a "$TAG" -m "Tag $TAG"
    echo "Created annotated tag: $TAG"
    ;;

  list)
    git tag --list
    ;;

  delete)
    if [ -z "${TAG:-}" ]; then echo "Tag name required to delete"; exit 1; fi
    git tag -d "$TAG"
    echo "Deleted local tag: $TAG"
    ;;
  *)
    usage
    ;;
esac