#!/bin/bash

# Task: Cherry-pick a specific commit from feature to master
# Commit message: "Update info.txt"
# Repo: /usr/src/kodekloudrepos/beta

cd /usr/src/kodekloudrepos/beta || exit 1

# Switch to feature branch and get commit hash manually if needed
git checkout feature

# NOTE: Replace COMMIT_HASH with the actual hash of "Update info.txt"
COMMIT_HASH=$(git log --oneline | grep "Update info.txt" | awk '{print $1}')

# Switch back to master
git checkout master

# Cherry-pick the specific commit
git cherry-pick $COMMIT_HASH

# Push changes to origin
git push origin master
