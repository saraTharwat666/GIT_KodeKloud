#!/bin/bash

# Task: Create branch, add file, commit, merge, and push
# Repository: /usr/src/kodekloudrepos/cluster
# Branch: nautilus

# Navigate to repository
cd /usr/src/kodekloudrepos/cluster || exit 1

# Step 1: Ensure master branch
git checkout master

# Step 2: Create and switch to new branch
git branch nautilus
git checkout nautilus

# Step 3: Copy file to repo
cp /tmp/index.html .

# Step 4: Add and commit
git add index.html
git commit -m "Add index.html in nautilus branch"

# Step 5: Merge branch back into master
git checkout master
git merge nautilus

# Step 6: Push changes
git push origin nautilus
git push origin master
