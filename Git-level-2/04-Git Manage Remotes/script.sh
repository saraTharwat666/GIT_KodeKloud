#!/bin/bash

# Task: Add a new remote, add file, commit, and push
# Repository: /usr/src/kodekloudrepos/news
# New Remote: dev_news

# Navigate to repository
cd /usr/src/kodekloudrepos/news || exit 1

# Step 1: Add new remote
git remote add dev_news /opt/xfusioncorp_news.git

# Step 2: Copy file into repository
cp /tmp/index.html .

# Step 3: Add and commit the file
git add index.html
git commit -m "Add index.html file to master branch"

# Step 4: Push master branch to the new remote
git push dev_news master
