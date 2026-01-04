#!/bin/bash

cd /usr/src/kodekloudrepos/blog || exit 1

# List all stashes
git stash list

# Apply the required stash
git stash apply stash@{1}

# Check status after applying stash
git status

# Add restored changes
git add .

# Commit changes
git commit -m "restore stashed changes"

# Push to origin
git push origin master
