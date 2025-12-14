📂 Assignment 6 – Git Utilities & Automation

📌 Summary

This assignment focuses on simulating advanced Git workflows and building Bash scripts to manage branches, tags, and generate commit reports.

It demonstrates the use of:

Git branching, merging, and rebasing

Tag creation and management

Commit log extraction and reporting

Bash scripting to automate Git operations

⚡ Part A – Git Branch Workflow & Merge Conflicts

🔹 Steps to Simulate

Create a folder ninja at the root of your cloned repo.

Add a file README.md with content:

Create a branch ninja and switch to it.

Run git status and commit your changes to ninja branch.

Merge ninja branch into master ensuring a new commit is created.

⚡ Part B – Git Branch Management Script (gitBranches.sh)

🔹 Features

List branches

Create branch

Delete branch

Merge 2 branches

Rebase 2 branches

⚡ Part C – Git Tag Management Script (gitTags.sh)

🔹 Features

Create tag

List tags

Delete tag

⚡ Part D – Git Commit Report Script (gitCommitReport.sh)

🔹 Features

Generate commit report for a repository within a specified number of days

Report includes:

Commit ID

Author Name

Author Email

Commit Message

Changed Files List

Output format: HTML or CSV

💡 Notes

✅ Always commit before switching branches to avoid conflicts.

✅ Merge and rebase workflows help understand branch histories.

✅ Tagging helps in release management.

✅ Commit reports can be used for audit or validation purposes.

🔗 Reference

Main scripts:

gitBranches.sh

gitTags.sh

gitCommitReport.sh

solution6-partA.pdf

Assignment details: question6.txt
