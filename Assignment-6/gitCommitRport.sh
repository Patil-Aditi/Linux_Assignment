#!/bin/bash

usage() {
    echo "Usage: $0 -u <repo_url> -d <days>"
    exit 1
}

while getopts "u:d:" opt; do
    case $opt in
        u) repo_url="$OPTARG" ;;
        d) days="$OPTARG" ;;
        *) usage ;;
    esac
done

if [ -z "$repo_url" ] || [ -z "$days" ]; then
    usage
fi


tmp_dir=$(mktemp -d -t git_report_XXXX)
report_file="$tmp_dir/git_commit_report_$(date +%Y%m%d_%H%M%S).csv"

echo "Cloning repo..."
git clone --quiet "$repo_url" "$tmp_dir/repo" || { echo "Repo clone failed"; exit 1; }

cd "$tmp_dir/repo" || exit 1

echo "Collecting commits from last $days day(s)..."


echo "CommitID,Author,Email,Date,Message,FilesChanged,ValidCommit" > "$report_file"

git log --since="$days days ago" --pretty=format:"%H|%an|%ae|%ad|%s" --date=local --name-only \
| awk -v OFS="," '
    BEGIN { RS=""; FS="\n" }
    {
        split($1,meta,"|")
        commit=meta[1]; author=meta[2]; email=meta[3]; date=meta[4]; msg=meta[5]
        files=""
        for (i=2;i<=NF;i++) { 
            if ($i!="") { 
                files=(files==""?$i:files";"$i) 
            }
        }
        valid="No"
        if (msg ~ /^JIRA-[0-9]+:/) { valid="Yes" }
        gsub(/,/, ";", msg)  # avoid CSV break
        print commit, author, email, date, msg, files, valid
    }
' >> "$report_file"

echo "Report generated: $report_file"