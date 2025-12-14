#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<EOF
Usage:
  $0 -l
    List local branches

  $0 -b <branch_name>
    Create and checkout a new branch

  $0 -d <branch_name>
    Delete a local branch (safe -d; use -D to force inside script if needed)

  $0 -m -1 <branch_name1> -2 <branch_name2>
    Merge branch_name1 into branch_name2
    (i.e. checkout branch_name2 and merge branch_name1 into it)

  $0 -r -1 <branch_name1> -2 <branch_name2>
    Rebase branch_name1 onto branch_name2
    (i.e. checkout branch_name1 and run: git rebase branch_name2)
EOF
  exit 1
}


if ! git rev-parse --git-dir > /dev/null 2>&1; then
  echo "ERROR: Not a git repository. Run this from inside a git repo." >&2
  exit 2
fi

if [ $# -eq 0 ]; then usage; fi


ACTION=""
BR1=""
BR2=""
while (( "$#" )); do
  case "$1" in
    -l) ACTION="list"; shift ;;
    -b) ACTION="create"; BR1="$2"; shift 2 ;;
    -d) ACTION="delete"; BR1="$2"; shift 2 ;;
    -m) ACTION="merge"; shift ;;
    -r) ACTION="rebase"; shift ;;
    -1) BR1="$2"; shift 2 ;;
    -2) BR2="$2"; shift 2 ;;
    -h|--help) usage ;;
    *) echo "Unknown arg: $1"; usage ;;
  esac
done

case "$ACTION" in
  list)
    git branch --list
    ;;

  create)
    if [ -z "$BR1" ]; then echo "Provide branch name after -b"; exit 1; fi
    git checkout -b "$BR1"
    echo "Created and checked out branch '$BR1'"
    ;;

  delete)
    if [ -z "$BR1" ]; then echo "Provide branch name after -d"; exit 1; fi
    git branch -d "$BR1" || {
      echo "Branch delete failed; use -D to force if you really want to delete (manually)."
      exit 1
    }
    echo "Deleted branch '$BR1'"
    ;;

  merge)
    if [ -z "$BR1" ] || [ -z "$BR2" ]; then echo "Provide -1 <src> -2 <dst>"; exit 1; fi
    
    git checkout "$BR2"
    git merge --no-ff "$BR1" -m "Merge branch '$BR1' into '$BR2' (via script)"
    ;;

  rebase)
    if [ -z "$BR1" ] || [ -z "$BR2" ]; then echo "Provide -1 <branch_to_rebase> -2 <onto_branch>"; exit 1; fi
    git checkout "$BR1"
    git rebase "$BR2"
    ;;

  *)
    echo "No action chosen"
    usage
    ;;
esac