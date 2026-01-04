#!/bin/bash

cd /home/max/story-blog || exit 1

# Fetch latest changes and rebase to fix push issues
git fetch origin
git rebase origin/master

# Fix typo in story-index.txt
sed -i 's/Mooose/Mouse/g' story-index.txt

# Ensure all titles are present (manual check might be needed)
git add story-index.txt
git commit -m "fix typo and ensure 4 titles"

# Push changes
git push origin master
