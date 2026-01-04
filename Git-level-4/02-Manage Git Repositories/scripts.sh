#!/bin/bash

# Navigate to home directory
cd /home/max || exit 1

# Clone the newly created repository
git clone git@gitea-server:max/story_media.git
cd story_media || exit 1

# Step 1: Add all files from /usr/data to repo
cp -r /usr/data/* .
git add .
git commit -m "add stories"
git push origin master

# Step 2: Create new branch from master
git checkout -b max_apps

# Step 3: Copy story-index-max.txt and fix typo
cp /tmp/stories/story-index-max.txt .
# Fix typo: Mooose → Mouse
sed -i 's/Mooose/Mouse/g' story-index-max.txt

git add story-index-max.txt
git commit -m "typo fixed for Mooose"
git push origin max_apps
